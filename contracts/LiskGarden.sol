// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.30;

contract LiskGarden {
  enum GrowthStage { SEED, SPROUT, GROWING, BLOOMING }

  struct Plant {
    uint256 id;
    address owner;
    GrowthStage stage;
    uint256 plantedDate;
    uint256 lastWatered;
    uint8 waterLevel;
    bool exists;
    bool isDead;
  }

  mapping (uint256 => Plant) public plants;
  mapping (address => uint256[]) public userPlants;
  uint256 public plantCounter;
  address public owner;

  uint256 public constant PLANT_PRICE = 0.001 ether;
  uint256 public constant HARVEST_REWARD = 0.003 ether;
  uint256 public constant STAGE_DURATION = 1 minutes;
  uint256 public constant WATER_DEPLETION_TIME = 30 seconds;
  uint8 public constant WATER_DEPLETION_RATE = 2;

  event PlantSeeded(address indexed owner, uint256 indexed plantId);
  event PlantWatered(uint256 indexed plantId, uint8 newWaterLevel);
  event PlantHarvested(address indexed owner, uint256 indexed plantId, uint256 reward);
  event StageAdvanced(uint256 indexed plantId, GrowthStage newStage);
  event PlantDied(uint256 indexed plantId);

  constructor() {
    owner = msg.sender;
  }

  function plantSeed() external payable returns (uint256) {
    require(msg.value >= PLANT_PRICE, "Need 0.001 ETH to plant a seed");
    
    plantCounter++;
    uint256 newPlantId = plantCounter;

    plants[newPlantId] = Plant({
      id: newPlantId,
      owner: msg.sender,
      stage: GrowthStage.SEED,
      plantedDate: block.timestamp,
      lastWatered: block.timestamp,
      waterLevel: 100,
      exists: true,
      isDead: false
    });

    userPlants[msg.sender].push(newPlantId);
    emit PlantSeeded(msg.sender, newPlantId);
    return newPlantId;
  }

  function calculateWaterLevel(uint256 plantId) public view returns (uint8) {
    Plant storage plant = plants[plantId];
    if (!plant.exists || plant.isDead) {
      return 0;
    }

    uint256 timeSinceWatered = block.timestamp - plant.lastWatered;
    uint256 waterLost = (timeSinceWatered / WATER_DEPLETION_TIME) * WATER_DEPLETION_RATE;

    if (waterLost >= plant.waterLevel) {
      return 0;
    }
    
    return plant.waterLevel - uint8(waterLost);
  }

  function updateWaterLevel(uint256 plantId) internal {
    Plant storage plant = plants[plantId];
    uint8 currentWater = calculateWaterLevel(plantId);
    plant.waterLevel = currentWater;
    if (currentWater == 0 && !plant.isDead) {
      plant.isDead = true;
      emit PlantDied(plantId);
    }
  }

  function waterPlant(uint256 plantId) external {
    Plant storage plant = plants[plantId];
    require(plant.exists, "Plant does not exist");
    require(plant.owner == msg.sender, "Not your plant");
    require(!plant.isDead, "Plant is dead");

    plant.waterLevel = 100;
    plant.lastWatered = block.timestamp;

    emit PlantWatered(plantId, plant.waterLevel);

    updatePlantStage(plantId);
  }

  function updatePlantStage(uint256 plantId) public {
    Plant storage plant = plants[plantId];
    require(plant.exists, "Plant does not exist");

    updateWaterLevel(plantId);
    if (plant.isDead) {
      return;
    }

    uint256 timeSincePlanted = block.timestamp - plant.plantedDate;
    GrowthStage oldStage = plant.stage;

    if (timeSincePlanted >= STAGE_DURATION && plant.stage == GrowthStage.SEED) {
      plant.stage = GrowthStage.SPROUT;
    } else if (timeSincePlanted >= 2 * STAGE_DURATION && plant.stage == GrowthStage.SPROUT) {
      plant.stage = GrowthStage.GROWING;
    } else if (timeSincePlanted >= STAGE_DURATION && plant.stage == GrowthStage.GROWING) {
      plant.stage = GrowthStage.BLOOMING;
    }

    if (plant.stage != oldStage) {
      emit StageAdvanced(plantId, plant.stage);
    }
  }

  function harvestPlant(uint256 plantId) external {
    Plant storage plant = plants[plantId];
    require(plant.exists, "Plant does not exist");
    require(plant.owner == msg.sender, "Not your plant");
    require(!plant.isDead, "Plant is dead");

    updatePlantStage(plantId);
    
    require(plant.stage == GrowthStage.BLOOMING, "Plant not ready for harvest");
    plant.exists = false;

    emit PlantHarvested(msg.sender, plantId, HARVEST_REWARD);
    (bool success, ) = msg.sender.call{value: HARVEST_REWARD}("");
    require(success, "Transfer failed");
  }

  function getPlant(uint256 plantId) external view returns (Plant memory) {
    Plant memory plant = plants[plantId];
    plant.waterLevel = calculateWaterLevel(plantId);
    return plant;
  }

  function getUserPlants(address user) external view returns (uint256[] memory) {
    return userPlants[user];
  }

  function withdraw() external {
    require(msg.sender == owner, "Only owner can withdraw");
    (bool success, ) = owner.call{value: address(this).balance}("");
    require(success, "Withdraw failed");
  }

  receive() external payable {}
}
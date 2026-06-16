behaviour("ExponentialOverheat")

-- Keys:
--   maxHeatGain      (float) : The maximum amount of heat a single shot adds.
--   maxHeatThreshold (float) : The heat level (0.0 to 1.0) where the weapon reaches its maxHeatGain.

function ExponentialOverheat:Start()
    self.weapon = self.gameObject.GetComponent(Weapon)
    self.dataContainer = self.gameObject.GetComponent(DataContainer)

    if self.weapon == nil then return end

    self.baseHeatGain = self.weapon.heatGainPerShot
    self.maxHeatGain = self.dataContainer.GetFloat("maxHeatGain")
    self.maxHeatThreshold = self.dataContainer.GetFloat("maxHeatThreshold")
end

function ExponentialOverheat:Update()
    if self.weapon == nil or not self.weapon.applyHeat then return end

    local currentHeat = self.weapon.heat
    local heatPercentage = currentHeat / self.maxHeatThreshold

    if heatPercentage > 1.0 then
        heatPercentage = 1.0
    end

    self.weapon.heatGainPerShot = self.baseHeatGain + ((self.maxHeatGain - self.baseHeatGain) * heatPercentage)
end
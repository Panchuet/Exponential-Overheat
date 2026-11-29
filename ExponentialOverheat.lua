behaviour("ExponentialOverheat")

-- Keys:
--   maxHeatGain      (float) : The maximum amount of heat a single shot adds
--   maxHeatThreshold (float) : The heat level (0.0 to 1.0) where the weapon reaches its maxHeatGain

function ExponentialOverheat:Start()
    local weapon = self.gameObject.GetComponent(Weapon)
    local dataContainer = self.gameObject.GetComponent(DataContainer)
    if not weapon or not dataContainer then return end

    self.weapon = weapon
    self.baseHeatGain = weapon.heatGainPerShot
    self.maxHeatGain = dataContainer.GetFloat("maxHeatGain")
    self.maxHeatThreshold = dataContainer.GetFloat("maxHeatThreshold")
end

function ExponentialOverheat:Update()
    if not self.weapon or not self.weapon.applyHeat then return end

    local heatPercentage = Mathf.InverseLerp(0, self.maxHeatThreshold, self.weapon.heat)
    self.weapon.heatGainPerShot = Mathf.Lerp(self.baseHeatGain, self.maxHeatGain, heatPercentage)
end

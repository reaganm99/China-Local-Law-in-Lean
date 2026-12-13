import Std

/- 《营口市饮用水水源保护区污染防治条例》
营口市人民代表大会常务委员会 · 索引公布日 2025-06-23，施行日 2025-06-23
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市饮用水水源保护区污染防治条例»

/- 原文
第二十五条　违反本条例规定的行为，《中华人民共和国水污染防治法》等有关法律、法规已有处罚规定的，从其规定；构成违反治安管理行为的，依法给予治安管理处罚；涉嫌犯罪的，依法移送司法机关处理。
-/

/- 适用已有处罚规定、治安管理处罚和涉嫌犯罪移送。对违反本条例规定的行为，已有相关法律法规处罚规定的从其规定，构成违反治安管理行为的依法给予相应处罚，涉嫌犯罪的依法移送司法机关 -/
def violationHandling (violates existingPenalty publicOrderViolation suspectedCrime : Bool) :
    Bool × Bool × Bool :=
  (violates && existingPenalty, violates && publicOrderViolation, violates && suspectedCrime)

theorem existingPenaltyAlone (violates existingPenalty publicOrderViolation suspectedCrime : Bool)
    (hViolation : violates = true) (hExisting : existingPenalty = true)
    (hOrder : publicOrderViolation = false) (hCrime : suspectedCrime = false) :
    violationHandling violates existingPenalty publicOrderViolation suspectedCrime =
      (true, false, false) := by
  simp [violationHandling, hViolation, hExisting, hOrder, hCrime]

example : violationHandling true true false true = (true, false, true) := rfl
example : violationHandling true false true false ≠ (true, false, false) := by
  decide

end LocalLaw.«辽宁省».«营口市».«营口市饮用水水源保护区污染防治条例»


/- 《营口市饮用水水源保护区污染防治条例》
营口市人民代表大会常务委员会 · 索引公布日 2025-06-23，施行日 2025-06-23
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市饮用水水源保护区污染防治条例».Extra15

/- 原文
第十五条　公安机关交通管理部门应当在饮用水水源保护区内划定禁止运输危险化学品车辆通行的区域，设置禁行标志。
运输危险化学品的机动车，确需驶入饮用水水源保护区的，应当经公安机关批准，按指定的时间、路线、速度行驶，悬挂警示标志并采取必要的安全措施。
-/

/- 行政管理义务。危险化学品运输机动车确需进入保护区，须警方批准并符合指定条件、警示及安全义务。 -/
def hazardVehicleAccess15 (protectedWaterZone dangerousChemicalVehicle necessary policeApproved timeCompliant routeCompliant speedCompliant warningDisplayed requiredSafeguards : Bool) : Bool := protectedWaterZone && dangerousChemicalVehicle && necessary && policeApproved && timeCompliant && routeCompliant && speedCompliant && warningDisplayed && requiredSafeguards
theorem hazardVehicleAccess15Positive : hazardVehicleAccess15 true true true true true true true true true = true := rfl
example : hazardVehicleAccess15 true true true true true true true true true = true := rfl
example : hazardVehicleAccess15 true true true false true true true true true = false := rfl
def mustDesignateAndPost15 (trafficPolice protectedWaterZone : Bool) : Bool :=
  trafficPolice && protectedWaterZone
example : mustDesignateAndPost15 true true = true := rfl
example : mustDesignateAndPost15 false true = false := rfl

end LocalLaw.«辽宁省».«营口市».«营口市饮用水水源保护区污染防治条例».Extra15

import Std

/- 《乌兰察布市城市园林绿化条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2021-08-18，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市城市园林绿化条例»

/- 原文
第四十一条　违反本条例第十五条规定，建设单位在主体工程竣工后的第一个绿化季节内未完成附属园林绿化的，责令限期改正，处绿化工程造价百分之五以上百分之十以下罚款。
-/

/- 逾期未完成附属绿化的罚款幅度。违反第十五条且在主体工程竣工后的第一个绿化季节内未完成时，罚款为绿化工程造价的百分之五至十 -/
def lateGreeningFine (violatesArticle15 finishedInFirstSeason : Bool)
    (cost fine : Nat) : Prop :=
  violatesArticle15 = true ∧ finishedInFirstSeason = false ∧
    5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost

theorem lateGreeningFineRange (cost fine : Nat) :
    lateGreeningFine true false cost fine ↔
      5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost := by
  simp [lateGreeningFine]

example : lateGreeningFine true false 10000 500 := by
  unfold lateGreeningFine
  decide

example : ¬ lateGreeningFine true false 10000 1001 := by
  unfold lateGreeningFine
  decide

/- 原文
第四十三条　违反本条例第二十三条第二款、第三款规定，临时占用城市园林绿地期满不退还或者临时占用未办理延长审批手续的，责令限期改正，退还绿地，恢复绿地原状，处每平方米2000元罚款。
-/

/- 临时占用绿地违规的单位面积罚款。在违反所引两款规定的范围内，期满不退还或者临时占用未办理延长审批手续时，每平方米罚款二千元 -/
def temporaryOccupationFine (violatesReferencedParagraphs notReturnedOnExpiry
    missingExtensionApproval : Bool) (areaInSquareMeters : Nat) : Option Nat :=
  if violatesReferencedParagraphs && (notReturnedOnExpiry || missingExtensionApproval) then
    some (2000 * areaInSquareMeters)
  else
    none

theorem temporaryOccupationFineWhenNotReturned (missingApproval : Bool) (area : Nat) :
    temporaryOccupationFine true true missingApproval area = some (2000 * area) := by
  simp [temporaryOccupationFine]

example : temporaryOccupationFine true false true 3 = some 6000 := by decide
example : temporaryOccupationFine true false false 3 = none := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市城市园林绿化条例»


/- 《乌兰察布市城市园林绿化条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2021-08-18，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市城市园林绿化条例».Extra19

/- 原文
第十九条　鼓励、推广和发展多种形式的立体绿化、利用城市地下空间顶板进行绿化，建设符合标准的林荫停车场和设施完善的城市生态廊道以及绿道。
-/

/- 鼓励推广的绿化形式。涵盖多种立体绿化、地下空间顶板绿化、符合标准的林荫停车场、设施完善的城市生态廊道和绿道 -/
inductive GreeningProject where
  | vertical | undergroundRoof | shadedParking (meetsStandards : Bool)
  | ecologicalCorridor (completeFacilities : Bool) | greenway

def promotedGreening : GreeningProject → Bool
  | .vertical | .undergroundRoof | .greenway => true
  | .shadedParking meetsStandards => meetsStandards
  | .ecologicalCorridor completeFacilities => completeFacilities

theorem shadedParkingNeedsStandards (meetsStandards : Bool) :
    promotedGreening (.shadedParking meetsStandards) = true ↔ meetsStandards = true :=
  Iff.rfl

example : promotedGreening .undergroundRoof = true := rfl
example : promotedGreening (.shadedParking false) = false := rfl

/- 原文
第二十四条　划入森林资源管理范围内的城市园林绿地占用和临时占用手续，按林业用地报批。
-/

/- 森林资源管理范围内的城市园林绿地。永久或临时占用均按林业用地报批 -/
inductive GreenLandUse where
  | occupy | occupyTemporarily

def forestLandApproval (insideForestManagement : Bool) : GreenLandUse → Bool
  | .occupy | .occupyTemporarily => insideForestManagement

theorem temporaryForestApproval :
    forestLandApproval true .occupyTemporarily = true := rfl

example : forestLandApproval true .occupy = true := rfl
example : forestLandApproval false .occupyTemporarily = false := rfl

/- 原文
第四十条　违反本条例第十四条规定，建设单位未按照城市园林绿化工程设计方案施工，责令停止施工，限期改正或者采取其他补救措施。
-/

/- 未按园林绿化设计方案施工。建设单位违反第十四条时，责令停止施工并限期改正或者采取其他补救措施 -/
inductive DesignViolationFollowUp where
  | correctByDeadline | otherRemedy

def article40Order (constructionUnit : Bool) (followsDesign : Bool)
    (followUp : DesignViolationFollowUp) : Option (Bool × DesignViolationFollowUp) :=
  if constructionUnit && !followsDesign then some (true, followUp) else none

theorem stopAndFollowUp (followUp : DesignViolationFollowUp) :
    article40Order true false followUp = some (true, followUp) := rfl

example : article40Order true false .otherRemedy = some (true, .otherRemedy) := rfl
example : article40Order true true .correctByDeadline = none := rfl

/- 原文
第四十二条　违反本条例第二十二条、第二十三条第一款规定，擅自侵占城市园林绿地，转让、买卖、抵押、租赁、置换城市园林绿地，在城市绿地内进行与绿地保护管理无关的建设或者占用绿地的活动，责令停止违法行为，限期改正，处所占土地价值三倍罚款。
-/

/- 擅自侵占、处分和违规利用城市园林绿地。对符合条文条件的所列违规行为责令停止、限期改正并处所占土地价值三倍罚款 -/
inductive GreenLandViolation where
  | encroachment | transfer | sale | mortgage | lease | exchange
  | unrelatedConstruction | landOccupyingActivity

structure GreenLandOrder where
  stopViolation : Bool
  correctByDeadline : Bool
  fine : Nat
  deriving DecidableEq

def article42Order (violation : Option GreenLandViolation)
    (occupiedValue : Nat) : Option GreenLandOrder :=
  violation.map fun _ => ⟨true, true, 3 * occupiedValue⟩

theorem mortgageFine (occupiedValue : Nat) :
    article42Order (some .mortgage) occupiedValue =
      some ⟨true, true, 3 * occupiedValue⟩ := rfl

example : article42Order (some .lease) 100 = some ⟨true, true, 300⟩ := rfl
example : article42Order none 100 = none := rfl

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市城市园林绿化条例».Extra19

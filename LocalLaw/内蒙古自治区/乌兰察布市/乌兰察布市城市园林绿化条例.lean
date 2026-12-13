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

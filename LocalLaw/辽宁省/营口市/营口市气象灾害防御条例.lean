import Std

/- 《营口市气象灾害防御条例》
营口市人民代表大会常务委员会 · 索引公布日 2024-10-17，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市气象灾害防御条例»

/- 原文
第十二条　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。投入使用后的雷电防护装置实行定期检测制度。对爆炸和火灾危险环境场所的雷电防护装置应当每半年检测一次，其他场所的雷电防护装置应当每年检测一次。
市、县（市）区气象主管机构应当会同有关部门加强对雷电防护装置检测工作的管理和监督检查。
-/

/- 在用雷电防护装置的检测频率。以月份表示法定的最长检测间隔，爆炸和火灾危险环境场所适用半年期，其他场所适用一年期。 -/
def inspectionIntervalMonths (hazardousSite : Bool) : Nat :=
  if hazardousSite then 6 else 12

def meetsInspectionInterval (hazardousSite : Bool) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ inspectionIntervalMonths hazardousSite

theorem hazardousInspectionIntervalIsShorter (elapsedMonths : Nat)
    (h : meetsInspectionInterval true elapsedMonths) :
    meetsInspectionInterval false (elapsedMonths + 6) := by
  change elapsedMonths ≤ 6 at h
  change elapsedMonths + 6 ≤ 12
  omega

example : meetsInspectionInterval true 6 := by
  unfold meetsInspectionInterval inspectionIntervalMonths
  decide

example : ¬ meetsInspectionInterval true 7 := by
  unfold meetsInspectionInterval inspectionIntervalMonths
  decide

end LocalLaw.«辽宁省».«营口市».«营口市气象灾害防御条例»

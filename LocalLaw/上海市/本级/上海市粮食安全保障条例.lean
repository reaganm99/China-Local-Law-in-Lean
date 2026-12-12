import Std

/- 《上海市粮食安全保障条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
-/

namespace LocalLaw.«上海市».«上海市粮食安全保障条例»

/- 原文
第二十四条　本市政府成品粮储备规模应当符合国家规定的要求。区级政府粮食储备应当按照国家规定优先满足成品粮储备要求。鼓励承储政府粮食储备的企业或者其他组织提高小包装成品粮的储备比例。
轮入的政府成品粮储备应当由当年新粮加工，当年新粮未收获前，可以由上一年度新粮加工。
-/

/- 第二款。轮入的政府成品粮可由当年新粮加工。在当年新粮尚未收获时，也可由上一年度新粮加工。 -/
inductive RotationGrainSource where
  | currentYear
  | previousYear
  | older

def eligibleRotationGrain (currentYearHarvested : Bool) : RotationGrainSource → Bool
  | .currentYear => true
  | .previousYear => !currentYearHarvested
  | .older => false

theorem previousYearDisallowedAfterHarvest :
    eligibleRotationGrain true .previousYear = false := rfl

example : eligibleRotationGrain false .previousYear = true := by decide
example : eligibleRotationGrain false .older = false := by decide

/- 原文
第三十二条　从事粮食收购、储存及其运输和政策性粮食购销活动的经营者，应当建立粮食质量安全档案，如实记录质量等级、品质情况、药剂使用情况以及其他有关质量安全信息。粮食质量安全档案的保存期不得少于三年。粮食物资储备部门应当对相关经营者加强指导。
-/

/- 第一、二句。从事所列活动的经营者须建立粮食质量安全档案，如实记录规定信息，保存期至少三年。 -/
def grainRecordsCompliant (established accurateReport : Bool) (retentionYears : Nat) : Bool :=
  established && accurateReport && decide (3 ≤ retentionYears)

theorem twoYearsInsufficientForGrainRecords :
    grainRecordsCompliant true true 2 = false := by decide

example : grainRecordsCompliant true true 3 = true := by decide
example : grainRecordsCompliant true false 5 = false := by decide

end LocalLaw.«上海市».«上海市粮食安全保障条例»

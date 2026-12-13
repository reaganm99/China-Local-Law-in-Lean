import Std

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区呼伦湖国家级自然保护区条例»

/- 原文
第二十九条　因教学科研观测需要，进入缓冲区从事非破坏性的科学研究、教学实习和标本采集活动的，应当于三十日前向保护区管理机构提交书面申请和活动计划，经保护区管理机构批准后方可进入。
从事前款活动的单位和个人，应当向保护区管理机构提交活动成果副本。
-/

/- 因教学科研观测需要申请进入缓冲区开展所列非破坏性活动。书面申请和活动计划须提前至少三十日提交并获批准 -/
def BufferEntryConditions (leadDays : Nat) (written plan approved : Bool) : Prop :=
  30 ≤ leadDays ∧ written = true ∧ plan = true ∧ approved = true

theorem earlySubmissionRequired {leadDays : Nat} {written plan approved : Bool}
    (entry : BufferEntryConditions leadDays written plan approved) : 30 ≤ leadDays :=
  entry.1

example : BufferEntryConditions 30 true true true := by unfold BufferEntryConditions; decide
example : ¬ BufferEntryConditions 29 true true true := by unfold BufferEntryConditions; decide

/- 原文
第三十条　在实验区从事旅游、食宿、餐饮、娱乐业等经营活动的单位和个人，应当依法办理有关手续，在保护区管理机构指定地点或者范围从事经营活动，并设置垃圾、废水处理等设施，服从保护区管理机构的监督管理。
-/

/- 实验区内所列经营活动。经营活动须办理手续，在指定范围内开展，设置处理设施并接受监督 -/
def OperatingConditions (formalities designated waste wastewater oversight : Bool) : Prop :=
  formalities = true ∧ designated = true ∧ waste = true ∧
  wastewater = true ∧ oversight = true

theorem wastewaterFacilityRequired {formalities designated waste wastewater oversight : Bool}
    (compliant : OperatingConditions formalities designated waste wastewater oversight) :
    wastewater = true := compliant.2.2.2.1

example : OperatingConditions true true true true true := by unfold OperatingConditions; decide
example : ¬ OperatingConditions true true true false true := by unfold OperatingConditions; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区呼伦湖国家级自然保护区条例»

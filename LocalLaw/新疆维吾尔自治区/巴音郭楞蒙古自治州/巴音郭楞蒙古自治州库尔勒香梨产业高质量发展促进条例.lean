import Std

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2023-08-18，施行日 2023-08-18
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例»

/- 原文
第六条　自治州人民政府应当编制自治州库尔勒香梨产业高质量发展规划，库尔勒香梨产区县（市）人民政府应当根据自治州库尔勒香梨产业高质量发展规划，结合实际编制本县（市）库尔勒香梨产业高质量发展规划并组织实施。
库尔勒香梨产业高质量发展规划应当包括发展目标、规模布局、建设任务、保障措施等内容，并与国土空间规划、生态环境保护规划、用水总量控制方案等相衔接。
-/

/- 第二款，产业发展规划列举的内容及衔接要求。规划包含发展目标、规模布局、建设任务、保障措施，并衔接国土空间规划、生态环境保护规划和用水总量控制方案。 -/
def listedPlanRequirements
    (goals layout tasks safeguards spatial environmental water : Bool) : Prop :=
  goals = true ∧ layout = true ∧ tasks = true ∧ safeguards = true ∧
    spatial = true ∧ environmental = true ∧ water = true

theorem listed_plan_requires_water_alignment {goals layout tasks safeguards spatial environmental water : Bool}
    (h : listedPlanRequirements goals layout tasks safeguards spatial environmental water) :
    water = true :=
  h.2.2.2.2.2.2

example : listedPlanRequirements true true true true true true true := by
  unfold listedPlanRequirements
  decide
example : ¬ listedPlanRequirements true true true true true true false := by
  unfold listedPlanRequirements
  decide

/- 原文
第二十九条　鼓励库尔勒香梨生产经营主体依法申请使用地理标志证明商标、地理标志保护产品专用标志、农产品地理标志。
获准使用地理标志证明商标、地理标志保护产品专用标志、农产品地理标志的库尔勒香梨生产经营主体，应当在其种植、生产的库尔勒香梨产品的标识、标签、说明书或者广告上标注地理标志证明商标、地理标志保护产品专用标志、农产品地理标志。
-/

/- 第二款，获准使用的生产经营主体标注义务。对获准使用的主体及其种植、生产的产品，标注可载于标识、标签、说明书或者广告。 -/
def markingOnListedMedium (identifier label instructions advertisement : Bool) : Bool :=
  identifier || label || instructions || advertisement

def approvedOperatorMarking (approved ownProduct identifier label instructions advertisement : Bool) : Prop :=
  approved = true → ownProduct = true →
    markingOnListedMedium identifier label instructions advertisement = true

theorem advertisement_suffices_for_marking :
    approvedOperatorMarking true true false false false true := by
  intro _ _
  rfl

example : approvedOperatorMarking true true false true false false := by
  intro _ _
  rfl
example : ¬ approvedOperatorMarking true true false false false false := by
  intro h
  cases h rfl rfl

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例»

import Std

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612837c4707748
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国义务教育法》条例»

/- 原文
第三十条　在正常情况下，省、市、县地方机动财力应安排百分之二十以上作为教育专项补助费，并对边远山区、贫困地区给予特殊照顾。城市维护费中应安排一定比例用于义务教育。 \
-/

/- 省、市、县地方机动财力的教育专项补助费。在正常情况下，教育专项补助费至少占地方机动财力的百分之二十。 -/
def educationSubsidyCompliant (normal : Bool) (available subsidy : Nat) : Prop :=
  normal = true → available ≤ 5 * subsidy

theorem educationSubsidyThreshold (available subsidy : Nat) :
    educationSubsidyCompliant true available subsidy ↔ available ≤ 5 * subsidy := by
  simp [educationSubsidyCompliant]

example : educationSubsidyCompliant true 100 20 := by
  unfold educationSubsidyCompliant
  decide

example : ¬ educationSubsidyCompliant true 100 19 := by
  unfold educationSubsidyCompliant
  decide

/- 原文
第三十八条　凡企业、事业单位和其他社会力量举办中小学校必须具备固定的教学场所，必要的教学设备，胜任教育、教学工作的教师和有保证的资金来源，并须经县级以上教育行政部门批准。\
-/

/- 社会力量举办中小学校的办学条件。固定教学场所、必要设备、胜任教师、有保证的资金来源和县级以上教育行政部门批准均为必要条件。 -/
def schoolConditions (venue equipment teachers funding approval : Bool) : Prop :=
  venue = true ∧ equipment = true ∧ teachers = true ∧ funding = true ∧ approval = true

theorem schoolConditionsRequireFundingAndApproval (venue equipment teachers funding approval : Bool)
    (h : schoolConditions venue equipment teachers funding approval) :
    funding = true ∧ approval = true :=
  h.2.2.2

example : schoolConditions true true true true true := by
  unfold schoolConditions
  decide

example : ¬ schoolConditions true true true true false := by
  unfold schoolConditions
  decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国义务教育法》条例»

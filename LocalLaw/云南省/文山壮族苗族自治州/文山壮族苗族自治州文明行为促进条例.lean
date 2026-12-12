import Std

/- 《文山壮族苗族自治州文明行为促进条例》
文山壮族苗族自治州人民代表大会常务委员会 · 索引公布日 2022-11-30，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州文明行为促进条例»

/- 原文
第二十一条　国家机关、企事业单位以及其他社会组织应当将文明行为规范纳入本单位入职培训、岗位培训内容。
各窗口服务行业、单位应当将文明行为规范纳入职业规范要求和岗位培训内容，教育和督促工作人员做到言行文明、服务规范，发挥窗口的文明示范作用。
学校和其他教育机构应当将文明行为规范纳入教育内容，开展形式多样的文明教育实践活动，促进文明行为习惯的养成，提高教职工和学生文明素养。
-/

/- 第一、二款所列培训和职业规范要求可同时适用。适用第一款的单位须在入职与岗位培训纳入文明行为规范，窗口服务单位还须符合第二款的职业规范和岗位培训要求。 -/
def civilTrainingCompliant (generalUnit windowService induction post professional : Bool) : Prop :=
  (generalUnit = true → induction = true ∧ post = true) ∧
    (windowService = true → professional = true ∧ post = true)

theorem dualScopeTrainingRequiresInduction (induction : Bool)
    (h : civilTrainingCompliant true true induction true true) : induction = true :=
  (h.1 rfl).1

example : civilTrainingCompliant true true true true true := by
  unfold civilTrainingCompliant
  decide

example : ¬ civilTrainingCompliant true true true true false := by
  unfold civilTrainingCompliant
  decide

/- 原文
第二十八条　交通运输、环境卫生、物业等服务行业对服务区域内的不文明行为，可以予以劝阻、制止；劝阻或者制止无效的，可以及时报告有关行政执法部门。
-/

/- 服务行业依本条报告的条件。服务区域内的不文明行为，经劝阻或制止无效，可以及时报告有关行政执法部门。 -/
def serviceIndustryMayReport (withinServiceArea uncivilBehavior persuasionFailed
    interventionFailed : Bool) : Prop :=
  withinServiceArea = true ∧ uncivilBehavior = true ∧
    (persuasionFailed = true ∨ interventionFailed = true)

theorem failedPersuasionAllowsReport (interventionFailed : Bool) :
    serviceIndustryMayReport true true true interventionFailed :=
  ⟨rfl, rfl, Or.inl rfl⟩

example : serviceIndustryMayReport true true false true := by
  unfold serviceIndustryMayReport
  decide

example : ¬ serviceIndustryMayReport false true true true := by
  unfold serviceIndustryMayReport
  decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州文明行为促进条例»

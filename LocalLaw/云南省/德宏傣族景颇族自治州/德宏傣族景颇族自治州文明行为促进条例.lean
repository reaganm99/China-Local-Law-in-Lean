import Std

/- 《德宏傣族景颇族自治州文明行为促进条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州文明行为促进条例»

/- 原文
第十八条　国家机关、企业事业单位和社会组织应当将文明行为规范纳入本单位职业规范要求，并将文明行为纳入本单位入职培训、岗位培训内容。
各窗口服务行业、单位应当根据本行业、本单位的特点，制定文明行为规范引导措施，打造文明服务品牌。
-/

/- 第一款。国家机关、企业事业单位和社会组织应将文明行为纳入职业规范与两种培训。 -/
def workplaceCivilConductRequirementsMet (covered occupationCode
    onboarding roleTraining : Bool) : Bool :=
  !covered || (occupationCode && onboarding && roleTraining)

theorem roleTrainingRequired (occupationCode onboarding : Bool) :
    workplaceCivilConductRequirementsMet true occupationCode onboarding false = false := by
  simp [workplaceCivilConductRequirementsMet]

example : workplaceCivilConductRequirementsMet true true true true = true := by decide
example : workplaceCivilConductRequirementsMet true true true false = false := by decide

/- 原文
第二十一条　任何单位和个人都有权劝阻、制止、投诉、举报不文明行为，对文明行为促进工作进行监督，提出批评建议。
受理投诉、举报的部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限，并向举报人、投诉人反馈处理结果，对举报人、投诉人的身份信息予以保密。
-/

/- 第二款。受理部门应公开投诉举报方式、受理程序及办结时限，向投诉人、举报人反馈处理结果并保密其身份信息。 -/
def complaintHandlingRequirementsMet (receivingDepartment channelsPublished processPublished
    deadlinePublished resultGiven identityProtected : Bool) : Bool :=
  !receivingDepartment ||
    (channelsPublished && processPublished && deadlinePublished && resultGiven && identityProtected)

theorem complaintIdentityConfidentialityRequired
    (channelsPublished processPublished deadlinePublished resultGiven : Bool) :
    complaintHandlingRequirementsMet true channelsPublished processPublished
      deadlinePublished resultGiven false = false := by
  simp [complaintHandlingRequirementsMet]

example : complaintHandlingRequirementsMet true true true true true true = true := by decide
example : complaintHandlingRequirementsMet true true true true true false = false := by decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州文明行为促进条例»

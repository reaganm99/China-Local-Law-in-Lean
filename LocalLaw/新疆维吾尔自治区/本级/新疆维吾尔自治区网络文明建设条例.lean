import Std

/- 《新疆维吾尔自治区网络文明建设条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区网络文明建设条例»

/- 原文
第十一条　国家机关、企业事业单位、社会团体和其他组织应当将网络文明教育纳入任职培训和岗位培训内容，加强对工作人员的培训培养。
教育行政部门、学校和其他教育机构应当将网络文明教育纳入素质教育内容，开展形式多样的网络文明教育实践活动，提升青少年学生的网络文明素养。
-/

/- 第一款，任职培训与岗位培训。适用组织须将网络文明教育同时纳入任职培训和岗位培训。 -/
def trainingInclusion (appointmentTraining postTraining : Bool) : Bool :=
  appointmentTraining && postTraining

theorem missing_post_training_fails (appointmentTraining : Bool) :
    trainingInclusion appointmentTraining false = false := by
  cases appointmentTraining <;> rfl

example : trainingInclusion true true = true := rfl
example : trainingInclusion true false = false := rfl

/- 原文
第二十一条　国家机关、事业单位、群团组织等通过互联网政务应用发布信息的，应当确保发布信息内容的权威性、真实性和准确性。
-/

/- 政务应用发布信息的内容要求。政务应用发布信息须同时具备权威性、真实性和准确性。 -/
def officialReleaseContent (authoritative truthful accurate : Bool) : Bool :=
  authoritative && truthful && accurate

theorem inaccurate_official_release_fails (authoritative truthful : Bool) :
    officialReleaseContent authoritative truthful false = false := by
  cases authoritative <;> cases truthful <;> rfl

example : officialReleaseContent true true true = true := rfl
example : officialReleaseContent true true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区网络文明建设条例»

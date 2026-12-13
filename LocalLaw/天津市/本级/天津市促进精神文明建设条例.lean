import Std

/- 《天津市促进精神文明建设条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-11-21，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
-/

namespace LocalLaw.«天津市».«天津市促进精神文明建设条例»

/- 原文
第四十七条　获得国家或者市级精神文明表彰的人员，市、区人民政府应当将其纳入政府公共就业服务范围，对符合就业困难条件的优先纳入就业援助。
鼓励用人单位在招聘招录时，同等条件下优先聘用录用获得精神文明表彰的人员。申请在本市落户的予以加分奖励。
-/

/- 精神文明表彰后的公共就业服务和优先援助。国家级或市级表彰触发公共就业服务，优先就业援助另须符合就业困难条件。 -/
def publicEmploymentServiceRequired (nationalAward cityAward : Bool) : Prop :=
  nationalAward = true ∨ cityAward = true

def priorityEmploymentAidRequired (nationalAward cityAward employmentHardship : Bool) : Prop :=
  publicEmploymentServiceRequired nationalAward cityAward ∧ employmentHardship = true

theorem priority_aid_requires_service_and_hardship (nationalAward cityAward employmentHardship : Bool)
    (priority : priorityEmploymentAidRequired nationalAward cityAward employmentHardship) :
    (nationalAward = true ∨ cityAward = true) ∧ employmentHardship = true := by
  exact ⟨priority.1, priority.2⟩

example : priorityEmploymentAidRequired false true true := by
  unfold priorityEmploymentAidRequired publicEmploymentServiceRequired
  decide

example : ¬ priorityEmploymentAidRequired true false false := by
  unfold priorityEmploymentAidRequired publicEmploymentServiceRequired
  decide

end LocalLaw.«天津市».«天津市促进精神文明建设条例»


/- 《天津市促进精神文明建设条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-11-21，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
-/

namespace LocalLaw.«天津市».«本级».«天津市促进精神文明建设条例».Extra29

/- 原文
第二十九条　加强军民共建精神文明，广泛开展拥军优属、拥政爱民活动，巩固发展军政军民团结。
-/

/- 军民共建精神文明政策。加强双方精神文明共建及军人优属等社会活动 -/
def civilMilitaryPublicCultureCooperation (civilMilitaryCooperation publicCivicDevelopment communitySupportProgram : Bool) : Bool :=
  civilMilitaryCooperation && publicCivicDevelopment && communitySupportProgram

theorem civilMilitaryPublicCultureCooperationBoundary :
    civilMilitaryPublicCultureCooperation true true true = true ∧ civilMilitaryPublicCultureCooperation true true false = false := by decide

example : civilMilitaryPublicCultureCooperation true true true = true := by decide
example : civilMilitaryPublicCultureCooperation true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市促进精神文明建设条例».Extra29

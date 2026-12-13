import Std

/- 《临沂市文明行为促进条例》
临沂市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市文明行为促进条例»

/- 原文
第九条　鼓励下列行为：
（一）见义勇为；
（二）紧急救助；
（三）无偿献血，捐献造血干细胞、遗体、人体器官（组织）；
（四）慈善公益活动；
（五）志愿服务活动。
-/

/- 第四项和第五项。慈善公益和志愿服务列入鼓励事项 -/
def encouragedCivicActivity (charitablePublicBenefit volunteerService : Bool) : Bool :=
  charitablePublicBenefit || volunteerService

theorem volunteerServiceEncouraged :
    encouragedCivicActivity false true = true := by decide

example : encouragedCivicActivity true false = true := by decide
example : encouragedCivicActivity false false = false := by decide

/- 原文
第二十六条　市、县（区）人民政府及有关部门应当建立文明行为记录制度，对获得县级以上道德模范、优秀志愿者等称号，或者文明行为按照规定受到县级以上人民政府表彰的，记入个人档案或者个人信用记录，并录入公共信用信息平台，但是受表彰人员自愿放弃的除外。
-/

/- 文明行为记录条件。获得县级以上相应称号或者按规定受到县级以上人民政府表彰者，除自愿放弃外，须记入个人档案或个人信用记录并录入公共信用信息平台 -/
def civicRecordComplies (qualifyingTitle qualifyingCommendation optedOut
    personalArchive personalCredit publicPlatform : Bool) : Bool :=
  !(qualifyingTitle || qualifyingCommendation) || optedOut ||
    ((personalArchive || personalCredit) && publicPlatform)

theorem personalRecordRequired :
    civicRecordComplies false true false false false true = false := by decide

example : civicRecordComplies true false false false true true = true := by decide
example : civicRecordComplies true false true false false false = true := by decide
example : civicRecordComplies true false false true false false = false := by decide

/- 原文
第三十二条　公安机关交通管理、交通运输等主管部门应当倡导文明出行，建设实时、全覆盖的道路监控系统，实现城市道路交通管理执法的常态化、规范化，依法制止交通不文明行为，及时查处交通违法行为。
-/

/- 交通违法行为查处。主管部门对交通违法行为负及时查处义务 -/
def meetsTrafficEnforcementDuty (trafficViolation timelyInvestigationAndHandling : Bool) : Bool :=
  !trafficViolation || timelyInvestigationAndHandling

theorem untimelyTrafficEnforcement :
    meetsTrafficEnforcementDuty true false = false := by decide

example : meetsTrafficEnforcementDuty true true = true := by decide
example : meetsTrafficEnforcementDuty false false = true := by decide

/- 原文
第三十五条　公安机关应当依法制止和查处扰乱公共秩序、危害网络安全等违反治安管理的不文明行为。
-/

/- 扰乱公共秩序的行为。对扰乱公共秩序且违反治安管理的不文明行为，公安机关负依法制止和查处义务 -/
def compliesWithPublicOrderDuty (qualifyingConduct lawfullyStopped lawfullyHandled : Bool) : Bool :=
  !qualifyingConduct || (lawfullyStopped && lawfullyHandled)

theorem publicOrderHandlingRequired :
    compliesWithPublicOrderDuty true true false = false := by decide

example : compliesWithPublicOrderDuty true true true = true := by decide
example : compliesWithPublicOrderDuty true false true = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市文明行为促进条例»

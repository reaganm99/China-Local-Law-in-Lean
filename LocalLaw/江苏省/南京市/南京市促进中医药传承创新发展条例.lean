import Std

/- 《南京市促进中医药传承创新发展条例》
南京市人民代表大会常务委员会 · 索引公布日 2023-10-10，施行日 2023-11-16
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
-/

namespace LocalLaw.«江苏省».«南京市».«南京市促进中医药传承创新发展条例»

/- 原文
第三十六条　发展和改革、财政、人力资源和社会保障、医疗保障等有关行政主管部门制定中医药有关政策，应当听取同级中医药主管部门的意见。
中医药主管部门应当组织成立由医疗、教学、科研、管理等专业人员组成的中医药传承创新发展专家委员会，为有关部门制定中医药政策提供决策咨询和技术支持。
-/

/- 第一款政策制定征求意见。有关行政主管部门制定中医药政策时，须听取同级中医药主管部门意见。 -/
def policyConsultationCompliant
    (relevantDepartment draftsRelatedPolicy heardPeerAuthority : Bool) : Bool :=
  !(relevantDepartment && draftsRelatedPolicy) || heardPeerAuthority

theorem higherLevelOpinionInsufficient (heardHigherAuthority : Bool) :
    (heardHigherAuthority && policyConsultationCompliant true true false) = false := by
  cases heardHigherAuthority <;> rfl

example : policyConsultationCompliant true true true = true := rfl
example : policyConsultationCompliant true true false = false := rfl

/- 原文
第四十三条　开展与中医药有关的下列活动，中医药主管部门应当会同有关行政主管部门成立中医药评审、评估、鉴定的专门组织，或者以中医药专家为主实行同行评议：
（一）中医药科研项目评审、成果评价；
（二）中医药团体或者个人表彰、奖励的评审；
（三）中医药专业技术职务任职资格的评审；
（四）中医医疗服务项目与价格的确定；
（五）中医药医疗、教学、科研机构的评审；
（六）法律、行政法规规定的其他活动。
-/

/- 第二、三项的评审程序。对表彰奖励和专业技术职务任职资格评审，应会同有关主管部门成立专门组织，或者以中医药专家为主实行同行评议。 -/
def reviewProcedureCompliant
    (awardReview qualificationReview jointEstablishment specialistBody
      peerReview predominantlyExperts : Bool) : Bool :=
  !(awardReview || qualificationReview) ||
    (jointEstablishment && specialistBody) || (peerReview && predominantlyExperts)

theorem unilateralOrganizationInsufficient (predominantlyExperts : Bool) :
    reviewProcedureCompliant true false false true false predominantlyExperts = false := rfl

example : reviewProcedureCompliant false true false false true true = true := rfl
example : reviewProcedureCompliant false true false false true false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市促进中医药传承创新发展条例»

import Std

/- 《三门峡市居家社区养老服务促进条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2024-12-16，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市居家社区养老服务促进条例»

/- 原文
第三条　居家社区养老服务坚持以人民为中心的发展思想，与经济社会发展水平相适应，遵循党委领导、政府主导，家庭尽责、社会参与，市场运作、就近便利，保障基本、普惠多样的原则。
-/

/- 政府主导和社会参与原则。列明原则同时包括政府主导、社会参与。 -/
def meetsLeadershipAndParticipation (governmentLead socialParticipation : Bool) : Bool :=
  governmentLead && socialParticipation
theorem principlesRequireSocialParticipation (lead : Bool) :
    meetsLeadershipAndParticipation lead false = false := by
  cases lead <;> decide
example : meetsLeadershipAndParticipation true true = true := by decide
example : meetsLeadershipAndParticipation false true = false := by decide

/- 原文
第十五条　居家社区养老服务主要包括下列内容：
（一）日间照料、助餐、助浴、助洁、助行、短期托养、代缴代购等日常生活服务；
（二）体检、医疗、康复、保健、安宁疗护等医疗护理服务；
（三）关怀访视、心理咨询、情绪疏导等精神慰藉服务；
（四）法律咨询、识骗防骗宣传、公证服务、人民调解、法律援助等法律服务；
（五）安全指导、紧急救援等安全保障服务；
（六）教育培训、文化娱乐、体育健身、休闲养生等服务；
（七）基本养老服务清单列出的其他服务内容。
-/

/- 第四项法律服务。列明法律咨询、公证服务、人民调解、法律援助属于养老法律服务。 -/
inductive ServiceKind where
  | consultation | notarization | mediation | legalAid | mealAssistance
def isListedLegalService : ServiceKind → Bool
  | .consultation | .notarization | .mediation | .legalAid => true
  | .mealAssistance => false
theorem mediationAndAidAreLegalServices :
    isListedLegalService .mediation = true ∧ isListedLegalService .legalAid = true := by decide
example : isListedLegalService .notarization = true := by decide
example : isListedLegalService .mealAssistance = false := by decide

/- 原文
第十七条　县（市）、区人民政府医疗保障部门应当为享受最低生活保障、特困供养及其他符合条件的老年人，参加城乡居民基本医疗保险所需个人缴费部分给予分类救助。
-/

/- 城乡居民医保个人缴费分类救助资格。三类符合规定的老年人参加城乡居民基本医保所需个人缴费可获分类救助。 -/
def qualifiesForPremiumAid
    (elder residentInsurance minimumAllowance hardship otherEligible : Bool) : Bool :=
  elder && residentInsurance && (minimumAllowance || hardship || otherEligible)
theorem minimumAllowanceQualifies (hardship otherEligible : Bool) :
    qualifiesForPremiumAid true true true hardship otherEligible = true := by
  simp [qualifiesForPremiumAid]
example : qualifiesForPremiumAid true true false true false = true := by decide
example : qualifiesForPremiumAid true true false false false = false := by decide

/- 原文
第十九条　市、县（市）、区人民政府卫生健康部门应当指导、督促基层医疗卫生机构，为老年人提供以下服务：
（一）结合国家基本卫生服务项目，建立个人健康档案，加强老年人健康管理服务，定期为老年人提供体检、健康评估、健康咨询等专业化服务；
（二）扩大失能、重病、高龄、低收入老年人家庭医生签约覆盖率，为患常见病、慢性病的老年人提供跟踪诊疗服务；
（三）开展传染病预防，为患有常见病、慢性病、多发病的老年人提供医疗、护理、康复等指导，为有医疗需求的老年人提供优先就诊和预约转诊等服务。
-/

/- 第一项个人健康档案的指导督促职责。市、县（市）、区政府卫生健康部门指导督促基层医疗卫生机构建立老年人个人健康档案。 -/
inductive DepartmentTier where
  | city | county | district | township
def overseesElderHealthArchives : DepartmentTier → Bool
  | .city | .county | .district => true
  | .township => false
theorem countyDepartmentOverseesArchives : overseesElderHealthArchives .county = true := by decide
example : overseesElderHealthArchives .district = true := by decide
example : overseesElderHealthArchives .township = false := by decide

/- 原文
第三十八条　经济开发区、现代服务业开发区、城乡一体化示范区管理委员会根据市人民政府的授权，依照本条例做好居家社区养老服务相关工作。
-/

/- 开发区等管理委员会的授权依据。列明三类管理委员会根据市人民政府授权开展相关工作。 -/
def hasArticle38Basis (listedCommittee municipalAuthorization : Bool) : Bool :=
  listedCommittee && municipalAuthorization
theorem committeeRequiresMunicipalAuthorization (listedCommittee : Bool) :
    hasArticle38Basis listedCommittee false = false := by
  cases listedCommittee <;> decide
example : hasArticle38Basis true true = true := by decide
example : hasArticle38Basis false true = false := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市居家社区养老服务促进条例»

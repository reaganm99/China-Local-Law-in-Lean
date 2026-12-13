import Std

/- 《昌吉回族自治州促进农作物种子产业发展条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2024-06-28，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州促进农作物种子产业发展条例»

/- 原文
第九条　州、县（市）农业农村主管部门应当公布制种合同范本，引导农作物种子生产企业与农户、村民委员会、集体经济组织或者其他组织签订规范的制种合同。
-/

/- 州、县（市）农业农村主管部门的合同规范工作。农业农村主管部门应公布合同范本，并引导企业与农户、村民委员会、集体经济组织或其他组织签订规范合同。 -/
def article9ContractDuties (templatePublished signingGuidanceGiven : Bool) : Bool :=
  templatePublished && signingGuidanceGiven

theorem article9_publication_still_requires_guidance (signingGuidanceGiven : Bool) :
    article9ContractDuties true signingGuidanceGiven = true ↔ signingGuidanceGiven = true := by
  cases signingGuidanceGiven <;> decide

example : article9ContractDuties true true = true := by decide
example : article9ContractDuties true false = false := by decide

/- 原文
第十一条　农作物种子生产经营者依法自愿参加种子行业协会。
鼓励种子行业协会为成员和行业发展提供信息交流、技术培训、信用建设、市场营销和咨询等服务，按年度开展行业信用评价，评价结果应当向社会公布。
种子行业协会应当维护成员合法权益，加强行业自律管理。
-/

/- 种子行业协会的成员权益和行业自律义务。行业协会应当维护成员合法权益，并加强行业自律管理。 -/
def article11AssociationDuties (memberRightsProtected selfRegulationStrengthened : Bool) : Bool :=
  memberRightsProtected && selfRegulationStrengthened

theorem article11_self_regulation_still_requires_member_protection (memberRightsProtected : Bool) :
    article11AssociationDuties memberRightsProtected true = true ↔ memberRightsProtected = true := by
  cases memberRightsProtected <;> decide

example : article11AssociationDuties true true = true := by decide
example : article11AssociationDuties false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州促进农作物种子产业发展条例»


/- 《昌吉回族自治州促进农作物种子产业发展条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2024-06-28，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州促进农作物种子产业发展条例».Extra16

/- 原文
第十六条　鼓励农作物种子生产企业与高等院校、科研机构联合共建育种创新平台，打造集育种能力提升、新品种研发和成果转化为一体的种业科创空间。
-/

/- 扶持主体。鼓励种子企业和高校科研机构共建创新平台。 -/
def seedInnovationPlatform16 (cropSeedCompany higherEducationInstitution researchInstitute jointlyCreatesPlatform : Bool) : Bool := cropSeedCompany && (higherEducationInstitution || researchInstitute) && jointlyCreatesPlatform
theorem seedInnovationPlatform16Positive : seedInnovationPlatform16 true false true true = true := rfl
example : seedInnovationPlatform16 true false true true = true := rfl
example : seedInnovationPlatform16 true false false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州促进农作物种子产业发展条例».Extra16

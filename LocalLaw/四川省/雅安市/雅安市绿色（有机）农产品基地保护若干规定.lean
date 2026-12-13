import Std

/- 《雅安市绿色（有机）农产品基地保护若干规定》
雅安市人民代表大会常务委员会 · 索引公布日 2022-10-09，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
-/

namespace LocalLaw.«四川省».«雅安市».«雅安市绿色（有机）农产品基地保护若干规定»

/- 原文
第一条　为了加强绿色（有机）农产品基地保护，推进我市绿色产业发展，全面实施乡村振兴战略，根据《中华人民共和国乡村振兴促进法》《中华人民共和国农产品质量安全法》《农药管理条例》《四川省粮食安全保障条例》等法律法规，结合雅安市实际，制定本规定。
-/

/- 立法目的。列出基地保护、绿色产业和乡村振兴三项明示目的 -/
inductive BasePolicyGoal where
  | baseProtection | greenIndustry | ruralRevitalization | urbanTransit

def isExpressBasePurpose : BasePolicyGoal → Bool
  | .baseProtection | .greenIndustry | .ruralRevitalization => true
  | .urbanTransit => false

theorem greenIndustryIsExpressPurpose : isExpressBasePurpose .greenIndustry = true := rfl
example : isExpressBasePurpose .ruralRevitalization = true := rfl
example : isExpressBasePurpose .urbanTransit = false := rfl

/- 原文
第二十条　支持农民专业合作社引导其成员，在基地范围内推广优良品种，规范生产操作规程，提供农业投入品供应和使用、田间管理和品牌营销等服务，带动成员规模化经营和生产、加工、销售一体化发展。
鼓励基地农业生产主体成立绿色（有机）农产品行业协会，制定并推广行业规范，为协会会员提供信息和技术指导服务，督促会员依法从事生产活动，发挥行业自律作用。
-/

/- 第二款的协会成立。鼓励基地农业生产主体成立绿色（有机）农产品行业协会 -/
def associationFormationEncouraged (isBaseProducer isSpecifiedIndustryAssociation : Bool) : Bool :=
  isBaseProducer && isSpecifiedIndustryAssociation

theorem baseOperatorAssociationEncouraged (specified : Bool) :
    associationFormationEncouraged true specified = specified := rfl
example : associationFormationEncouraged true true = true := rfl
example : associationFormationEncouraged false true = false := rfl

/- 原文
第二十四条　违反规定造成基地生态环境损害的，市人民政府及其指定的部门或者机构有权请求赔偿义务人在合理期限内承担生态环境损害赔偿责任，法律规定的机关和有关组织可以依法提起公益诉讼。
-/

/- 生态环境损害赔偿请求。违规造成基地生态环境损害时，市政府及其指定部门或机构可以提出赔偿请求 -/
inductive CompensationClaimant where
  | cityGovernment | designatedDepartmentOrInstitution | other

def mayRequestBaseCompensation (violationCausedDamage : Bool) :
    CompensationClaimant → Bool
  | .cityGovernment | .designatedDepartmentOrInstitution => violationCausedDamage
  | .other => false

theorem eligibleCompensationClaimantRequired (damage : Bool) :
    mayRequestBaseCompensation damage .other = false := rfl
example : mayRequestBaseCompensation true .designatedDepartmentOrInstitution = true := rfl
example : mayRequestBaseCompensation false .cityGovernment = false := rfl

end LocalLaw.«四川省».«雅安市».«雅安市绿色（有机）农产品基地保护若干规定»

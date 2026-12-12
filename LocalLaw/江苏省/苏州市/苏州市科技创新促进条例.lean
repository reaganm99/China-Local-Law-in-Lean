import Std

/- 《苏州市科技创新促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-04-09
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市科技创新促进条例»

/- 原文
第十九条　利用财政性资金设立的高等学校和科研机构接受企业、其他社会组织委托的项目所形成的职务科技成果，双方可以自主约定成果归属、使用、收益分配等事项。合同约定科技成果归属高等学校和科研机构所有的，在不损害国家安全、国家利益和重大社会公共利益的前提下，按照国家有关规定赋予职务成果完成人（团队）科技成果所有权或者长期使用权。
-/

/- 财政性资金设立的高校、科研机构承担委托项目形成的职务科技成果。受企业或其他社会组织委托的项目形成职务科技成果时，符合机构及资金条件的双方可自主约定归属、使用和收益分配。 -/
inductive ResultCommissioner where
  | enterprise
  | otherSocialOrganization
  | other

def commissionedAgreementAllowed
    (publicFundsInstitution universityOrResearchInstitute serviceResult : Bool)
    (commissioner : ResultCommissioner) : Bool :=
  let coveredCommissioner :=
    match commissioner with
    | .enterprise | .otherSocialOrganization => true
    | .other => false
  publicFundsInstitution && universityOrResearchInstitute && serviceResult && coveredCommissioner

theorem commissionedServiceResultAgreement
    (publicFundsInstitution universityOrResearchInstitute serviceResult : Bool) :
    commissionedAgreementAllowed publicFundsInstitution universityOrResearchInstitute serviceResult .enterprise =
      commissionedAgreementAllowed publicFundsInstitution universityOrResearchInstitute serviceResult
        .otherSocialOrganization := by
  rfl

example : commissionedAgreementAllowed true true true .otherSocialOrganization = true := by decide
example : commissionedAgreementAllowed false true true .enterprise = false := by decide
example : commissionedAgreementAllowed true true true .other = false := by decide

/- 原文
第三十九条　市、县级市（区）人民政府应当对有突出贡献的科技人才给予优厚待遇和荣誉激励。
高等学校、科研机构等事业单位和国有企业按照国家和省有关规定，可以采用年薪制、协议工资制和项目工资制等分配方式，为科技人才及其团队合理确定薪酬，并可以采取股权、期权、分红等方式激励科技人才。
-/

/- 事业单位和国有企业为科技人才及其团队确定薪酬或采取激励措施。符合国家和省规定时，高校、科研机构等事业单位和国有企业可采用条文明列的工资分配方式，以及股权、期权、分红等激励方式。 -/
inductive TalentEmployer where
  | publicInstitution
  | stateOwnedEnterprise
  | other

inductive ListedTalentMeasure where
  | annualSalary
  | negotiatedSalary
  | projectSalary
  | equity
  | options
  | profitSharing

def talentMeasureAllowed (employer : TalentEmployer) (nationalRules provincialRules : Bool)
    (_measure : ListedTalentMeasure) : Bool :=
  match employer with
  | .publicInstitution | .stateOwnedEnterprise => nationalRules && provincialRules
  | .other => false

theorem talentPayAndIncentivesForCoveredEmployer (measure : ListedTalentMeasure) :
    talentMeasureAllowed .publicInstitution true true measure = true ∧
    talentMeasureAllowed .stateOwnedEnterprise true true measure = true := by
  constructor <;> rfl

example : talentMeasureAllowed .stateOwnedEnterprise true true .options = true := by decide
example : talentMeasureAllowed .publicInstitution true false .projectSalary = false := by decide
example : talentMeasureAllowed .other true true .equity = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市科技创新促进条例»

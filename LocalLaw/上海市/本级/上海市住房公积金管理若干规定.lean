import Std

/- 《上海市住房公积金管理若干规定》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127efb55a2f83
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
-/

namespace LocalLaw.«上海市».«本级».«上海市住房公积金管理若干规定»

/- 原文
第三条　住房公积金由国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工缴存。
-/

/- 住房公积金缴存主体。列举单位为缴存主体，其职工须处于在职状态。本模型不涉及缴存金额。 -/
inductive EmployerKind where
  | stateOrgan | stateEnterprise | urbanCollective | foreignInvested
  | urbanPrivate | otherUrbanEnterprise | publicInstitution
  | civilNonEnterprise | socialOrganization | outsideScope
  deriving DecidableEq

inductive Contributor where
  | employer | employee (active : Bool)

def housingFundContributor (kind : EmployerKind) (party : Contributor) : Bool :=
  decide (kind ≠ .outsideScope) &&
    match party with
    | .employer => true
    | .employee active => active

theorem coveredActiveEmployeeContributes (kind : EmployerKind)
    (covered : kind ≠ .outsideScope) :
    housingFundContributor kind (.employee true) = true := by
  simp [housingFundContributor, covered]

example : housingFundContributor .socialOrganization .employer = true := by decide
example : housingFundContributor .stateOrgan (.employee false) = false := by decide

end LocalLaw.«上海市».«本级».«上海市住房公积金管理若干规定»

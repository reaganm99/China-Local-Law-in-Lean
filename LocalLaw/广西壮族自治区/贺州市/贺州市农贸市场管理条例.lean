import Std

/- 《贺州市农贸市场管理条例》
贺州市人民代表大会常务委员会 · 索引公布日 2019-10-14，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市农贸市场管理条例»

/- 原文
第三十四条　有关部门及其工作人员在农贸市场规划、建设和监督管理工作中失职渎职、徇私舞弊、滥用职权、贪污受贿或者存在其他违法违规行为的，对负有责任的主管人员和其他直接责任人员，由其所在单位或者有关机关依法给予处分;构成犯罪的，依法追究刑事责任。
-/

/- 农贸市场工作中的责任追究。对失职渎职等违法违规行为负有主管责任或其他直接责任的人员依法处分，构成犯罪时依法追究刑事责任。 -/
def article34Consequences (coveredWork violation responsibleSupervisor
    directlyResponsible constitutesCrime : Bool) : Bool × Bool :=
  let discipline := coveredWork && violation && (responsibleSupervisor || directlyResponsible)
  (discipline, discipline && constitutesCrime)

theorem article34_criminalConductTriggersBothConsequences
    (directlyResponsible : Bool) :
    article34Consequences true true true directlyResponsible true = (true, true) := by
  simp [article34Consequences]

example : article34Consequences true true false true false = (true, false) := by decide
example : article34Consequences true true false false true = (false, false) := by decide

/- 原文
第三十五条　本条例下列用语的含义：
农贸市场，指依法设立，由市场开办者提供固定场所和相应设施、市场经营管理者实施经营管理、场内经营者在其中公开进行农产品、农副产品交易的场所。
市场开办者，指投资开办农贸市场的企业、事业单位、社会团体、其他组织或者个人。
市场经营管理者，指依法设立，从事农贸市场经营、服务和管理的企业法人、事业单位或者其他组织。
场内经营者，指在农贸市场内从事经营活动的企业、个体工商户、自然人或者其他组织。
-/

/- 农贸市场及参与者的术语。分别刻画农贸市场、市场开办者、市场经营管理者和场内经营者的成立要件及主体类型。 -/
inductive Article35Entity
  | enterprise | corporateEnterprise | publicInstitution | socialGroup
  | otherOrganization | individual | individualBusiness
  deriving DecidableEq

def article35Market (lawfullyEstablished fixedSiteFromFounder facilitiesFromFounder
    managedByOperator publicAgriculturalTradeByVendors : Bool) : Bool :=
  lawfullyEstablished && fixedSiteFromFounder && facilitiesFromFounder &&
    managedByOperator && publicAgriculturalTradeByVendors

def article35Founder (entity : Article35Entity) (investsAndEstablishes : Bool) : Bool :=
  investsAndEstablishes && (entity != .individualBusiness)

def article35Manager (entity : Article35Entity)
    (lawfullyEstablished operates serves manages : Bool) : Bool :=
  lawfullyEstablished && operates && serves && manages &&
    (entity == .corporateEnterprise || entity == .publicInstitution ||
      entity == .otherOrganization)

def article35Vendor (entity : Article35Entity) (tradesInMarket : Bool) : Bool :=
  tradesInMarket && (entity == .enterprise || entity == .corporateEnterprise ||
    entity == .individualBusiness || entity == .individual ||
    entity == .otherOrganization)

theorem article35_marketRequiresFacilities (lawful site managed trade : Bool) :
    article35Market lawful site false managed trade = false := by
  simp [article35Market]

example : article35Market true true true true true = true := by decide
example : article35Market true true false true true = false := by decide
example : article35Founder .socialGroup true = true := by decide
example : article35Founder .socialGroup false = false := by decide
example : article35Manager .corporateEnterprise true true true true = true := by decide
example : article35Manager .enterprise true true true true = false := by decide
example : article35Vendor .individualBusiness true = true := by decide
example : article35Vendor .individualBusiness false = false := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市农贸市场管理条例»

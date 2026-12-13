import Std

/- 《青岛市实施《中华人民共和国献血法》若干规定》
青岛市人民代表大会常务委员会 · 索引公布日 2020-01-15，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国献血法》若干规定»

/- 原文
第四条　血站是采集、提供临床用血的机构，是不以营利为目的的公益性组织，负责血液的采集、储存、分离、检验和供应等工作，保障采血、供血安全。
-/

/- 血站组织性质。血站是不以营利为目的的公益性组织。 -/
def stationOrganizationalStatus (publicBenefit forProfit : Bool) : Bool :=
  publicBenefit && !forProfit

theorem profitPurposeExcluded (publicBenefit : Bool) :
    stationOrganizationalStatus publicBenefit true = false := by
  simp [stationOrganizationalStatus]

example : stationOrganizationalStatus true false = true := by decide
example : stationOrganizationalStatus false false = false := by decide

/- 原文
第十五条　在本市献血的献血者，献血量累计满一千毫升的（一个治疗量的机采成分血按照八百毫升全血折算）,本人可以终身免费使用临床用血;献血量累计不满一千毫升的,本人可以累计免费使用献血量五倍的临床用血。
献血者的配偶、父母、配偶的父母、子女、子女的配偶、兄弟姐妹、祖父母、外祖父母（以下简称亲属），可以合并累计免费使用与献血者献血量相等的临床用血。
本条所称的献血量不含献血者以各种名义向社会捐出的献血量。
-/

/- 免费用血资格与额度。以依法计入的全血折算总量为输入，本人满一千毫升享终身免费资格，否则按五倍额度，亲属共享同量额度。 -/
def creditedDonation (wholeMl componentUnits publicDonationMl : Nat) : Nat :=
  wholeMl + 800 * componentUnits - publicDonationMl

inductive DonorBenefit where
  | lifetime
  | capped (millilitres : Nat)
  deriving DecidableEq

def donorBenefit (creditedMl : Nat) : DonorBenefit :=
  if 1000 ≤ creditedMl then .lifetime else .capped (5 * creditedMl)

def relativesWithinCombinedQuota (creditedMl usedMl requestedMl : Nat) : Prop :=
  usedMl + requestedMl ≤ creditedMl

theorem lifetimeAtThreshold (creditedMl : Nat) (h : 1000 ≤ creditedMl) :
    donorBenefit creditedMl = .lifetime := by
  simp [donorBenefit, h]

example : donorBenefit 1000 = .lifetime := by decide
example : donorBenefit 999 = .capped 4995 := by decide
example : relativesWithinCombinedQuota 800 500 300 := by
  unfold relativesWithinCombinedQuota
  decide
example : ¬ relativesWithinCombinedQuota 800 500 301 := by
  unfold relativesWithinCombinedQuota
  decide

/- 原文
第十九条　血站应当定期向社会公开采血量、用血量和免交临床用血费用数额等信息，供公众查询。
血站和医疗机构应当对献血者的个人资料、献血信息、血液检测结果及相应的血液使用信息等保密，防止未授权接触和对外泄露。
-/

/- 公开与保密义务。血站定期公开规定的汇总信息，血站及医疗机构保护献血者相关资料。 -/
inductive ReportingBody where
  | bloodStation | medicalInstitution

def reportingCompliant (body : ReportingBody) (aggregateDisclosure confidential : Bool) : Bool :=
  match body with
  | .bloodStation => aggregateDisclosure && confidential
  | .medicalInstitution => confidential

theorem medicalConfidentiality (disclosure : Bool) :
    reportingCompliant .medicalInstitution disclosure false = false := rfl

example : reportingCompliant .bloodStation true true = true := by decide
example : reportingCompliant .bloodStation true false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国献血法》若干规定»

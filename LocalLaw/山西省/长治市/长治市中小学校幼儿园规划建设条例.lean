import Std

/- 《长治市中小学校幼儿园规划建设条例》
长治市人民代表大会常务委员会 · 索引公布日 2024-02-01，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
-/

namespace LocalLaw.«山西省».«长治市».«长治市中小学校幼儿园规划建设条例»

/- 原文
第三十条　住宅建设项目配建幼儿园所需用地，符合《划拨用地目录》中非营利性教育设施用地有关规定，经有批准权的人民政府批准，以划拨方式供地；住宅建设项目配建营利性幼儿园所需用地，以出让方式供地。
在保障适龄儿童幼儿园学位供给基础上，可以适当增加用地面积建设幼儿园托班，用于招收2至3岁的幼儿。
-/

/- 住宅建设项目配建幼儿园的供地方式。营利性幼儿园以出让方式供地；符合划拨用地目录有关规定、经有批准权的人民政府批准的非营利性教育设施用地以划拨方式供地。 -/
inductive KindergartenLandSupply where
  | allocation
  | grant
  | undetermined
  deriving DecidableEq

def kindergartenLandSupply (forProfit catalogueEligible approved : Bool) : KindergartenLandSupply :=
  if forProfit then .grant
  else if catalogueEligible && approved then .allocation
  else .undetermined

theorem allocationNeedsApproval (catalogueEligible : Bool) :
    kindergartenLandSupply false catalogueEligible false ≠ .allocation := by
  cases catalogueEligible <;> decide

example : kindergartenLandSupply false true true = .allocation := by decide
example : kindergartenLandSupply false true false ≠ .allocation := by decide
example : kindergartenLandSupply true false false = .grant := by decide

/- 原文
第三十一条　配建的居民住宅小区幼儿园的性质、建设规模、建设标准、建设时序、移交方式、移交期限、违约责任等主要事项应当作为国有土地使用权划拨决定书公告和合同、国有土地使用权出让公告和合同的组成部分予以明确。
-/

/- 配建住宅小区幼儿园的供地文书所列主要事项。供地文书应明确幼儿园性质、建设规模、建设标准、建设时序、移交方式、移交期限和违约责任等主要事项。 -/
def listedKindergartenTerms (nature scale standards schedule handoverMethod handoverDeadline breachLiability : Bool) :
    Bool :=
  nature && scale && standards && schedule && (handoverMethod && handoverDeadline) && breachLiability

theorem handoverTermsExplicit {nature scale standards schedule handoverMethod handoverDeadline breachLiability : Bool}
    (h : listedKindergartenTerms nature scale standards schedule handoverMethod handoverDeadline breachLiability = true) :
    handoverMethod = true ∧ handoverDeadline = true := by
  simp [listedKindergartenTerms, Bool.and_eq_true] at h
  exact h.1.2

example : listedKindergartenTerms true true true true true true true = true := by decide
example : listedKindergartenTerms true true true true true false true = false := by decide

end LocalLaw.«山西省».«长治市».«长治市中小学校幼儿园规划建设条例»

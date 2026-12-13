import Std

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2021-12-21，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市农作物秸秆露天禁烧和综合利用管理条例»

/- 原文
第八条　禁止露天焚烧秸秆，但经检疫确需焚烧的病虫害秸秆除外。
市、县（市、区）人民政府农业农村主管部门应当及时对病虫害秸秆进行检疫，确需露天焚烧的，由乡镇人民政府、街道办事处组织就地焚烧，并报生态环境主管部门备案。
-/

/- 秸秆露天焚烧禁令的检疫例外和处置程序。病虫害秸秆经检疫确需露天焚烧时，须由乡镇人民政府或街道办事处组织就地焚烧，并报生态环境主管部门备案。 -/
def openBurningDisposalComplies
    (pestAffected quarantineConfirmedNeed locallyOrganizedByTownshipOrSubdistrict
      filedWithEcologyAuthority : Bool) : Bool :=
  pestAffected && quarantineConfirmedNeed &&
    locallyOrganizedByTownshipOrSubdistrict && filedWithEcologyAuthority

theorem unfiled_disposal_is_noncompliant (pestAffected quarantineConfirmedNeed locallyOrganized : Bool) :
    openBurningDisposalComplies pestAffected quarantineConfirmedNeed locallyOrganized false =
      false := by
  simp [openBurningDisposalComplies]

example : openBurningDisposalComplies true true true true = true := by decide
example : openBurningDisposalComplies true false true true = false := by decide
example : openBurningDisposalComplies true true false true = false := by decide
example : openBurningDisposalComplies true true true false = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市农作物秸秆露天禁烧和综合利用管理条例»

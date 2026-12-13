import Std

/- 《山西省社区居家养老服务条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
-/

namespace LocalLaw.«山西省».«本级».«山西省社区居家养老服务条例»

/- 原文
第二十四条　社区居家养老服务机构用水、用电、用气、用热，享受居民生活类价格标准。
-/

/- 居民生活类价格。社区居家养老服务机构的水、电、气、热适用居民生活类价格标准 -/
inductive Utility where
  | water | electricity | gas | heat | other
  deriving DecidableEq

def residentialUtilityRate (eligibleProvider : Bool) (utility : Utility) : Bool :=
  eligibleProvider && (utility != .other)

theorem eligibleProviderReceivesListedUtilityRates (utility : Utility)
    (listed : utility ≠ .other) : residentialUtilityRate true utility = true := by
  cases utility <;> first | decide | exact (listed rfl).elim

example : residentialUtilityRate true .gas = true := by decide
example : residentialUtilityRate false .water = false := by decide
example : residentialUtilityRate true .other = false := by decide

/- 原文
第三十六条　本条例下列用语的含义:
(一)社区居家养老服务机构，是指从事社区居家养老服务的法人或者非法人组织。
(二)社区居家养老服务设施，是指专门为居家老年人提供生活照料、康复护理、文体娱乐、托养等服务的场地、房屋等。
(三)失能老年人，是指按照国家规定评估确认的生活不
能自理或者不能完全自理的老年人，包含失智老年人。
(四)特殊困难老年人，是指经济困难家庭的孤寡、失能、
高龄等老年人以及计划生育特殊家庭老年人。
-/

/- 第一项的机构定义。提供社区居家养老服务的法人或非法人组织属于社区居家养老服务机构 -/
def communityHomeCareProvider (serves legalPerson unincorporated : Bool) : Bool :=
  serves && (legalPerson || unincorporated)

theorem providerRequiresServiceAndOrganization (serves legalPerson unincorporated : Bool)
    (h : communityHomeCareProvider serves legalPerson unincorporated = true) :
    serves = true ∧ (legalPerson = true ∨ unincorporated = true) := by
  have conditions := Bool.and_eq_true_iff.mp h
  exact ⟨conditions.1, Bool.or_eq_true_iff.mp conditions.2⟩

example : communityHomeCareProvider true false true = true := by decide
example : communityHomeCareProvider false true false = false := by decide
example : communityHomeCareProvider true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省社区居家养老服务条例»

import Std

/- 《钦州市青年水闸东西干渠管理利用条例》
钦州市人民代表大会常务委员会 · 索引公布日 2020-12-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市青年水闸东西干渠管理利用条例»

/- 原文
第十四条　除了符合青年水闸东西干渠管理利用专项规划或者公益性建设项目外，禁止在青年水闸东西干渠保护范围内新建、改建、扩建住宅、商业用房、办公用房、厂房、洗车场等不符合干渠功能设置的建筑物、构筑物和其他设施。
-/

/- 干渠保护范围内不符合干渠功能设置的设施建设。保护范围内新建、改建或扩建不符合干渠功能设置的建筑物、构筑物和其他设施，原则上禁止。符合干渠管理利用专项规划或者属于公益性建设项目的，适用本条例外。 -/
inductive Article14Works where
  | newConstruction | reconstruction | expansion | other

def article14ListedWorks : Article14Works → Bool
  | .newConstruction | .reconstruction | .expansion => true
  | .other => false

def article14Prohibited
    (inProtectedArea incompatibleFacility : Bool)
    (works : Article14Works)
    (conformsToSpecialPlan publicInterestProject : Bool) : Bool :=
  inProtectedArea && incompatibleFacility && article14ListedWorks works &&
    !(conformsToSpecialPlan || publicInterestProject)

theorem article14_prohibition_requires_neither_exception
    {works : Article14Works} (listed : article14ListedWorks works = true)
    (conformsToSpecialPlan publicInterestProject : Bool) :
    article14Prohibited true true works conformsToSpecialPlan publicInterestProject = true ↔
      conformsToSpecialPlan = false ∧ publicInterestProject = false := by
  cases conformsToSpecialPlan <;> cases publicInterestProject <;>
    simp [article14Prohibited, listed]

example : article14Prohibited true true .newConstruction false false = true := by decide
example : article14Prohibited true true .expansion true false = false := by decide
example : article14Prohibited true true .reconstruction false true = false := by decide
example : article14Prohibited false true .newConstruction false false = false := by decide
example : article14Prohibited true false .newConstruction false false = false := by decide
example : article14Prohibited true true .other false false = false := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市青年水闸东西干渠管理利用条例»

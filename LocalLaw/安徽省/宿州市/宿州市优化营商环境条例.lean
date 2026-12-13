import Std

/- 《宿州市优化营商环境条例》
宿州市人民代表大会常务委员会 · 索引公布日 2022-11-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市优化营商环境条例»

/- 原文
第八条　各级人民政府、有关部门、开发区管理机构应当建立健全优惠政策兑现"免申即享""即申即享"工作机制，通过信息共享、大数据分析等方式，对符合条件的市场主体实行优惠政策"免申即享"；对确需市场主体提出申请的优惠政策，应当简化申报手续，做到所需材料一次性告知，实现一次申报、"即申即享"。
-/

/- 确需申请的优惠政策办理。确需市场主体申请时，应简化手续、一次性告知材料，并实现一次申报、即申即享。 -/
def ApplicationProcessSatisfied
    (requiresApplication simplified oneNotice oneFiling immediate : Bool) : Prop :=
  requiresApplication = true →
    simplified = true ∧ oneNotice = true ∧ oneFiling = true ∧ immediate = true

theorem missing_material_notice_fails (simplified oneFiling immediate : Bool) :
    ¬ ApplicationProcessSatisfied true simplified false oneFiling immediate := by
  intro h
  cases (h rfl).2.1

example : ApplicationProcessSatisfied true true true true true := by
  intro _
  exact ⟨rfl, rfl, rfl, rfl⟩

example : ¬ ApplicationProcessSatisfied true true false true true :=
  missing_material_notice_fails true true true

/- 原文
第十七条　除法律、法规、规章禁止或者对公共安全和人民群众生命健康有危害的外，对新技术、新产业、新业态、新模式等应当实行包容审慎的监管机制，不得简单禁止或者不予监管。
-/

/- 新技术等的包容审慎监管。对于新技术、新产业、新业态、新模式，规范禁止、存在公共安全危害或存在生命健康危害时，排除本条的包容审慎监管要求。 -/
def InclusiveOversightRequired
    (covered prohibited publicSafetyHarm lifeHealthHarm : Bool) : Prop :=
  covered = true ∧ prohibited = false ∧ publicSafetyHarm = false ∧ lifeHealthHarm = false

theorem inclusive_oversight_without_exceptions
    (covered prohibited publicSafetyHarm lifeHealthHarm : Bool)
    (hc : covered = true) (hp : prohibited = false)
    (hs : publicSafetyHarm = false) (hh : lifeHealthHarm = false) :
    InclusiveOversightRequired covered prohibited publicSafetyHarm lifeHealthHarm :=
  ⟨hc, hp, hs, hh⟩

example : InclusiveOversightRequired true false false false := by
  unfold InclusiveOversightRequired
  decide

example : ¬ InclusiveOversightRequired true false false true := by
  unfold InclusiveOversightRequired
  decide

end LocalLaw.«安徽省».«宿州市».«宿州市优化营商环境条例»

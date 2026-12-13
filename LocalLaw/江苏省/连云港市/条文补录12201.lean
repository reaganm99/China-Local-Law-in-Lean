import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第一条（节选）　为了促进东海水晶产业优化升级，打响“世界水晶之都”品牌，推动东海水晶产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8bf48785989b_1 : Rule :=
  ⟨["促进东海水晶产业优化升级", "打响“世界水晶之都”品牌", "推动东海水晶产业高质量发展"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_8bf48785989b_1 (e : Review) :
    linked check_8bf48785989b_1 e = true ↔ e.sameVersion = true ∧ check_8bf48785989b_1.goals ≠ [] ∧
      (∀ g ∈ check_8bf48785989b_1.goals, e.supported g = true) ∧
      (∀ s, check_8bf48785989b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8bf48785989b_1.background = some s → e.identified s = true) :=
  linked_iff check_8bf48785989b_1 e
set_option maxRecDepth 4096 in
example : tests check_8bf48785989b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第一条（节选）　为了打造一流营商环境，激发市场活力和社会创造力，维护市场主体合法权益，推进治理体系和治理能力现代化，根据国务院《优化营商环境条例》和《江苏省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ee3cb8939a94_1 : Rule :=
  ⟨["打造一流营商环境", "激发市场活力和社会创造力", "维护市场主体合法权益", "推进治理体系和治理能力现代化"], some "根据国务院《优化营商环境条例》和《江苏省优化营商环境条例》等法律、法规", some "结合本市实际"⟩
theorem rule_ee3cb8939a94_1 (e : Review) :
    linked check_ee3cb8939a94_1 e = true ↔ e.sameVersion = true ∧ check_ee3cb8939a94_1.goals ≠ [] ∧
      (∀ g ∈ check_ee3cb8939a94_1.goals, e.supported g = true) ∧
      (∀ s, check_ee3cb8939a94_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ee3cb8939a94_1.background = some s → e.identified s = true) :=
  linked_iff check_ee3cb8939a94_1 e
set_option maxRecDepth 4096 in
example : tests check_ee3cb8939a94_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

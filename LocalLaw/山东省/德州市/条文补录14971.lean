import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体的合法权益，激发市场活力，推动高质量发展，根据国务院《优化营商环境条例》《山东省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8c5dca763ec2_1 : Rule :=
  ⟨["持续优化营商环境，维护市场主体的合法权益，激发市场活力，推动高质量发展"], some "根据国务院《优化营商环境条例》《山东省优化营商环境条例》等法律、法规", some "结合本市实际"⟩
theorem rule_8c5dca763ec2_1 (e : Review) :
    linked check_8c5dca763ec2_1 e = true ↔ e.sameVersion = true ∧ check_8c5dca763ec2_1.goals ≠ [] ∧
      (∀ g ∈ check_8c5dca763ec2_1.goals, e.supported g = true) ∧
      (∀ s, check_8c5dca763ec2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8c5dca763ec2_1.background = some s → e.identified s = true) :=
  linked_iff check_8c5dca763ec2_1 e
set_option maxRecDepth 4096 in
example : tests check_8c5dca763ec2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和引导文明行为，提高公民文明素质，促进社会文明进步，根据有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ca88c5c4a100_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观，规范和引导文明行为，提高公民文明素质，促进社会文明进步"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_ca88c5c4a100_1 (e : Review) :
    linked check_ca88c5c4a100_1 e = true ↔ e.sameVersion = true ∧ check_ca88c5c4a100_1.goals ≠ [] ∧
      (∀ g ∈ check_ca88c5c4a100_1.goals, e.supported g = true) ∧
      (∀ s, check_ca88c5c4a100_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ca88c5c4a100_1.background = some s → e.identified s = true) :=
  linked_iff check_ca88c5c4a100_1 e
set_option maxRecDepth 4096 in
example : tests check_ca88c5c4a100_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

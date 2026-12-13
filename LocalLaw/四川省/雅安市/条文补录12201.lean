import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第一条（节选）　为了推动和保障水环境保护工作在村（社区）有效开展，强化源头治理，促进综合治水，维护公众健康，推进乡村振兴和生态文明建设，根据《中华人民共和国水污染防治法》《四川省环境保护条例》等相关法律、法规的规定，结合雅安实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8ed7f38ad01a_1 : Rule :=
  ⟨["推动和保障水环境保护工作在村（社区）有效开展", "强化源头治理", "促进综合治水", "维护公众健康", "推进乡村振兴和生态文明建设"], some "根据《中华人民共和国水污染防治法》《四川省环境保护条例》等相关法律、法规的规定", some "结合雅安实际"⟩
theorem rule_8ed7f38ad01a_1 (e : Review) :
    linked check_8ed7f38ad01a_1 e = true ↔ e.sameVersion = true ∧ check_8ed7f38ad01a_1.goals ≠ [] ∧
      (∀ g ∈ check_8ed7f38ad01a_1.goals, e.supported g = true) ∧
      (∀ s, check_8ed7f38ad01a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8ed7f38ad01a_1.background = some s → e.identified s = true) :=
  linked_iff check_8ed7f38ad01a_1 e
set_option maxRecDepth 4096 in
example : tests check_8ed7f38ad01a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

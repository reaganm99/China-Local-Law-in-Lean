import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第一条（节选）　为了加强野生鸟类保护，维护生物多样性和生态平衡，推进生态文明建设，根据《中华人民共和国野生动物保护法》《云南省陆生野生动物保护条例》等有关法律、法规，结合德宏傣族景颇族自治州（以下简称自治州）实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5ae52315fb27_1 : Rule :=
  ⟨["加强野生鸟类保护，维护生物多样性和生态平衡，推进生态文明建设"], some "根据《中华人民共和国野生动物保护法》《云南省陆生野生动物保护条例》等有关法律、法规", some "结合德宏傣族景颇族自治州（以下简称自治州）实际"⟩
theorem rule_5ae52315fb27_1 (e : Review) :
    linked check_5ae52315fb27_1 e = true ↔ e.sameVersion = true ∧ check_5ae52315fb27_1.goals ≠ [] ∧
      (∀ g ∈ check_5ae52315fb27_1.goals, e.supported g = true) ∧
      (∀ s, check_5ae52315fb27_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5ae52315fb27_1.background = some s → e.identified s = true) :=
  linked_iff check_5ae52315fb27_1 e
set_option maxRecDepth 4096 in
example : tests check_5ae52315fb27_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

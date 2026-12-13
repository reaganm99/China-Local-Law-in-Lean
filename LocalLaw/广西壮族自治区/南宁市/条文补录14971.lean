import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第一条（节选）　为了规范和加强特种行业治安管理，维护社会治安秩序，促进特种行业的健康发展，保障公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》、《广西壮族自治区特种行业治安管理条例》等有关法律、法规，结合本市实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_18dd069506f0_1 : Rule :=
  ⟨["规范和加强特种行业治安管理，维护社会治安秩序，促进特种行业的健康发展，保障公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》、《广西壮族自治区特种行业治安管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_18dd069506f0_1 (e : Review) :
    linked check_18dd069506f0_1 e = true ↔ e.sameVersion = true ∧ check_18dd069506f0_1.goals ≠ [] ∧
      (∀ g ∈ check_18dd069506f0_1.goals, e.supported g = true) ∧
      (∀ s, check_18dd069506f0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_18dd069506f0_1.background = some s → e.identified s = true) :=
  linked_iff check_18dd069506f0_1 e
set_option maxRecDepth 4096 in
example : tests check_18dd069506f0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第一条（节选）　为了加强细河流域生态保护，推进水资源节约集约利用，建设水生态文明，推动高质量发展，实现人与自然和谐共生，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国水土保持法》《中华人民共和国防洪法》等法律法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_99b2301e1739_1 : Rule :=
  ⟨["加强细河流域生态保护，推进水资源节约集约利用，建设水生态文明，推动高质量发展，实现人与自然和谐共生"], some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国水土保持法》《中华人民共和国防洪法》等法律法规", some "结合本市实际"⟩
theorem rule_99b2301e1739_1 (e : Review) :
    linked check_99b2301e1739_1 e = true ↔ e.sameVersion = true ∧ check_99b2301e1739_1.goals ≠ [] ∧
      (∀ g ∈ check_99b2301e1739_1.goals, e.supported g = true) ∧
      (∀ s, check_99b2301e1739_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_99b2301e1739_1.background = some s → e.identified s = true) :=
  linked_iff check_99b2301e1739_1 e
set_option maxRecDepth 4096 in
example : tests check_99b2301e1739_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第一条（节选）　为了预防土地沙化，治理沙化土地，加强生态文明建设，促进经济和社会可持续发展，根据《中华人民共和国防沙治沙法》《辽宁省防沙治沙条例》等法律法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b8d03d69c54a_1 : Rule :=
  ⟨["预防土地沙化，治理沙化土地，加强生态文明建设，促进经济和社会可持续发展"], some "根据《中华人民共和国防沙治沙法》《辽宁省防沙治沙条例》等法律法规", some "结合本市实际"⟩
theorem rule_b8d03d69c54a_1 (e : Review) :
    linked check_b8d03d69c54a_1 e = true ↔ e.sameVersion = true ∧ check_b8d03d69c54a_1.goals ≠ [] ∧
      (∀ g ∈ check_b8d03d69c54a_1.goals, e.supported g = true) ∧
      (∀ s, check_b8d03d69c54a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b8d03d69c54a_1.background = some s → e.identified s = true) :=
  linked_iff check_b8d03d69c54a_1 e
set_option maxRecDepth 4096 in
example : tests check_b8d03d69c54a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

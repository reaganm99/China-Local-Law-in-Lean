import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第一条（节选）　为了加强公共消防设施管理，提高城乡抗御火灾和其他灾害事故的能力，保护人身、财产安全，维护公共安全，保障经济社会高质量发展，根据《中华人民共和国消防法》、《广西壮族自治区实施〈中华人民共和国消防法〉办法》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_db3a414dc42e_1 : Rule :=
  ⟨["加强公共消防设施管理，提高城乡抗御火灾和其他灾害事故的能力，保护人身、财产安全，维护公共安全，保障经济社会高质量发展"], some "根据《中华人民共和国消防法》、《广西壮族自治区实施〈中华人民共和国消防法〉办法》等法律、法规", some "结合本市实际"⟩
theorem rule_db3a414dc42e_1 (e : Review) :
    linked check_db3a414dc42e_1 e = true ↔ e.sameVersion = true ∧ check_db3a414dc42e_1.goals ≠ [] ∧
      (∀ g ∈ check_db3a414dc42e_1.goals, e.supported g = true) ∧
      (∀ s, check_db3a414dc42e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db3a414dc42e_1.background = some s → e.identified s = true) :=
  linked_iff check_db3a414dc42e_1 e
set_option maxRecDepth 4096 in
example : tests check_db3a414dc42e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

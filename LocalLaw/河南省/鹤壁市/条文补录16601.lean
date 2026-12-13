import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第一条（节选）　为了加强卫河流域生态环境保护，防御、减轻洪涝灾害，保护传承大运河文化，推动高质量发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国文物保护法》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_856b8d6d6417_1 : Rule :=
  ⟨["加强卫河流域生态环境保护，防御、减轻洪涝灾害，保护传承大运河文化，推动高质量发展，实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国文物保护法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_856b8d6d6417_1 (e : Review) :
    linked check_856b8d6d6417_1 e = true ↔ e.sameVersion = true ∧ check_856b8d6d6417_1.goals ≠ [] ∧
      (∀ g ∈ check_856b8d6d6417_1.goals, e.supported g = true) ∧
      (∀ s, check_856b8d6d6417_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_856b8d6d6417_1.background = some s → e.identified s = true) :=
  linked_iff check_856b8d6d6417_1 e
set_option maxRecDepth 4096 in
example : tests check_856b8d6d6417_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

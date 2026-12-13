import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第一条（节选）　为了加强本市文物保护管理，有利于开展科学研究，进行爱国主义和革命传统教育，促进社会主义物质文明和精神文明建设，根据《中华人民共和国文物保护法》和《河南省〈文物保护法〉实施办法》的规定精神，结合本市具体情况，特制定本细则。
制定目的与依据及本地背景核对
-/
def check_12c9344db151_1 : Rule :=
  ⟨["加强本市文物保护管理", "有利于开展科学研究", "进行爱国主义和革命传统教育", "促进社会主义物质文明和精神文明建设"], some "根据《中华人民共和国文物保护法》和《河南省〈文物保护法〉实施办法》的规定精神", some "结合本市具体情况"⟩
theorem rule_12c9344db151_1 (e : Review) :
    linked check_12c9344db151_1 e = true ↔ e.sameVersion = true ∧ check_12c9344db151_1.goals ≠ [] ∧
      (∀ g ∈ check_12c9344db151_1.goals, e.supported g = true) ∧
      (∀ s, check_12c9344db151_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_12c9344db151_1.background = some s → e.identified s = true) :=
  linked_iff check_12c9344db151_1 e
set_option maxRecDepth 4096 in
example : tests check_12c9344db151_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

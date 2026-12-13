import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第一条（节选）　为了加强中小学校、幼儿园的规划和建设，保障其与经济社会发展、人口变化相适应，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0515e26b9ec8_1 : Rule :=
  ⟨["加强中小学校、幼儿园的规划和建设", "保障其与经济社会发展、人口变化相适应"], some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_0515e26b9ec8_1 (e : Review) :
    linked check_0515e26b9ec8_1 e = true ↔ e.sameVersion = true ∧ check_0515e26b9ec8_1.goals ≠ [] ∧
      (∀ g ∈ check_0515e26b9ec8_1.goals, e.supported g = true) ∧
      (∀ s, check_0515e26b9ec8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0515e26b9ec8_1.background = some s → e.identified s = true) :=
  linked_iff check_0515e26b9ec8_1 e
set_option maxRecDepth 4096 in
example : tests check_0515e26b9ec8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

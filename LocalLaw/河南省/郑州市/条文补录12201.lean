import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第一条（节选）　为了加强郑州商代都城遗址的保护，彰显国家历史文化名城特色，赓续历史文脉，传承弘扬中华优秀传统文化，根据《中华人民共和国文物保护法》等有关法律、法规，结合遗址保护实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_842378fc4b13_1 : Rule :=
  ⟨["加强郑州商代都城遗址的保护", "彰显国家历史文化名城特色", "赓续历史文脉", "传承弘扬中华优秀传统文化"], some "根据《中华人民共和国文物保护法》等有关法律、法规", some "结合遗址保护实际"⟩
theorem rule_842378fc4b13_1 (e : Review) :
    linked check_842378fc4b13_1 e = true ↔ e.sameVersion = true ∧ check_842378fc4b13_1.goals ≠ [] ∧
      (∀ g ∈ check_842378fc4b13_1.goals, e.supported g = true) ∧
      (∀ s, check_842378fc4b13_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_842378fc4b13_1.background = some s → e.identified s = true) :=
  linked_iff check_842378fc4b13_1 e
set_option maxRecDepth 4096 in
example : tests check_842378fc4b13_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第一条（节选）　为了加强对嵩山历史建筑群的保护和管理，根据《中华人民共和国文物保护法》等有关法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_77057484193a_1 : Rule :=
  ⟨["加强对嵩山历史建筑群的保护和管理"], some "根据《中华人民共和国文物保护法》等有关法律、法规", some "结合实际"⟩
theorem rule_77057484193a_1 (e : Review) :
    linked check_77057484193a_1 e = true ↔ e.sameVersion = true ∧ check_77057484193a_1.goals ≠ [] ∧
      (∀ g ∈ check_77057484193a_1.goals, e.supported g = true) ∧
      (∀ s, check_77057484193a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77057484193a_1.background = some s → e.identified s = true) :=
  linked_iff check_77057484193a_1 e
set_option maxRecDepth 4096 in
example : tests check_77057484193a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

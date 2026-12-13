import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第一条（节选）　为了加强公园建设，规范公园管理，改善人居环境，增进公众身心健康，根据国务院《城市绿化条例》及其他有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_448c2ac7e967_1 : Rule :=
  ⟨["加强公园建设", "规范公园管理", "改善人居环境", "增进公众身心健康"], some "根据国务院《城市绿化条例》及其他有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_448c2ac7e967_1 (e : Review) :
    linked check_448c2ac7e967_1 e = true ↔ e.sameVersion = true ∧ check_448c2ac7e967_1.goals ≠ [] ∧
      (∀ g ∈ check_448c2ac7e967_1.goals, e.supported g = true) ∧
      (∀ s, check_448c2ac7e967_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_448c2ac7e967_1.background = some s → e.identified s = true) :=
  linked_iff check_448c2ac7e967_1 e
set_option maxRecDepth 4096 in
example : tests check_448c2ac7e967_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第一条（节选）　为了保障《中华人民共和国集会游行示威法》和《江西省实施〈中华人民共和国集会游行示威法〉办法》在本市施行，结合本市实际情况，制定本规定。
制定目的与本地前提核对
-/
def check_372f3d8903c5_1 : Rule :=
  ⟨["保障《中华人民共和国集会游行示威法》和《江西省实施〈中华人民共和国集会游行示威法〉办法》在本市施行"], none, some "结合本市实际情况"⟩
theorem rule_372f3d8903c5_1 (e : Review) :
    linked check_372f3d8903c5_1 e = true ↔ e.sameVersion = true ∧ check_372f3d8903c5_1.goals ≠ [] ∧
      (∀ g ∈ check_372f3d8903c5_1.goals, e.supported g = true) ∧
      (∀ s, check_372f3d8903c5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_372f3d8903c5_1.background = some s → e.identified s = true) :=
  linked_iff check_372f3d8903c5_1 e
set_option maxRecDepth 4096 in
example : tests check_372f3d8903c5_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement

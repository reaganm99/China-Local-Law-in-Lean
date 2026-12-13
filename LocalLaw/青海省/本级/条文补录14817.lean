import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第一条（节选）　为了实施《中华人民共和国义务教育法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_824ff4829c3a_1 : Rule :=
  ⟨["实施《中华人民共和国义务教育法》"], none, some "结合本省实际"⟩
theorem rule_824ff4829c3a_1 (e : Review) :
    linked check_824ff4829c3a_1 e = true ↔ e.sameVersion = true ∧ check_824ff4829c3a_1.goals ≠ [] ∧
      (∀ g ∈ check_824ff4829c3a_1.goals, e.supported g = true) ∧
      (∀ s, check_824ff4829c3a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_824ff4829c3a_1.background = some s → e.identified s = true) :=
  linked_iff check_824ff4829c3a_1 e
set_option maxRecDepth 4096 in
example : tests check_824ff4829c3a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第一条（节选）　为了实施《中华人民共和国草原法》(以下简称草原法)，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_d4ff5d87c899_1 : Rule :=
  ⟨["实施《中华人民共和国草原法》(以下简称草原法)"], none, some "结合本省实际"⟩
theorem rule_d4ff5d87c899_1 (e : Review) :
    linked check_d4ff5d87c899_1 e = true ↔ e.sameVersion = true ∧ check_d4ff5d87c899_1.goals ≠ [] ∧
      (∀ g ∈ check_d4ff5d87c899_1.goals, e.supported g = true) ∧
      (∀ s, check_d4ff5d87c899_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4ff5d87c899_1.background = some s → e.identified s = true) :=
  linked_iff check_d4ff5d87c899_1 e
set_option maxRecDepth 4096 in
example : tests check_d4ff5d87c899_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第一条（节选）　为了尊重和保障有清真饮食习惯的少数民族的生活习惯，规范对清真食品生产经营的管理，根据宪法和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f4a70640f0d7_1 : Rule :=
  ⟨["尊重和保障有清真饮食习惯的少数民族的生活习惯", "规范对清真食品生产经营的管理"], some "根据宪法和有关法律、法规", some "结合本省实际"⟩
theorem rule_f4a70640f0d7_1 (e : Review) :
    linked check_f4a70640f0d7_1 e = true ↔ e.sameVersion = true ∧ check_f4a70640f0d7_1.goals ≠ [] ∧
      (∀ g ∈ check_f4a70640f0d7_1.goals, e.supported g = true) ∧
      (∀ s, check_f4a70640f0d7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f4a70640f0d7_1.background = some s → e.identified s = true) :=
  linked_iff check_f4a70640f0d7_1 e
set_option maxRecDepth 4096 in
example : tests check_f4a70640f0d7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第一条（节选）　为了加强道路运输管理，维护道路运输市场秩序，保障道路运输安全，保护道路运输各方当事人的合法权益，促进道路运输业的健康发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2b44766a6920_1 : Rule :=
  ⟨["加强道路运输管理", "维护道路运输市场秩序", "保障道路运输安全", "保护道路运输各方当事人的合法权益", "促进道路运输业的健康发展"], some "根据有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_2b44766a6920_1 (e : Review) :
    linked check_2b44766a6920_1 e = true ↔ e.sameVersion = true ∧ check_2b44766a6920_1.goals ≠ [] ∧
      (∀ g ∈ check_2b44766a6920_1.goals, e.supported g = true) ∧
      (∀ s, check_2b44766a6920_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b44766a6920_1.background = some s → e.identified s = true) :=
  linked_iff check_2b44766a6920_1 e
set_option maxRecDepth 4096 in
example : tests check_2b44766a6920_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

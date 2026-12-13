import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第十四条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，与其他设区的市协同制定地方性法规，在本行政区域或者有关区域内实施。
可选行为逐份记录核对
-/
def check_5da7cfe53458_14 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .permission, "根据区域协调发展的需要，与其他设区的市协同制定地方性法规，在本行政区域或者有关区域内实施"⟩
theorem rule_5da7cfe53458_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_5da7cfe53458_14 s allSeen xs = positive check_5da7cfe53458_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5da7cfe53458_14 x) ∧
    (review check_5da7cfe53458_14 s allSeen xs = negative check_5da7cfe53458_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5da7cfe53458_14 xs = .no) :=
  ⟨positive_iff check_5da7cfe53458_14 s allSeen xs, negative_iff check_5da7cfe53458_14 s allSeen xs⟩
example : tests check_5da7cfe53458_14 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第七十三条（节选）　市人民代表大会常务委员会法制工作委员会，可以对市人民代表大会及其常务委员会制定的法规有关具体问题的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_5da7cfe53458_73 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", .permission, "对市人民代表大会及其常务委员会制定的法规有关具体问题的询问予以答复，并报常务委员会备案"⟩
theorem rule_5da7cfe53458_73 (s allSeen : Fact) (xs : List Entry) :
    (review check_5da7cfe53458_73 s allSeen xs = positive check_5da7cfe53458_73.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5da7cfe53458_73 x) ∧
    (review check_5da7cfe53458_73 s allSeen xs = negative check_5da7cfe53458_73.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5da7cfe53458_73 xs = .no) :=
  ⟨positive_iff check_5da7cfe53458_73 s allSeen xs, negative_iff check_5da7cfe53458_73 s allSeen xs⟩
example : tests check_5da7cfe53458_73 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement

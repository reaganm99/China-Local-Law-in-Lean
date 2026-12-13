import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第五十三条（节选）　法制工作委员会可以对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_fa2edce6597d_53 : Rule :=
  ⟨"法制工作委员会", .permission, "对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_fa2edce6597d_53 (s allSeen : Fact) (xs : List Entry) :
    (review check_fa2edce6597d_53 s allSeen xs = positive check_fa2edce6597d_53.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fa2edce6597d_53 x) ∧
    (review check_fa2edce6597d_53 s allSeen xs = negative check_fa2edce6597d_53.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fa2edce6597d_53 xs = .no) :=
  ⟨positive_iff check_fa2edce6597d_53 s allSeen xs, negative_iff check_fa2edce6597d_53 s allSeen xs⟩
example : tests check_fa2edce6597d_53 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement

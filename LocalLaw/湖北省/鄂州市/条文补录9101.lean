import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第六十五条（节选）　常务委员会工作机构可以对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_0e62c40738f6_65 : Rule :=
  ⟨"常务委员会工作机构", .permission, "对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_0e62c40738f6_65 (s allSeen : Fact) (xs : List Entry) :
    (review check_0e62c40738f6_65 s allSeen xs = positive check_0e62c40738f6_65.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0e62c40738f6_65 x) ∧
    (review check_0e62c40738f6_65 s allSeen xs = negative check_0e62c40738f6_65.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0e62c40738f6_65 xs = .no) :=
  ⟨positive_iff check_0e62c40738f6_65 s allSeen xs, negative_iff check_0e62c40738f6_65 s allSeen xs⟩
example : tests check_0e62c40738f6_65 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement

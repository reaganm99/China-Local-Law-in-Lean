import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第六十三条（节选）　常务委员会工作机构可以对市人民代表大会及其常务委员会制定的法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_8d26e9c8970b_63 : Rule :=
  ⟨"常务委员会工作机构", .permission, "对市人民代表大会及其常务委员会制定的法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_8d26e9c8970b_63 (s allSeen : Fact) (xs : List Entry) :
    (review check_8d26e9c8970b_63 s allSeen xs = positive check_8d26e9c8970b_63.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8d26e9c8970b_63 x) ∧
    (review check_8d26e9c8970b_63 s allSeen xs = negative check_8d26e9c8970b_63.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8d26e9c8970b_63 xs = .no) :=
  ⟨positive_iff check_8d26e9c8970b_63 s allSeen xs, negative_iff check_8d26e9c8970b_63 s allSeen xs⟩
example : tests check_8d26e9c8970b_63 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第六条（节选）　公民应当自觉践行社会公德、职业道德、家庭美德，不断提升个人品德和文明素养。
义务履行逐份记录核对
-/
def check_32969c8180e7_6 : Rule :=
  ⟨"公民", .duty, "自觉践行社会公德、职业道德、家庭美德，不断提升个人品德和文明素养"⟩
theorem rule_32969c8180e7_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_32969c8180e7_6 s allSeen xs = positive check_32969c8180e7_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32969c8180e7_6 x) ∧
    (review check_32969c8180e7_6 s allSeen xs = negative check_32969c8180e7_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32969c8180e7_6 xs = .no) :=
  ⟨positive_iff check_32969c8180e7_6 s allSeen xs, negative_iff check_32969c8180e7_6 s allSeen xs⟩
example : tests check_32969c8180e7_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

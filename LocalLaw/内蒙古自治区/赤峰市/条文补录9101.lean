import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第五十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、旗县区人民代表大会常务委员会可以根据地方性法规实施情况，向市人民代表大会常务委员会提出关于地方性法规的修改意见或者建议。
可选行为逐份记录核对
-/
def check_68191288a642_55 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、旗县区人民代表大会常务委员会", .permission, "根据地方性法规实施情况，向市人民代表大会常务委员会提出关于地方性法规的修改意见或者建议"⟩
theorem rule_68191288a642_55 (s allSeen : Fact) (xs : List Entry) :
    (review check_68191288a642_55 s allSeen xs = positive check_68191288a642_55.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68191288a642_55 x) ∧
    (review check_68191288a642_55 s allSeen xs = negative check_68191288a642_55.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68191288a642_55 xs = .no) :=
  ⟨positive_iff check_68191288a642_55 s allSeen xs, negative_iff check_68191288a642_55 s allSeen xs⟩
example : tests check_68191288a642_55 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第五十九条（节选）　常务委员会法制工作机构可以对市人民代表大会及其常务委员会制定的地方性法规的有关询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_68191288a642_59 : Rule :=
  ⟨"常务委员会法制工作机构", .permission, "对市人民代表大会及其常务委员会制定的地方性法规的有关询问予以答复，并报常务委员会备案"⟩
theorem rule_68191288a642_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_68191288a642_59 s allSeen xs = positive check_68191288a642_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68191288a642_59 x) ∧
    (review check_68191288a642_59 s allSeen xs = negative check_68191288a642_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68191288a642_59 xs = .no) :=
  ⟨positive_iff check_68191288a642_59 s allSeen xs, negative_iff check_68191288a642_59 s allSeen xs⟩
example : tests check_68191288a642_59 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement

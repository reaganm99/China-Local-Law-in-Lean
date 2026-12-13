import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第六十一条（节选）　法制工作委员会可以对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_94b268257578_61 : Rule :=
  ⟨"法制工作委员会", .permission, "对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_94b268257578_61 (s allSeen : Fact) (xs : List Entry) :
    (review check_94b268257578_61 s allSeen xs = positive check_94b268257578_61.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_94b268257578_61 x) ∧
    (review check_94b268257578_61 s allSeen xs = negative check_94b268257578_61.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_94b268257578_61 xs = .no) :=
  ⟨positive_iff check_94b268257578_61 s allSeen xs, negative_iff check_94b268257578_61 s allSeen xs⟩
example : tests check_94b268257578_61 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第二十四条（节选）　任何单位和个人有权对损坏海绵城市设施的行为进行劝阻、制止，并向城市管理部门或者其他有关部门举报。
权利行使逐份记录核对
-/
def check_f565945dc484_24 : Rule :=
  ⟨"任何单位和个人", .right, "对损坏海绵城市设施的行为进行劝阻、制止，并向城市管理部门或者其他有关部门举报"⟩
theorem rule_f565945dc484_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_f565945dc484_24 s allSeen xs = positive check_f565945dc484_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f565945dc484_24 x) ∧
    (review check_f565945dc484_24 s allSeen xs = negative check_f565945dc484_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f565945dc484_24 xs = .no) :=
  ⟨positive_iff check_f565945dc484_24 s allSeen xs, negative_iff check_f565945dc484_24 s allSeen xs⟩
example : tests check_f565945dc484_24 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement

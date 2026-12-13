import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第七十九条（节选）　法制工作委员会可以对地方性法规实施过程中的有关具体问题询问进行研究，予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_ceb1fe453721_79 : Rule :=
  ⟨"法制工作委员会", .permission, "对地方性法规实施过程中的有关具体问题询问进行研究，予以答复，并报常务委员会备案"⟩
theorem rule_ceb1fe453721_79 (s allSeen : Fact) (xs : List Entry) :
    (review check_ceb1fe453721_79 s allSeen xs = positive check_ceb1fe453721_79.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ceb1fe453721_79 x) ∧
    (review check_ceb1fe453721_79 s allSeen xs = negative check_ceb1fe453721_79.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ceb1fe453721_79 xs = .no) :=
  ⟨positive_iff check_ceb1fe453721_79 s allSeen xs, negative_iff check_ceb1fe453721_79 s allSeen xs⟩
example : tests check_ceb1fe453721_79 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第十八条（节选）　市、县人民政府和供热单位应当增加城市老旧供热管网改造和建筑节能改造的资金投入，确保供热设施正常运行，提高城市供热质量和效率。
义务履行逐份记录核对
-/
def check_428261599381_18 : Rule :=
  ⟨"市、县人民政府和供热单位", .duty, "增加城市老旧供热管网改造和建筑节能改造的资金投入，确保供热设施正常运行，提高城市供热质量和效率"⟩
theorem rule_428261599381_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_428261599381_18 s allSeen xs = positive check_428261599381_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_428261599381_18 x) ∧
    (review check_428261599381_18 s allSeen xs = negative check_428261599381_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_428261599381_18 xs = .no) :=
  ⟨positive_iff check_428261599381_18 s allSeen xs, negative_iff check_428261599381_18 s allSeen xs⟩
example : tests check_428261599381_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第五十二条（节选）　市人民政府及其相关部门可以依据本条例制定实施意见并负责解释。
可选行为逐份记录核对
-/
def check_428261599381_52 : Rule :=
  ⟨"市人民政府及其相关部门", .permission, "依据本条例制定实施意见并负责解释"⟩
theorem rule_428261599381_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_428261599381_52 s allSeen xs = positive check_428261599381_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_428261599381_52 x) ∧
    (review check_428261599381_52 s allSeen xs = negative check_428261599381_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_428261599381_52 xs = .no) :=
  ⟨positive_iff check_428261599381_52 s allSeen xs, negative_iff check_428261599381_52 s allSeen xs⟩
example : tests check_428261599381_52 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement

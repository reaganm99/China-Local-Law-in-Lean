import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第十七条（节选）　旗县级人民政府、苏木乡镇人民政府、街道办事处应当指导、推动本行政区域内嘎查村民委员会、居民委员会修订村规民约、居民公约，充实移风易俗内容和约束性措施。
义务履行逐份记录核对
-/
def check_bb92fda25d60_17 : Rule :=
  ⟨"旗县级人民政府、苏木乡镇人民政府、街道办事处", .duty, "指导、推动本行政区域内嘎查村民委员会、居民委员会修订村规民约、居民公约，充实移风易俗内容和约束性措施"⟩
theorem rule_bb92fda25d60_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb92fda25d60_17 s allSeen xs = positive check_bb92fda25d60_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb92fda25d60_17 x) ∧
    (review check_bb92fda25d60_17 s allSeen xs = negative check_bb92fda25d60_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb92fda25d60_17 xs = .no) :=
  ⟨positive_iff check_bb92fda25d60_17 s allSeen xs, negative_iff check_bb92fda25d60_17 s allSeen xs⟩
example : tests check_bb92fda25d60_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第四十四条（节选）　省人民政府应当加快推进华夏历史文明传承创新区建设，以中华民族的发祥地为基础，打造黄河文化游；
义务履行逐份记录核对
-/
def check_3a12a0ee0679_44 : Rule :=
  ⟨"省人民政府", .duty, "加快推进华夏历史文明传承创新区建设，以中华民族的发祥地为基础，打造黄河文化游"⟩
theorem rule_3a12a0ee0679_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a12a0ee0679_44 s allSeen xs = positive check_3a12a0ee0679_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a12a0ee0679_44 x) ∧
    (review check_3a12a0ee0679_44 s allSeen xs = negative check_3a12a0ee0679_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a12a0ee0679_44 xs = .no) :=
  ⟨positive_iff check_3a12a0ee0679_44 s allSeen xs, negative_iff check_3a12a0ee0679_44 s allSeen xs⟩
example : tests check_3a12a0ee0679_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

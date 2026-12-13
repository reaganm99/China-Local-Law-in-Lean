import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第七条（节选）　乡镇、街道司法行政机构应当在服刑人员刑满释放前，告知其家属将其接回；
义务履行逐份记录核对
-/
def check_892a2dba3afb_7 : Rule :=
  ⟨"乡镇、街道司法行政机构", .duty, "在服刑人员刑满释放前，告知其家属将其接回"⟩
theorem rule_892a2dba3afb_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_892a2dba3afb_7 s allSeen xs = positive check_892a2dba3afb_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_892a2dba3afb_7 x) ∧
    (review check_892a2dba3afb_7 s allSeen xs = negative check_892a2dba3afb_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_892a2dba3afb_7 xs = .no) :=
  ⟨positive_iff check_892a2dba3afb_7 s allSeen xs, negative_iff check_892a2dba3afb_7 s allSeen xs⟩
example : tests check_892a2dba3afb_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

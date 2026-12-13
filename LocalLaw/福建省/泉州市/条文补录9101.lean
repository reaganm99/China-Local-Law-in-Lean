import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第二十六条（节选）　市、县（市、区）旅游行政主管部门应当挖掘整合海丝史迹旅游资源，鼓励社会力量开发海丝旅游产品，发展特色旅游产业。
义务履行逐份记录核对
-/
def check_65606d3832da_26 : Rule :=
  ⟨"市、县（市、区）旅游行政主管部门", .duty, "挖掘整合海丝史迹旅游资源，鼓励社会力量开发海丝旅游产品，发展特色旅游产业"⟩
theorem rule_65606d3832da_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_65606d3832da_26 s allSeen xs = positive check_65606d3832da_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_65606d3832da_26 x) ∧
    (review check_65606d3832da_26 s allSeen xs = negative check_65606d3832da_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_65606d3832da_26 xs = .no) :=
  ⟨positive_iff check_65606d3832da_26 s allSeen xs, negative_iff check_65606d3832da_26 s allSeen xs⟩
example : tests check_65606d3832da_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第二十八条（节选）　行业主管部门应当引导和支持经营主体完善合规经营制度，管控信用风险，管理和维护自身信用。
义务履行逐份记录核对
-/
def check_c3f7e276aea0_28 : Rule :=
  ⟨"行业主管部门", .duty, "引导和支持经营主体完善合规经营制度，管控信用风险，管理和维护自身信用"⟩
theorem rule_c3f7e276aea0_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_c3f7e276aea0_28 s allSeen xs = positive check_c3f7e276aea0_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c3f7e276aea0_28 x) ∧
    (review check_c3f7e276aea0_28 s allSeen xs = negative check_c3f7e276aea0_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c3f7e276aea0_28 xs = .no) :=
  ⟨positive_iff check_c3f7e276aea0_28 s allSeen xs, negative_iff check_c3f7e276aea0_28 s allSeen xs⟩
example : tests check_c3f7e276aea0_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

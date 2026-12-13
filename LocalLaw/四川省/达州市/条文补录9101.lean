import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第十七条（节选）　行业主管部门以及公共资源交易服务机构应当推广以金融机构保函、保证保险等替代现金缴纳投标保证金、履约保证金、工程质量保证金和农民工工资保证金等涉企保证金。
义务履行逐份记录核对
-/
def check_3940ffaaecd4_17 : Rule :=
  ⟨"行业主管部门以及公共资源交易服务机构", .duty, "推广以金融机构保函、保证保险等替代现金缴纳投标保证金、履约保证金、工程质量保证金和农民工工资保证金等涉企保证金"⟩
theorem rule_3940ffaaecd4_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_3940ffaaecd4_17 s allSeen xs = positive check_3940ffaaecd4_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3940ffaaecd4_17 x) ∧
    (review check_3940ffaaecd4_17 s allSeen xs = negative check_3940ffaaecd4_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3940ffaaecd4_17 xs = .no) :=
  ⟨positive_iff check_3940ffaaecd4_17 s allSeen xs, negative_iff check_3940ffaaecd4_17 s allSeen xs⟩
example : tests check_3940ffaaecd4_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第二十六条（节选）　闲置土地或者待建用地的土地使用权人或者管理人应当规范设置围墙、围挡等隔离设施。
义务履行逐份记录核对
-/
def check_efa1d446a626_26 : Rule :=
  ⟨"闲置土地或者待建用地的土地使用权人或者管理人", .duty, "规范设置围墙、围挡等隔离设施"⟩
theorem rule_efa1d446a626_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_efa1d446a626_26 s allSeen xs = positive check_efa1d446a626_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_efa1d446a626_26 x) ∧
    (review check_efa1d446a626_26 s allSeen xs = negative check_efa1d446a626_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_efa1d446a626_26 xs = .no) :=
  ⟨positive_iff check_efa1d446a626_26 s allSeen xs, negative_iff check_efa1d446a626_26 s allSeen xs⟩
example : tests check_efa1d446a626_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

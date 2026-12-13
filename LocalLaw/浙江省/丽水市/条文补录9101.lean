import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第五条（节选）　国家机关、企业事业单位、社会组织、公民应当支持和积极参与文明行为促进工作。
义务履行逐份记录核对
-/
def check_7526da03158f_5 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织、公民", .duty, "支持和积极参与文明行为促进工作"⟩
theorem rule_7526da03158f_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_7526da03158f_5 s allSeen xs = positive check_7526da03158f_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7526da03158f_5 x) ∧
    (review check_7526da03158f_5 s allSeen xs = negative check_7526da03158f_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7526da03158f_5 xs = .no) :=
  ⟨positive_iff check_7526da03158f_5 s allSeen xs, negative_iff check_7526da03158f_5 s allSeen xs⟩
example : tests check_7526da03158f_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第二十八条（节选）　业主委员会应当于每年三月底前在物业管理区域内显著位置公示上一年度业主组织工作经费使用情况，接受业主的监督。
义务履行逐份记录核对
-/
def check_515ba591fc22_28 : Rule :=
  ⟨"业主委员会", .duty, "于每年三月底前在物业管理区域内显著位置公示上一年度业主组织工作经费使用情况，接受业主的监督"⟩
theorem rule_515ba591fc22_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_515ba591fc22_28 s allSeen xs = positive check_515ba591fc22_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_515ba591fc22_28 x) ∧
    (review check_515ba591fc22_28 s allSeen xs = negative check_515ba591fc22_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_515ba591fc22_28 xs = .no) :=
  ⟨positive_iff check_515ba591fc22_28 s allSeen xs, negative_iff check_515ba591fc22_28 s allSeen xs⟩
example : tests check_515ba591fc22_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

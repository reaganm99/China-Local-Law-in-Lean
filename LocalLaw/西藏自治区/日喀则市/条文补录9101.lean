import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第九条（节选）　各代表团应当举行代表团全体会议，推选代表团团长、副团长。
义务履行逐份记录核对
-/
def check_64f67de40245_9 : Rule :=
  ⟨"各代表团", .duty, "举行代表团全体会议，推选代表团团长、副团长"⟩
theorem rule_64f67de40245_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_64f67de40245_9 s allSeen xs = positive check_64f67de40245_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_64f67de40245_9 x) ∧
    (review check_64f67de40245_9 s allSeen xs = negative check_64f67de40245_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_64f67de40245_9 xs = .no) :=
  ⟨positive_iff check_64f67de40245_9 s allSeen xs, negative_iff check_64f67de40245_9 s allSeen xs⟩
example : tests check_64f67de40245_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第九条（节选）　供水、供电、供气、邮政、通信、广播电视和公共交通等公共服务单位以及充电设施经营单位，应当确保各项设施完好和正常运行，符合城市管理要求。
义务履行逐份记录核对
-/
def check_1dd3474418d0_9 : Rule :=
  ⟨"供水、供电、供气、邮政、通信、广播电视和公共交通等公共服务单位以及充电设施经营单位", .duty, "确保各项设施完好和正常运行，符合城市管理要求"⟩
theorem rule_1dd3474418d0_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_1dd3474418d0_9 s allSeen xs = positive check_1dd3474418d0_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1dd3474418d0_9 x) ∧
    (review check_1dd3474418d0_9 s allSeen xs = negative check_1dd3474418d0_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1dd3474418d0_9 xs = .no) :=
  ⟨positive_iff check_1dd3474418d0_9 s allSeen xs, negative_iff check_1dd3474418d0_9 s allSeen xs⟩
example : tests check_1dd3474418d0_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

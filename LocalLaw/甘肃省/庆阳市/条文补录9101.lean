import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第二十二条（节选）　公共停车设施经营管理者应当按照标准配建停车诱导设施、进出车辆信息采集及号牌识别系统，与所在区域城市管理部门公共停车设施智慧监管服务平台实时对接。
义务履行逐份记录核对
-/
def check_75c11ec3df8f_22 : Rule :=
  ⟨"公共停车设施经营管理者", .duty, "按照标准配建停车诱导设施、进出车辆信息采集及号牌识别系统，与所在区域城市管理部门公共停车设施智慧监管服务平台实时对接"⟩
theorem rule_75c11ec3df8f_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_75c11ec3df8f_22 s allSeen xs = positive check_75c11ec3df8f_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_75c11ec3df8f_22 x) ∧
    (review check_75c11ec3df8f_22 s allSeen xs = negative check_75c11ec3df8f_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_75c11ec3df8f_22 xs = .no) :=
  ⟨positive_iff check_75c11ec3df8f_22 s allSeen xs, negative_iff check_75c11ec3df8f_22 s allSeen xs⟩
example : tests check_75c11ec3df8f_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

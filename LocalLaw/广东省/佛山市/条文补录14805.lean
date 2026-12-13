import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第二十八条（节选）　镇人民政府、街道办事处应当综合考虑本辖区老年人口状况、用餐服务需求、服务资源、服务半径等因素，合理规划并设置长者饭堂等助餐点，按规定对享受助餐服务的老年人给予补贴或者发放老年助餐消费券；
义务履行逐份记录核对
-/
def check_cb2e96c044b7_28 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, "综合考虑本辖区老年人口状况、用餐服务需求、服务资源、服务半径等因素，合理规划并设置长者饭堂等助餐点，按规定对享受助餐服务的老年人给予补贴或者发放老年助餐消费券"⟩
theorem rule_cb2e96c044b7_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_cb2e96c044b7_28 s allSeen xs = positive check_cb2e96c044b7_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cb2e96c044b7_28 x) ∧
    (review check_cb2e96c044b7_28 s allSeen xs = negative check_cb2e96c044b7_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cb2e96c044b7_28 xs = .no) :=
  ⟨positive_iff check_cb2e96c044b7_28 s allSeen xs, negative_iff check_cb2e96c044b7_28 s allSeen xs⟩
example : tests check_cb2e96c044b7_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第二十三条（节选）　市、区人民政府应当注重指导、培育和发展各类行业协会商会，引导行业协会商会制定符合高质量发展要求的行业发展标准、技术服务标准；
义务履行逐份记录核对
-/
def check_72e00d8bb50e_23 : Rule :=
  ⟨"市、区人民政府", .duty, "注重指导、培育和发展各类行业协会商会，引导行业协会商会制定符合高质量发展要求的行业发展标准、技术服务标准"⟩
theorem rule_72e00d8bb50e_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_72e00d8bb50e_23 s allSeen xs = positive check_72e00d8bb50e_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_72e00d8bb50e_23 x) ∧
    (review check_72e00d8bb50e_23 s allSeen xs = negative check_72e00d8bb50e_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_72e00d8bb50e_23 xs = .no) :=
  ⟨positive_iff check_72e00d8bb50e_23 s allSeen xs, negative_iff check_72e00d8bb50e_23 s allSeen xs⟩
example : tests check_72e00d8bb50e_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

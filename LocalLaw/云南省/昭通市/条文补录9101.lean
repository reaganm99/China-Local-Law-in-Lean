import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第七条（节选）　工会、共青团、妇联、残联、红十字会等群团组织和慈善、志愿服务、老年协会等社会组织，应当按照各自职责或者章程参与养老服务工作。
义务履行逐份记录核对
-/
def check_0acd04453aeb_7 : Rule :=
  ⟨"工会、共青团、妇联、残联、红十字会等群团组织和慈善、志愿服务、老年协会等社会组织", .duty, "按照各自职责或者章程参与养老服务工作"⟩
theorem rule_0acd04453aeb_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_0acd04453aeb_7 s allSeen xs = positive check_0acd04453aeb_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0acd04453aeb_7 x) ∧
    (review check_0acd04453aeb_7 s allSeen xs = negative check_0acd04453aeb_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0acd04453aeb_7 xs = .no) :=
  ⟨positive_iff check_0acd04453aeb_7 s allSeen xs, negative_iff check_0acd04453aeb_7 s allSeen xs⟩
example : tests check_0acd04453aeb_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第二十三条（节选）　县（市、区）、乡（镇）人民政府应当引导和支持农村地区开展互助养老服务，鼓励和倡导邻里互帮、亲友相助，低龄、健康老年人为高龄、失能老年人提供服务。
义务履行逐份记录核对
-/
def check_0acd04453aeb_23 : Rule :=
  ⟨"县（市、区）、乡（镇）人民政府", .duty, "引导和支持农村地区开展互助养老服务，鼓励和倡导邻里互帮、亲友相助，低龄、健康老年人为高龄、失能老年人提供服务"⟩
theorem rule_0acd04453aeb_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_0acd04453aeb_23 s allSeen xs = positive check_0acd04453aeb_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0acd04453aeb_23 x) ∧
    (review check_0acd04453aeb_23 s allSeen xs = negative check_0acd04453aeb_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0acd04453aeb_23 xs = .no) :=
  ⟨positive_iff check_0acd04453aeb_23 s allSeen xs, negative_iff check_0acd04453aeb_23 s allSeen xs⟩
example : tests check_0acd04453aeb_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

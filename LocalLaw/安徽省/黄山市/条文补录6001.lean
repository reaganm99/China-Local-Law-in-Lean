import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第十七条（节选）　养犬应当遵守有关法律、法规，遵守公共秩序。
并列行动分别核对
-/
def check_1697c28ebab5_17 : Rule :=
  ⟨"养犬应当", "遵守有关法律、法规", "", "遵守公共秩序", .must⟩
theorem rule_1697c28ebab5_17 (e : Evidence) :
    review check_1697c28ebab5_17 e = .met ↔ complete check_1697c28ebab5_17 e :=
  met_iff check_1697c28ebab5_17 e
example : tests check_1697c28ebab5_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第二十九条（节选）　民宿经营者向消费者提供的线上和线下服务信息及广告宣传应当客观真实，不得虚假宣传、误导消费者。
同案履行及禁止核对
-/
def check_2b9aee0fd7bf_29 : Rule :=
  ⟨"民宿经营者向消费者提供的线上和线下服务信息及广告宣传应当", "客观真实", "不得", "虚假宣传、误导消费者", .mustNot⟩
theorem rule_2b9aee0fd7bf_29 (e : Evidence) :
    review check_2b9aee0fd7bf_29 e = .met ↔ complete check_2b9aee0fd7bf_29 e :=
  met_iff check_2b9aee0fd7bf_29 e
example : tests check_2b9aee0fd7bf_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《通化市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83
原文节选
第九条（节选）　城区内焚烧祭祀用品应当在政府或者个人准备的设施内进行，不得在城区街路上焚烧祭祀用品。
同案履行及禁止核对
-/
def check_be7af8d17656_9 : Rule :=
  ⟨"城区内焚烧祭祀用品应当", "在政府或者个人准备的设施内进行", "不得", "在城区街路上焚烧祭祀用品", .mustNot⟩
theorem rule_be7af8d17656_9 (e : Evidence) :
    review check_be7af8d17656_9 e = .met ↔ complete check_be7af8d17656_9 e :=
  met_iff check_be7af8d17656_9 e
example : tests check_be7af8d17656_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第十四条（节选）　社区网格应当配备专兼职网格长和网格员，实行网格长、网格员、楼栋长、单元长联动机制。
并列行动分别核对
-/
def check_4c18786bd49a_14 : Rule :=
  ⟨"社区网格应当", "配备专兼职网格长和网格员", "", "实行网格长、网格员、楼栋长、单元长联动机制", .must⟩
theorem rule_4c18786bd49a_14 (e : Evidence) :
    review check_4c18786bd49a_14 e = .met ↔ complete check_4c18786bd49a_14 e :=
  met_iff check_4c18786bd49a_14 e
example : tests check_4c18786bd49a_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第三十二条（节选）　旅游者在红色旅游活动中，应当爱护红色旅游资源，遵守红色旅游景区（点）的文明旅游基本要求。
并列行动分别核对
-/
def check_910aefe264df_32 : Rule :=
  ⟨"旅游者在红色旅游活动中，应当", "爱护红色旅游资源", "", "遵守红色旅游景区（点）的文明旅游基本要求", .must⟩
theorem rule_910aefe264df_32 (e : Evidence) :
    review check_910aefe264df_32 e = .met ↔ complete check_910aefe264df_32 e :=
  met_iff check_910aefe264df_32 e
example : tests check_910aefe264df_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

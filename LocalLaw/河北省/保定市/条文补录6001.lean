import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十七条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒，并按规定路线行驶。
同案两步履行核对
-/
def check_a1c784951de7_27 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒", "并", "按规定路线行驶", .must⟩
theorem rule_a1c784951de7_27 (e : Evidence) :
    review check_a1c784951de7_27 e = .met ↔ complete check_a1c784951de7_27 e :=
  met_iff check_a1c784951de7_27 e
example : tests check_a1c784951de7_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第二十三条（节选）　不可移动的工业遗产应当对建筑物主要外观特征、结构形式进行整体保留，并进行修缮、维护。
同案两步履行核对
-/
def check_0f896e9abd33_23 : Rule :=
  ⟨"不可移动的工业遗产应当", "对建筑物主要外观特征、结构形式进行整体保留", "并", "进行修缮、维护", .must⟩
theorem rule_0f896e9abd33_23 (e : Evidence) :
    review check_0f896e9abd33_23 e = .met ↔ complete check_0f896e9abd33_23 e :=
  met_iff check_0f896e9abd33_23 e
example : tests check_0f896e9abd33_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第十七条（节选）　河道管理范围内建设的建筑物、构筑物及其附属设施，其所有人、管理人应当加强管理，保障使用安全。
并列行动分别核对
-/
def check_75e68386fdae_17 : Rule :=
  ⟨"河道管理范围内建设的建筑物、构筑物及其附属设施，其所有人、管理人应当", "加强管理", "", "保障使用安全", .must⟩
theorem rule_75e68386fdae_17 (e : Evidence) :
    review check_75e68386fdae_17 e = .met ↔ complete check_75e68386fdae_17 e :=
  met_iff check_75e68386fdae_17 e
example : tests check_75e68386fdae_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第二十四条（节选）　城市建成区农贸市场应当设立食用农产品快速检测室，鼓励有条件的乡镇农贸市场设立食用农产品快速检测室。
并列行动分别核对
-/
def check_46ffe9ea3ee1_24 : Rule :=
  ⟨"城市建成区农贸市场应当", "设立食用农产品快速检测室", "", "鼓励有条件的乡镇农贸市场设立食用农产品快速检测室", .must⟩
theorem rule_46ffe9ea3ee1_24 (e : Evidence) :
    review check_46ffe9ea3ee1_24 e = .met ↔ complete check_46ffe9ea3ee1_24 e :=
  met_iff check_46ffe9ea3ee1_24 e
example : tests check_46ffe9ea3ee1_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第三十九条（节选）　在城市道路行驶的车辆，运载散体、流体物质的，应当采取严实密封的防护设施，不得泄漏、遗撒。
同案履行及禁止核对
-/
def check_4ea739918036_39 : Rule :=
  ⟨"在城市道路行驶的车辆，运载散体、流体物质的，应当", "采取严实密封的防护设施", "不得", "泄漏、遗撒", .mustNot⟩
theorem rule_4ea739918036_39 (e : Evidence) :
    review check_4ea739918036_39 e = .met ↔ complete check_4ea739918036_39 e :=
  met_iff check_4ea739918036_39 e
example : tests check_4ea739918036_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十四条（节选）　公共汽车应当靠边、按序、单排进出站台，不得在站外上下乘客；
同案履行及禁止核对
-/
def check_50e39f718b2e_44 : Rule :=
  ⟨"公共汽车应当", "靠边、按序、单排进出站台", "不得", "在站外上下乘客", .mustNot⟩
theorem rule_50e39f718b2e_44 (e : Evidence) :
    review check_50e39f718b2e_44 e = .met ↔ complete check_50e39f718b2e_44 e :=
  met_iff check_50e39f718b2e_44 e
example : tests check_50e39f718b2e_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

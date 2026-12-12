import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第二十二条（节选）　从事语言文字翻译、广告牌匾制作的组织、个人应当执行本条例有关语言文字的规定，接受当地语言文字管理部门的监督管理。
并列行动分别核对
-/
def check_31e098dac39d_22 : Rule :=
  ⟨"从事语言文字翻译、广告牌匾制作的组织、个人应当", "执行本条例有关语言文字的规定", "", "接受当地语言文字管理部门的监督管理", .must⟩
theorem rule_31e098dac39d_22 (e : Evidence) :
    review check_31e098dac39d_22 e = .met ↔ complete check_31e098dac39d_22 e :=
  met_iff check_31e098dac39d_22 e
example : tests check_31e098dac39d_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

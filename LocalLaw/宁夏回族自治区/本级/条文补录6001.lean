import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第三十五条（节选）　提出报告的机关应当根据需要向会议提供相关资料，并根据各代表团和有关的专门委员会的意见对相关报告进行修改。
同案两步履行核对
-/
def check_86c365e18969_35 : Rule :=
  ⟨"提出报告的机关应当", "根据需要向会议提供相关资料", "并", "根据各代表团和有关的专门委员会的意见对相关报告进行修改", .must⟩
theorem rule_86c365e18969_35 (e : Evidence) :
    review check_86c365e18969_35 e = .met ↔ complete check_86c365e18969_35 e :=
  met_iff check_86c365e18969_35 e
example : tests check_86c365e18969_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

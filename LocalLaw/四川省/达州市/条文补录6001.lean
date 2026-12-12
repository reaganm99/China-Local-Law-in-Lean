import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第三十九条（节选）　提请常务委员会会议审议的地方性法规案，应当于常务委员会会议举行的十五日前报送常务委员会，并附法规草案文本、说明以及论证情况、听证情况等有关资料。
同案两步履行核对
-/
def check_3ff67212623f_39 : Rule :=
  ⟨"提请常务委员会会议审议的地方性法规案，应当", "于常务委员会会议举行的十五日前报送常务委员会", "并", "附法规草案文本、说明以及论证情况、听证情况等有关资料", .must⟩
theorem rule_3ff67212623f_39 (e : Evidence) :
    review check_3ff67212623f_39 e = .met ↔ complete check_3ff67212623f_39 e :=
  met_iff check_3ff67212623f_39 e
example : tests check_3ff67212623f_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

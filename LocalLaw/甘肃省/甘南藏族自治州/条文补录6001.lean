import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第二十三条（节选）　提请自治州人民代表大会或者常务委员会审议的法规案，应当同时报送法规草案文本及其说明，并提供必要的参阅资料。
同案两步履行核对
-/
def check_e170ceb835b4_23 : Rule :=
  ⟨"提请自治州人民代表大会或者常务委员会审议的法规案，应当", "同时报送法规草案文本及其说明", "并", "提供必要的参阅资料", .must⟩
theorem rule_e170ceb835b4_23 (e : Evidence) :
    review check_e170ceb835b4_23 e = .met ↔ complete check_e170ceb835b4_23 e :=
  met_iff check_e170ceb835b4_23 e
example : tests check_e170ceb835b4_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

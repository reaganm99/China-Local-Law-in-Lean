import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第三十二条（节选）　提请市人民代表大会常务委员会审议的地方性法规案，应当于常务委员会会议举行十五日前报送市人民代表大会常务委员会，并附地方性法规草案文本、说明和有关资料。
同案两步履行核对
-/
def check_30daabc5cd8f_32 : Rule :=
  ⟨"提请市人民代表大会常务委员会审议的地方性法规案，应当", "于常务委员会会议举行十五日前报送市人民代表大会常务委员会", "并", "附地方性法规草案文本、说明和有关资料", .must⟩
theorem rule_30daabc5cd8f_32 (e : Evidence) :
    review check_30daabc5cd8f_32 e = .met ↔ complete check_30daabc5cd8f_32 e :=
  met_iff check_30daabc5cd8f_32 e
example : tests check_30daabc5cd8f_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

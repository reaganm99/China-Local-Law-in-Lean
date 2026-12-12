import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第三十五条（节选）　机动车应当在临时停靠通道内上下乘客，并即停即走。
同案两步履行核对
-/
def check_e27151783690_35 : Rule :=
  ⟨"机动车应当", "在临时停靠通道内上下乘客", "并", "即停即走", .must⟩
theorem rule_e27151783690_35 (e : Evidence) :
    review check_e27151783690_35 e = .met ↔ complete check_e27151783690_35 e :=
  met_iff check_e27151783690_35 e
example : tests check_e27151783690_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

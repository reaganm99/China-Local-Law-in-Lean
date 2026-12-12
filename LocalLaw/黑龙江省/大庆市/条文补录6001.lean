import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第五十五条（节选）　常务委员会会议审议地方性法规案，应当依照会议议程逐案审议，并有充足的时间保证。
同案两步履行核对
-/
def check_11d725c005da_55 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", "依照会议议程逐案审议", "并", "有充足的时间保证", .must⟩
theorem rule_11d725c005da_55 (e : Evidence) :
    review check_11d725c005da_55 e = .met ↔ complete check_11d725c005da_55 e :=
  met_iff check_11d725c005da_55 e
example : tests check_11d725c005da_55 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

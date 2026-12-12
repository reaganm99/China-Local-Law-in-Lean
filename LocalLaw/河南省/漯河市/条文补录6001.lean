import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第二十条（节选）　建设单位或者个人在城乡规划确定的建设用地范围内进行建设活动，应当依照本条例的规定取得规划许可，并按照规划许可的内容进行建设。
同案两步履行核对
-/
def check_a828623c4362_20 : Rule :=
  ⟨"建设单位或者个人在城乡规划确定的建设用地范围内进行建设活动，应当", "依照本条例的规定取得规划许可", "并", "按照规划许可的内容进行建设", .must⟩
theorem rule_a828623c4362_20 (e : Evidence) :
    review check_a828623c4362_20 e = .met ↔ complete check_a828623c4362_20 e :=
  met_iff check_a828623c4362_20 e
example : tests check_a828623c4362_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第十条（节选）　编制河湖保护与管理规划应当进行全面调查和科学评估，并通过论证会、听证会或者其他方式征求社会公众的意见。
同案两步履行核对
-/
def check_dca7a61bd553_10 : Rule :=
  ⟨"编制河湖保护与管理规划应当", "进行全面调查和科学评估", "并", "通过论证会、听证会或者其他方式征求社会公众的意见", .must⟩
theorem rule_dca7a61bd553_10 (e : Evidence) :
    review check_dca7a61bd553_10 e = .met ↔ complete check_dca7a61bd553_10 e :=
  met_iff check_dca7a61bd553_10 e
example : tests check_dca7a61bd553_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

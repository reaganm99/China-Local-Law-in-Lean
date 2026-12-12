import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第七条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，推动社会主义精神文明建设。
并列行动分别核对
-/
def check_7ec086671e9d_7 : Rule :=
  ⟨"制定地方性法规应当", "倡导和弘扬社会主义核心价值观", "", "推动社会主义精神文明建设", .must⟩
theorem rule_7ec086671e9d_7 (e : Evidence) :
    review check_7ec086671e9d_7 e = .met ↔ complete check_7ec086671e9d_7 e :=
  met_iff check_7ec086671e9d_7 e
example : tests check_7ec086671e9d_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第十七条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，应当依法举行论证会、听证会或者以其他方式公开听取意见，并向制定机关作出书面说明。
同案两步履行核对
-/
def check_7ec086671e9d_17 : Rule :=
  ⟨"拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，应当", "依法举行论证会、听证会或者以其他方式公开听取意见", "并", "向制定机关作出书面说明", .must⟩
theorem rule_7ec086671e9d_17 (e : Evidence) :
    review check_7ec086671e9d_17 e = .met ↔ complete check_7ec086671e9d_17 e :=
  met_iff check_7ec086671e9d_17 e
example : tests check_7ec086671e9d_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

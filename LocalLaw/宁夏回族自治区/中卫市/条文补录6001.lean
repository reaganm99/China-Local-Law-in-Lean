import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第四十二条（节选）　公告、法规文本以及草案的说明、审议结果报告等，应当在常务委员会公报、中卫日报等刊载，并录入宁夏法规规章规范性文件数据库。
同案两步履行核对
-/
def check_14fac2b78656_42 : Rule :=
  ⟨"公告、法规文本以及草案的说明、审议结果报告等，应当", "在常务委员会公报、中卫日报等刊载", "并", "录入宁夏法规规章规范性文件数据库", .must⟩
theorem rule_14fac2b78656_42 (e : Evidence) :
    review check_14fac2b78656_42 e = .met ↔ complete check_14fac2b78656_42 e :=
  met_iff check_14fac2b78656_42 e
example : tests check_14fac2b78656_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

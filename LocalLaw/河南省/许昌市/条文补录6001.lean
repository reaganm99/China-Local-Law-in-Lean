import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第三十四条（节选）　运载垃圾、砂石、水泥、粪便等散装、流体货物的车辆，应当采取密闭、全覆盖、清洗等措施，不得泄漏、散落、带泥运行。
同案履行及禁止核对
-/
def check_9835f3a0e0aa_34 : Rule :=
  ⟨"运载垃圾、砂石、水泥、粪便等散装、流体货物的车辆，应当", "采取密闭、全覆盖、清洗等措施", "不得", "泄漏、散落、带泥运行", .mustNot⟩
theorem rule_9835f3a0e0aa_34 (e : Evidence) :
    review check_9835f3a0e0aa_34 e = .met ↔ complete check_9835f3a0e0aa_34 e :=
  met_iff check_9835f3a0e0aa_34 e
example : tests check_9835f3a0e0aa_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第三十条（节选）　热生产企业、热经营企业应当对其投资建设或者管理的供热设施设置统一、醒目的安全警示标志，并采取相应的安全保障措施。
同案两步履行核对
-/
def check_c1de39ad20a4_30 : Rule :=
  ⟨"热生产企业、热经营企业应当", "对其投资建设或者管理的供热设施设置统一、醒目的安全警示标志", "并", "采取相应的安全保障措施", .must⟩
theorem rule_c1de39ad20a4_30 (e : Evidence) :
    review check_c1de39ad20a4_30 e = .met ↔ complete check_c1de39ad20a4_30 e :=
  met_iff check_c1de39ad20a4_30 e
example : tests check_c1de39ad20a4_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

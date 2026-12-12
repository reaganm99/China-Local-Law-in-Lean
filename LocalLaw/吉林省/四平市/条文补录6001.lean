import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第十六条（节选）　提出法规案的部门，在提出法规案前，对法规案中重大问题的不同意见，应当负责组织协调，并达成一致。
同案两步履行核对
-/
def check_3315e9bdf69c_16 : Rule :=
  ⟨"提出法规案的部门，在提出法规案前，对法规案中重大问题的不同意见，应当", "负责组织协调", "并", "达成一致", .must⟩
theorem rule_3315e9bdf69c_16 (e : Evidence) :
    review check_3315e9bdf69c_16 e = .met ↔ complete check_3315e9bdf69c_16 e :=
  met_iff check_3315e9bdf69c_16 e
example : tests check_3315e9bdf69c_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第十四条（节选）　运输渣土、砂石、泥浆、冰雪、水等散体、流体的车辆应当采取覆盖、密闭等有效措施，不得遗撒、泄漏。
同案履行及禁止核对
-/
def check_9322af48ef0a_14 : Rule :=
  ⟨"运输渣土、砂石、泥浆、冰雪、水等散体、流体的车辆应当", "采取覆盖、密闭等有效措施", "不得", "遗撒、泄漏", .mustNot⟩
theorem rule_9322af48ef0a_14 (e : Evidence) :
    review check_9322af48ef0a_14 e = .met ↔ complete check_9322af48ef0a_14 e :=
  met_iff check_9322af48ef0a_14 e
example : tests check_9322af48ef0a_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

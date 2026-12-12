import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第十九条（节选）　农村村民住房建设应当选择具有建筑资质的企业或者经过技能培训的施工人员施工，并严格按照建设规划和建设用地审批的内容进行。
同案两步履行核对
-/
def check_22518f8f11f9_19 : Rule :=
  ⟨"农村村民住房建设应当", "选择具有建筑资质的企业或者经过技能培训的施工人员施工", "并", "严格按照建设规划和建设用地审批的内容进行", .must⟩
theorem rule_22518f8f11f9_19 (e : Evidence) :
    review check_22518f8f11f9_19 e = .met ↔ complete check_22518f8f11f9_19 e :=
  met_iff check_22518f8f11f9_19 e
example : tests check_22518f8f11f9_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文节选
第六条（节选）　餐饮业经营项目选址应当符合大气污染防治的相关要求，并与周边环境相协调。
同案两步履行核对
-/
def check_adc1c9c70277_6 : Rule :=
  ⟨"餐饮业经营项目选址应当", "符合大气污染防治的相关要求", "并", "与周边环境相协调", .must⟩
theorem rule_adc1c9c70277_6 (e : Evidence) :
    review check_adc1c9c70277_6 e = .met ↔ complete check_adc1c9c70277_6 e :=
  met_iff check_adc1c9c70277_6 e
example : tests check_adc1c9c70277_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

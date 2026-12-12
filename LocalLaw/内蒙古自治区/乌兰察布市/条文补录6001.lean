import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第三十九条（节选）　各级人民政府应当将城乡规划的实施情况每两年向本级人民代表大会常务委员会或者苏木乡镇人民代表大会报告，并接受监督；
同案两步履行核对
-/
def check_4e29d5ce8ad7_39 : Rule :=
  ⟨"各级人民政府应当", "将城乡规划的实施情况每两年向本级人民代表大会常务委员会或者苏木乡镇人民代表大会报告", "并", "接受监督", .must⟩
theorem rule_4e29d5ce8ad7_39 (e : Evidence) :
    review check_4e29d5ce8ad7_39 e = .met ↔ complete check_4e29d5ce8ad7_39 e :=
  met_iff check_4e29d5ce8ad7_39 e
example : tests check_4e29d5ce8ad7_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第七条（节选）　一个物业管理区域内，已交付使用的物业建筑面积达到百分之五十以上的，或者已交付使用的物业建筑面积达到百分之三十不足百分之五十，但使用已超过二年的，应当在物业所在地的街道办事处、苏木乡镇人民政府的指导下成立业主大会，并选举产生业主委员会。
同案两步履行核对
-/
def check_2220f4bfd8f0_7 : Rule :=
  ⟨"一个物业管理区域内，已交付使用的物业建筑面积达到百分之五十以上的，或者已交付使用的物业建筑面积达到百分之三十不足百分之五十，但使用已超过二年的，应当", "在物业所在地的街道办事处、苏木乡镇人民政府的指导下成立业主大会", "并", "选举产生业主委员会", .must⟩
theorem rule_2220f4bfd8f0_7 (e : Evidence) :
    review check_2220f4bfd8f0_7 e = .met ↔ complete check_2220f4bfd8f0_7 e :=
  met_iff check_2220f4bfd8f0_7 e
example : tests check_2220f4bfd8f0_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

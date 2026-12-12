import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第十五条（节选）　城镇排水设施覆盖范围内的排水单位和个人，应当按照国家规定将污水排入城镇排水设施，不得向六枝河水体直接排放污水。
同案履行及禁止核对
-/
def check_e150380bf383_15 : Rule :=
  ⟨"城镇排水设施覆盖范围内的排水单位和个人，应当", "按照国家规定将污水排入城镇排水设施", "不得", "向六枝河水体直接排放污水", .mustNot⟩
theorem rule_e150380bf383_15 (e : Evidence) :
    review check_e150380bf383_15 e = .met ↔ complete check_e150380bf383_15 e :=
  met_iff check_e150380bf383_15 e
example : tests check_e150380bf383_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第十二条（节选）　集中式饮用水水源保护区划定后，因公共利益需要或者水源枯竭等自然因素确需调整、取消的，原提出划定方案的人民政府应当充分听取专家的意见，并组织对调整或者取消的必要性、可行性进行论证；
同案两步履行核对
-/
def check_057b76f6d51c_12 : Rule :=
  ⟨"集中式饮用水水源保护区划定后，因公共利益需要或者水源枯竭等自然因素确需调整、取消的，原提出划定方案的人民政府应当", "充分听取专家的意见", "并", "组织对调整或者取消的必要性、可行性进行论证", .must⟩
theorem rule_057b76f6d51c_12 (e : Evidence) :
    review check_057b76f6d51c_12 e = .met ↔ complete check_057b76f6d51c_12 e :=
  met_iff check_057b76f6d51c_12 e
example : tests check_057b76f6d51c_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

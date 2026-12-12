import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第五十二条（节选）　由自治州人民政府或者有关的专门委员会或者常务委员会工作机构组织起草自治条例、单行条例、地方性法规草案，应当深入调查研究，广泛征求相关方面意见。
并列行动分别核对
-/
def check_210033aa5c82_52 : Rule :=
  ⟨"由自治州人民政府或者有关的专门委员会或者常务委员会工作机构组织起草自治条例、单行条例、地方性法规草案，应当", "深入调查研究", "", "广泛征求相关方面意见", .must⟩
theorem rule_210033aa5c82_52 (e : Evidence) :
    review check_210033aa5c82_52 e = .met ↔ complete check_210033aa5c82_52 e :=
  met_iff check_210033aa5c82_52 e
example : tests check_210033aa5c82_52 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

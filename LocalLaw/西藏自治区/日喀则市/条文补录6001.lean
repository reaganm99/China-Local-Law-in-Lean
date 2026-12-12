import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第十四条（节选）　常务委员会举行会议前，市人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会组成人员，应当围绕议题开展调查研究，并邀请市人民代表大会代表参加。
同案两步履行核对
-/
def check_f515d6b96ae2_14 : Rule :=
  ⟨"常务委员会举行会议前，市人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会组成人员，应当", "围绕议题开展调查研究", "并", "邀请市人民代表大会代表参加", .must⟩
theorem rule_f515d6b96ae2_14 (e : Evidence) :
    review check_f515d6b96ae2_14 e = .met ↔ complete check_f515d6b96ae2_14 e :=
  met_iff check_f515d6b96ae2_14 e
example : tests check_f515d6b96ae2_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第三十条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当密闭或者采取其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_1dd3474418d0_30 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "密闭或者采取其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_1dd3474418d0_30 (e : Evidence) :
    review check_1dd3474418d0_30 e = .met ↔ complete check_1dd3474418d0_30 e :=
  met_iff check_1dd3474418d0_30 e
example : tests check_1dd3474418d0_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

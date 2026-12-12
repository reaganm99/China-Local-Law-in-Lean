import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第十条（节选）　其核心保护范围内应当保持传统格局、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境。
同案履行及禁止核对
-/
def check_a385226236e7_10 : Rule :=
  ⟨"其核心保护范围内应当", "保持传统格局、历史风貌和空间尺度", "不得", "改变与其相互依存的自然景观和环境", .mustNot⟩
theorem rule_a385226236e7_10 (e : Evidence) :
    review check_a385226236e7_10 e = .met ↔ complete check_a385226236e7_10 e :=
  met_iff check_a385226236e7_10 e
example : tests check_a385226236e7_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第二十一条（节选）　人大代表联络站应当做好人大代表进站履职登记工作，建立人大代表履职档案。
并列行动分别核对
-/
def check_b7bcab7ca50f_21 : Rule :=
  ⟨"人大代表联络站应当", "做好人大代表进站履职登记工作", "", "建立人大代表履职档案", .must⟩
theorem rule_b7bcab7ca50f_21 (e : Evidence) :
    review check_b7bcab7ca50f_21 e = .met ↔ complete check_b7bcab7ca50f_21 e :=
  met_iff check_b7bcab7ca50f_21 e
example : tests check_b7bcab7ca50f_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第十五条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线、时间行驶。
同案两步履行核对
-/
def check_331a29eef70e_15 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线、时间行驶", .must⟩
theorem rule_331a29eef70e_15 (e : Evidence) :
    review check_331a29eef70e_15 e = .met ↔ complete check_331a29eef70e_15 e :=
  met_iff check_331a29eef70e_15 e
example : tests check_331a29eef70e_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第十七条（节选）　广播、电视、报纸、网络等媒体应当无偿、及时、准确、完整传播气象灾害预报预警信息，并根据气象台站的要求及时增播、插播补充或者订正的预报预警信息。
同案两步履行核对
-/
def check_ee5e55183f5b_17 : Rule :=
  ⟨"广播、电视、报纸、网络等媒体应当", "无偿、及时、准确、完整传播气象灾害预报预警信息", "并", "根据气象台站的要求及时增播、插播补充或者订正的预报预警信息", .must⟩
theorem rule_ee5e55183f5b_17 (e : Evidence) :
    review check_ee5e55183f5b_17 e = .met ↔ complete check_ee5e55183f5b_17 e :=
  met_iff check_ee5e55183f5b_17 e
example : tests check_ee5e55183f5b_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

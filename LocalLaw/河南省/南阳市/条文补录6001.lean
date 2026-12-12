import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第二十二条（节选）　城市管理综合执法部门实施行政强制措施，应当按照法律、法规规定的程序执行，并选择适当的方式,最大限度地减少当事人的损失；
同案两步履行核对
-/
def check_510eb21a9bfa_22 : Rule :=
  ⟨"城市管理综合执法部门实施行政强制措施，应当", "按照法律、法规规定的程序执行", "并", "选择适当的方式,最大限度地减少当事人的损失", .must⟩
theorem rule_510eb21a9bfa_22 (e : Evidence) :
    review check_510eb21a9bfa_22 e = .met ↔ complete check_510eb21a9bfa_22 e :=
  met_iff check_510eb21a9bfa_22 e
example : tests check_510eb21a9bfa_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第二十六条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线、时段行驶。
同案两步履行核对
-/
def check_3c1549533e0f_26 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线、时段行驶", .must⟩
theorem rule_3c1549533e0f_26 (e : Evidence) :
    review check_3c1549533e0f_26 e = .met ↔ complete check_3c1549533e0f_26 e :=
  met_iff check_3c1549533e0f_26 e
example : tests check_3c1549533e0f_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第三十三条（节选）　市中心城区内河作为景观河道，任何单位和个人排放的污水应当进入截污管网，不得直接排入内河水体。
同案履行及禁止核对
-/
def check_041fa2996583_33 : Rule :=
  ⟨"市中心城区内河作为景观河道，任何单位和个人排放的污水应当", "进入截污管网", "不得", "直接排入内河水体", .mustNot⟩
theorem rule_041fa2996583_33 (e : Evidence) :
    review check_041fa2996583_33 e = .met ↔ complete check_041fa2996583_33 e :=
  met_iff check_041fa2996583_33 e
example : tests check_041fa2996583_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

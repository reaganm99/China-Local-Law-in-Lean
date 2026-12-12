import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第二十条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆、水泥等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定的路线行驶。
同案两步履行核对
-/
def check_4b13ea9cd0e2_20 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆、水泥等散装、流体物料的车辆应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定的路线行驶", .must⟩
theorem rule_4b13ea9cd0e2_20 (e : Evidence) :
    review check_4b13ea9cd0e2_20 e = .met ↔ complete check_4b13ea9cd0e2_20 e :=
  met_iff check_4b13ea9cd0e2_20 e
example : tests check_4b13ea9cd0e2_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

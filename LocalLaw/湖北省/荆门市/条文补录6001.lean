import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第二十四条（节选）　建设项目应当取得建设工程规划许可证或者乡村建设规划许可证，并按照建设工程规划许可证、乡村建设规划许可证的规定进行建设。
同案两步履行核对
-/
def check_0369012b6af4_24 : Rule :=
  ⟨"建设项目应当", "取得建设工程规划许可证或者乡村建设规划许可证", "并", "按照建设工程规划许可证、乡村建设规划许可证的规定进行建设", .must⟩
theorem rule_0369012b6af4_24 (e : Evidence) :
    review check_0369012b6af4_24 e = .met ↔ complete check_0369012b6af4_24 e :=
  met_iff check_0369012b6af4_24 e
example : tests check_0369012b6af4_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第二十九条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_0369012b6af4_29 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_0369012b6af4_29 (e : Evidence) :
    review check_0369012b6af4_29 e = .met ↔ complete check_0369012b6af4_29 e :=
  met_iff check_0369012b6af4_29 e
example : tests check_0369012b6af4_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

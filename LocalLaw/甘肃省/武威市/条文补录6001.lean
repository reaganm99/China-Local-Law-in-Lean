import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第三十八条（节选）　建筑面积在四千平方米以上或者施工期在七个月以上的土方作业工地，还应当安装颗粒物在线监测系统，并保证正常运行。
同案两步履行核对
-/
def check_ded606e038a1_38 : Rule :=
  ⟨"建筑面积在四千平方米以上或者施工期在七个月以上的土方作业工地，还应当", "安装颗粒物在线监测系统", "并", "保证正常运行", .must⟩
theorem rule_ded606e038a1_38 (e : Evidence) :
    review check_ded606e038a1_38 e = .met ↔ complete check_ded606e038a1_38 e :=
  met_iff check_ded606e038a1_38 e
example : tests check_ded606e038a1_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第三十九条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_ded606e038a1_39 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_ded606e038a1_39 (e : Evidence) :
    review check_ded606e038a1_39 e = .met ↔ complete check_ded606e038a1_39 e :=
  met_iff check_ded606e038a1_39 e
example : tests check_ded606e038a1_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

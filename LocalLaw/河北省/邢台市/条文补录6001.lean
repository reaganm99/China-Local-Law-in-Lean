import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第十四条（节选）　在地方立法权限内，法规草案拟设定行政许可、行政强制或者补充设定行政处罚的，起草单位应当采取听证会、论证会等形式听取意见，并向制定机关说明设定该行政许可、行政强制或者补充设定该行政处罚的必要性、可能产生的影响以及听取和采纳意见的情况。
同案两步履行核对
-/
def check_fa1053320658_14 : Rule :=
  ⟨"在地方立法权限内，法规草案拟设定行政许可、行政强制或者补充设定行政处罚的，起草单位应当", "采取听证会、论证会等形式听取意见", "并", "向制定机关说明设定该行政许可、行政强制或者补充设定该行政处罚的必要性、可能产生的影响以及听取和采纳意见的情况", .must⟩
theorem rule_fa1053320658_14 (e : Evidence) :
    review check_fa1053320658_14 e = .met ↔ complete check_fa1053320658_14 e :=
  met_iff check_fa1053320658_14 e
example : tests check_fa1053320658_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第十三条（节选）　从事供热经营活动应当取得供热经营许可证，并按供热经营许可证规定的范围供热。
同案两步履行核对
-/
def check_80c65d310abd_13 : Rule :=
  ⟨"从事供热经营活动应当", "取得供热经营许可证", "并", "按供热经营许可证规定的范围供热", .must⟩
theorem rule_80c65d310abd_13 (e : Evidence) :
    review check_80c65d310abd_13 e = .met ↔ complete check_80c65d310abd_13 e :=
  met_iff check_80c65d310abd_13 e
example : tests check_80c65d310abd_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第二十四条（节选）　不可移动的工业遗产应当对建筑物主要外观特征、结构形式进行整体保留，并进行必要修缮、维护。
同案两步履行核对
-/
def check_fe9b8ebaac3c_24 : Rule :=
  ⟨"不可移动的工业遗产应当", "对建筑物主要外观特征、结构形式进行整体保留", "并", "进行必要修缮、维护", .must⟩
theorem rule_fe9b8ebaac3c_24 (e : Evidence) :
    review check_fe9b8ebaac3c_24 e = .met ↔ complete check_fe9b8ebaac3c_24 e :=
  met_iff check_fe9b8ebaac3c_24 e
example : tests check_fe9b8ebaac3c_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

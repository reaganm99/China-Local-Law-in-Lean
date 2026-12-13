import Std

/-!
《芜湖市电梯安全管理条例》 · 2018年10月31日通过，2018年11月23日安徽省人大常委会批准
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
对照文本 https://law.vlaws.cn/15443/

第22条到场救援时限　电梯维保单位接到乘客被困报告后，市区应在三十分钟内到达，其他区域应在一小时内到达。

输入为从接报到到场的时长，以秒计。市区归属由外部核定。
-/

namespace LocalLaw.«安徽省».«芜湖市».«电梯安全»

/- 原文 · 第二十二条（全文）
第二十二条  电梯维护保养单位应当建立二十四小时值班制度，接到乘客被困电梯报告后，应当在规定时间内到达现场实施救援。电梯位于市区的，应当在三十分钟内到达现场；电梯位于其他区域的，应当在一小时内到达现场。
-/
def arrivesOnTime (elapsedSeconds : Nat) (inUrbanArea : Bool) : Prop :=
  elapsedSeconds ≤ (if inUrbanArea then 1800 else 3600)

theorem between_deadlines_iff_outside_urban_area (elapsedSeconds : Nat) (inUrbanArea : Bool)
    (afterUrbanDeadline : 1800 < elapsedSeconds) (withinOutsideDeadline : elapsedSeconds ≤ 3600) :
    arrivesOnTime elapsedSeconds inUrbanArea ↔ inUrbanArea = false := by
  cases inUrbanArea <;> simp [arrivesOnTime, withinOutsideDeadline] <;> omega

example : arrivesOnTime 1800 true := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 1801 true := by unfold arrivesOnTime; decide
example : arrivesOnTime 3600 false := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 3601 false := by unfold arrivesOnTime; decide

end LocalLaw.«安徽省».«芜湖市».«电梯安全»


/- 《芜湖市电梯安全管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2018-12-06，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市电梯安全管理条例».Extra3

/- 原文
第三条　本条例所称电梯，是指动力驱动，利用沿刚性导轨运行的箱体或者沿固定线路运行的梯级（踏步），进行升降或者平行运送人、货物的机电设备，包括载人（货）电梯、自动扶梯、自动人行道等，但不包括仅供单一住户使用的家用电梯。
-/

/- 电梯定义及家用电梯排除。在机电设备、动力驱动、运行方式、运输方向与运送对象均符合时纳入定义，但排除仅供单一住户使用的家用电梯。 -/
def elevator (electromechanical powered guidedCab fixedRouteSteps lifts movesHorizontally carriesPeople carriesGoods singleHouseholdHome : Bool) : Bool :=
  electromechanical && powered && (guidedCab || fixedRouteSteps) &&
    (lifts || movesHorizontally) && (carriesPeople || carriesGoods) && !singleHouseholdHome

theorem single_household_home_elevator_excluded (m p cab steps lift horiz people goods : Bool) :
    elevator m p cab steps lift horiz people goods true = false := by
  simp [elevator]

example : elevator true true false true false true true false false = true := by decide
example : elevator true true true false true false true false true = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市电梯安全管理条例».Extra3

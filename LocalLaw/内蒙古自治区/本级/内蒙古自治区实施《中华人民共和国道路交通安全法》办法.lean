import Std

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2019-05-31，施行日 2019-05-31
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国道路交通安全法》办法»

/- 原文
第四十一条　在道路上使用普通车辆牵引故障机动车，只能牵引一辆车，被牵引车辆不得拖带挂车，并且应当有驾驶人操作。
-/

/- 普通车辆在道路上牵引故障机动车。仅牵引一辆，被牵引车辆未拖带挂车，且有驾驶人操作。 -/
def meetsTowConditions (towedCount : Nat) (hasTrailer hasDriver : Bool) : Bool :=
  (towedCount == 1) && !hasTrailer && hasDriver

theorem twoVehiclesFailTowConditions (hasTrailer hasDriver : Bool) :
    meetsTowConditions 2 hasTrailer hasDriver = false := by
  rfl

example : meetsTowConditions 1 false true = true := by decide
example : meetsTowConditions 1 true true = false := by decide
example : meetsTowConditions 1 false false = false := by decide

/- 原文
第四十六条　对仅造成人员轻微伤或者双方车辆损失，事实清楚双方无争议、无交通肇事犯罪嫌疑的，公安机关交通管理部门可以适用简易程序处理。
-/

/- 公安机关交通管理部门适用交通事故简易程序。仅造成人员轻微伤或者双方车辆损失，且事实清楚、双方无争议、无交通肇事犯罪嫌疑时，可以适用简易程序。 -/
def mayUseSummaryProcedure
    (minorInjuryOnly bothVehiclesLossOnly factsClear noDispute noSuspectedCrime : Bool) : Bool :=
  (minorInjuryOnly || bothVehiclesLossOnly) && factsClear && noDispute && noSuspectedCrime

theorem suspectedCrimeBarsSummaryProcedure (injury vehicles clear undisputed : Bool) :
    mayUseSummaryProcedure injury vehicles clear undisputed false = false := by
  simp [mayUseSummaryProcedure]

example : mayUseSummaryProcedure false true true true true = true := by decide
example : mayUseSummaryProcedure true false true false true = false := by decide
example : mayUseSummaryProcedure false false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国道路交通安全法》办法»

import Std

/- 《保定市城市公共汽车客运条例》
保定市人民代表大会常务委员会 · 索引公布日 2020-12-07，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
-/

namespace LocalLaw.«河北省».«保定市».«保定市城市公共汽车客运条例»

/- 原文
第十一条　经法定审批程序，新建城市公共汽车客运设施用地的地上地下空间，可以按照市场化原则实施土地综合开发;现有城市公共汽车客运设施用地，在符合规划并且不改变用途的前提下，原土地使用者可以实施立体开发。开发收益应当专项用于城市公共汽车客运基础设施建设和弥补运营亏损。
-/

/- 第二分句，现有客运设施用地的立体开发。原土地使用者实施立体开发，须符合规划且不改变用途。 -/
def existingSiteDevelopmentAllowed (originalUser planConformant changesUse : Bool) : Bool :=
  originalUser && planConformant && !changesUse

theorem existingSiteChangeOfUseBarsDevelopment (originalUser planConformant : Bool) :
    existingSiteDevelopmentAllowed originalUser planConformant true = false := by
  cases originalUser <;> cases planConformant <;> rfl

example : existingSiteDevelopmentAllowed true true false = true := rfl
example : existingSiteDevelopmentAllowed false true false = false := rfl

/- 原文
第三十九条　公共汽车发生故障、事故或者其他原因无法正常行驶时，驾驶员和乘务员应当向乘客说明原因，并组织乘客免费转乘同线路的其他运营车辆，后续运营车辆的驾驶员和乘务员不得无故拒载或超载，并及时报告运营企业。
-/

/- 首句，车辆无法正常行驶时的告知及转乘。公共汽车不能正常行驶时，驾驶员和乘务员须说明原因，并组织免费转乘同线路的其他运营车辆。 -/
def interruptedServiceTransferComplies
    (canProceed explained arranged otherOperatingVehicle sameRoute free : Bool) : Bool :=
  canProceed || (explained && arranged && otherOperatingVehicle && sameRoute && free)

theorem interruptedServicePaidTransferInsufficient
    (explained arranged otherOperatingVehicle sameRoute : Bool) :
    interruptedServiceTransferComplies false explained arranged otherOperatingVehicle
      sameRoute false = false := by
  simp [interruptedServiceTransferComplies]

example : interruptedServiceTransferComplies false true true true true true = true := rfl
example : interruptedServiceTransferComplies false true true true false true = false := rfl

end LocalLaw.«河北省».«保定市».«保定市城市公共汽车客运条例»

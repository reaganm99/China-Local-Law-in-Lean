import Std

/- 《乌鲁木齐市城市节约用水管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 ff8080816f21a161016f2227791c026b
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市节约用水管理条例»

/- 原文
第十三条　用水单位连续三个月用水量超过月计划百分之三十以上的，市节水办应责令其限期采取节约用水措施，降低用水量，逾期未降低的，市节约用水行政管理部门责令供水企业限制供水。
第3章  节约用水
-/

/- 连续三个月超计划用水的限期措施。用水单位连续三个月用水量超过计划百分之三十以上，由市节水办责令限期采取措施；逾期未降低，再由节水行政部门责令限制供水 -/
def monthlyOveruse30 (actual plan : Nat) : Bool :=
  decide (130 * plan ≤ 100 * actual ∧ plan < actual)

def threeMonthWaterMeasures (actual₁ plan₁ actual₂ plan₂ actual₃ plan₃ : Nat) : Bool :=
  monthlyOveruse30 actual₁ plan₁ && monthlyOveruse30 actual₂ plan₂ && monthlyOveruse30 actual₃ plan₃

def restrictSupplyAfterOrder (ordered deadlineExpired reducedUsage : Bool) : Bool :=
  ordered && deadlineExpired && !reducedUsage

theorem threeWaterOveruseMonths :
    threeMonthWaterMeasures 130 100 130 100 130 100 = true ∧
    threeMonthWaterMeasures 130 100 129 100 130 100 = false := by decide

example : restrictSupplyAfterOrder true true false = true := by decide
example : restrictSupplyAfterOrder true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市节约用水管理条例»

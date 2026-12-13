import Std

/- 《邯郸市市政设施条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市市政设施条例»

/- 原文
第十六条　市政设施管理单位对其组织建设和管理的市政设施，按照市政设施的等级、数量及同期养护、维修定额，核定年度养护、维修经费，由市政设施行政主管部门报本级人民政府同意后，列入财政预算。
-/

/- 年度养护维修经费入预算。对管理单位组织建设和管理的设施，按规定核定经费后，由行政主管部门报本级人民政府并获同意，列入财政预算 -/
def maintenanceBudgetEntry (unitBuilt unitManaged assessed submitted governmentConsent : Bool) :
    Bool :=
  unitBuilt && unitManaged && assessed && submitted && governmentConsent

theorem budgetEntryRequiresGovernmentConsent (built managed assessed submitted : Bool) :
    maintenanceBudgetEntry built managed assessed submitted false = false := by
  simp [maintenanceBudgetEntry]

example : maintenanceBudgetEntry true true true true true = true := by decide
example : maintenanceBudgetEntry true true true false true = false := by decide

/- 原文
第三十八条　占用或者挖掘由市政设施行政主管部门管理的城市道路的单位和个人，应当向市政设施行政主管部门交纳城市道路占用费或者城市道路挖掘修复费。
城市道路占用费和城市道路挖掘修复费的收费标准，按照省人民政府有关部门制定的标准执行。
-/

/- 城市道路占用费与挖掘修复费的适用。依道路是否由市政设施行政主管部门管理及对应行为，判断该条下各项费用的适用 -/
def cityRoadFees (departmentManaged occupies excavates : Bool) : Bool × Bool :=
  (departmentManaged && occupies, departmentManaged && excavates)

theorem excavationAloneSelectsRestorationFee :
    cityRoadFees true false true = (false, true) := by decide

example : cityRoadFees true true false = (true, false) := by decide
example : cityRoadFees false true true = (false, false) := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市市政设施条例»

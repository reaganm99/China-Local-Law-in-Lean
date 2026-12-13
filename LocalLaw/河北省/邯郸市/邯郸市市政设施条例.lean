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


/- 《邯郸市市政设施条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市市政设施条例».Extra7

/- 原文
第七条　市政设施建设资金采取政府投资和吸收外资、社会各类资本等相结合的多元投资方式，鼓励和支持国内外企业、其他组织以及个人投资建设市政设施，参与市政设施的养护维修。
-/

/- 仅表示建设资金来源的组合。政府投资与外资或其他社会资本组合。该定义表示投资方式，不为单一投资项目设定出资比例。 -/
def diverseFunding (government foreignCapital socialCapital : Bool) : Bool :=
  government && (foreignCapital || socialCapital)

theorem public_investment_in_mix (foreignCapital socialCapital : Bool) :
    diverseFunding false foreignCapital socialCapital = false := rfl

example : diverseFunding true false true = true := rfl
example : diverseFunding true false false = false := rfl

/- 原文
第二十一条　市政设施的养护维修工程应当按照规定的期限修复竣工，施工现场应当设置明显标志和安全防护设施，保障行人和车辆交通安全，并且应当符合环境保护及污染防治的相关要求。
-/

/- 仅表示工期及环境合规部分。按照规定期限竣工并满足环境保护、污染防治要求。 -/
def maintenanceConditions (completionDay deadline : Nat) (environment pollutionControl : Bool) : Bool :=
  decide (completionDay ≤ deadline) && environment && pollutionControl

theorem late_completion_fails (day deadline : Nat) (environment pollutionControl : Bool)
    (late : deadline < day) : maintenanceConditions day deadline environment pollutionControl = false := by
  simp [maintenanceConditions, Nat.not_le_of_lt late]

example : maintenanceConditions 4 4 true true = true := by decide
example : maintenanceConditions 4 4 true false = false := by decide

/- 原文
第二十六条　在城市桥涵安全保护范围内进行基坑挖掘、打桩、地下管道顶进、爆破等施工作业的单位和个人，在施工前应当与市政设施管理单位签订市政设施保护协议，采取安全措施后，方可施工。
-/

/- 仅表示开工前签订保护协议的前提。对已经确定受本条约束的施工作业，施工前须与管理单位签订保护协议。 -/
def constructionPrerequisites (agreementSignedBeforeWork otherConditions : Bool) : Bool :=
  agreementSignedBeforeWork && otherConditions

theorem agreement_precedes_construction (otherConditions : Bool) :
    constructionPrerequisites false otherConditions = false := rfl

example : constructionPrerequisites true true = true := rfl
example : constructionPrerequisites false true = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市市政设施条例».Extra7

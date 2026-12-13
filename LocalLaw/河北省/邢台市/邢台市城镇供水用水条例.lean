import Std

/- 《邢台市城镇供水用水条例》
邢台市人民代表大会常务委员会 · 索引公布日 2020-06-12，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市城镇供水用水条例»

/- 原文
第五条　市、县级人民政府确定的城镇供水主管部门负责本辖区供水用水的监督管理工作。
发展改革、财政、规划、住建、生态环境、卫生健康、城市管理、水行政主管部门、公安、应急管理、市场监管等部门，按照各自职责，做好城镇供水用水的相关管理工作。
镇人民政府、街道办事处应当配合有关部门做好本行政区域内供水用水的组织、协调和指导工作。
-/

/- 第一款的主管部门监督管理职责。市或县级人民政府确定的主管部门负责本辖区供水用水监督管理 -/
inductive DesignatingGovernment where
  | municipal | countyLevel | other

def hasSupervisoryResponsibility (designator : DesignatingGovernment)
    (withinJurisdiction : Bool) : Bool :=
  match designator with
  | .municipal | .countyLevel => withinJurisdiction
  | .other => false

theorem outside_jurisdiction_excluded (designator : DesignatingGovernment) :
    hasSupervisoryResponsibility designator false = false := by
  cases designator <;> rfl

example : hasSupervisoryResponsibility .countyLevel true = true := by decide
example : hasSupervisoryResponsibility .other true = false := by decide

/- 原文
第十四条　新建、改建、扩建项目应当根据需要同时配套建设相应规模的城镇公共供水设施。
建设工程配套建设的供水设施应当与主体工程同步设计、同步施工、同步验收交付使用。
-/

/- 第二款的配套设施建设同步要求。配套供水设施应当与主体工程同步设计、施工和验收交付使用 -/
def synchronizedWaterFacility (design construction acceptanceAndDelivery : Prop) : Prop :=
  design ∧ construction ∧ acceptanceAndDelivery

theorem no_compliance_without_synchronized_construction
    {design construction acceptanceAndDelivery : Prop} (missing : ¬ construction) :
    ¬ synchronizedWaterFacility design construction acceptanceAndDelivery := by
  intro compliant
  exact missing compliant.2.1

example : synchronizedWaterFacility True True True := by
  unfold synchronizedWaterFacility
  decide

example : ¬ synchronizedWaterFacility True False True := by
  unfold synchronizedWaterFacility
  decide

end LocalLaw.«河北省».«邢台市».«邢台市城镇供水用水条例»


/- 《邢台市城镇供水用水条例》
邢台市人民代表大会常务委员会 · 索引公布日 2020-06-12，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市城镇供水用水条例».Extra10

/- 原文
第十条　新建、改建、扩建的城镇公共供水设施，在投入使用或者与城镇公共供水管网系统连接通水前，应当清洗、消毒，水质经具有资质的机构检测合格后，方可投入使用。
-/

/- 新改扩建供水设施投入使用条件。投用或接通公共管网前完成法定准备，水质经有资质机构检测合格后才能投入使用 -/
def utilityWaterTestingGate (newRenovatedOrExpanded publicSupplyFacility statutoryPreparationsComplete qualifiedTester waterQualityPassed : Bool) : Bool :=
  newRenovatedOrExpanded && publicSupplyFacility && statutoryPreparationsComplete && qualifiedTester && waterQualityPassed

theorem utilityWaterTestingGateBoundary :
    utilityWaterTestingGate true true true true true = true ∧ utilityWaterTestingGate true true true true false = false := by decide

example : utilityWaterTestingGate true true true true true = true := by decide
example : utilityWaterTestingGate true true true true false = false := by decide

/- 原文
第三十四条　二次供水是指将城镇公共供水和自建设施供水的生活饮用水，经贮存、加压或者通过水处理设备采用过滤、吸附、软化、消毒等措施再处理后，由管道输送给用户的供水方式。
-/

/- 二次供水的法定定义。城镇公共供水或自建设施供水的生活饮用水再处理后由管道输送给用户 -/
def secondarySupplyScope (potableWater publicSupply selfBuiltSupply processedAgain pipedToUser : Bool) : Bool :=
  potableWater && (publicSupply || selfBuiltSupply) && processedAgain && pipedToUser

theorem secondarySupplyScopeBoundary :
    secondarySupplyScope true true true true true = true ∧ secondarySupplyScope true true true true false = false := by decide

example : secondarySupplyScope true true true true true = true := by decide
example : secondarySupplyScope true true true true false = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市城镇供水用水条例».Extra10

import Std

/- 《达州市城市公共汽车客运条例》
达州市人民代表大会常务委员会 · 索引公布日 2017-10-12，施行日 2017-11-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
-/

namespace LocalLaw.«四川省».«达州市».«达州市城市公共汽车客运条例»

/- 原文
第十五条　城市公共汽车站台（点）遵循同站同名原则统一命名，一般以所在道路、传统地名、公共设施、旅游景点、标志性建筑物或者与人民生活密切相关的其他公共设施的标准名称命名。
-/

/- 同一站台（点）统一命名。同一站台（点）的不同命名记录应使用同一名称。 -/
def sameStopNaming (sameStop : Bool) (first second : String) : Bool :=
  !sameStop || first == second
theorem consistent_stop_names_comply : sameStopNaming true "人民路" "人民路" = true := by decide
example : sameStopNaming false "人民路" "火车站" = true := by decide
example : sameStopNaming true "人民路" "火车站" = false := by decide

/- 原文
第二十条　申请特许经营权的企业应有与线路运营规模相适应的车辆（或者车辆购置资金）、设备、设施和运营资金，有与运营业务相适应的驾驶人员、管理人员和其他专业人员，有健全的安全、运营、服务管理等制度。
-/

/- 特许经营申请的车辆资源。与运营规模相适应的车辆或车辆购置资金可满足该项资源条件。 -/
def franchiseFleetResources (fleetSized purchaseFundSized : Bool) : Bool :=
  fleetSized || purchaseFundSized
theorem fleet_or_purchase_funding_required :
    franchiseFleetResources false false = false := rfl
example : franchiseFleetResources false true = true := rfl
example : franchiseFleetResources false false = false := rfl

/- 原文
第三十四条　运营企业是城市公共汽车客运安全生产的责任主体，应当履行下列安全生产职责：
（一）健全安全生产管理机构，安排安全生产专项资金，制定安全生产规章制度和操作规程，按照规定配备专职安全生产管理人员；
（二）建立和完善安全生产责任体系，落实全员岗位安全责任制；
（三）构建安全风险分级管控和隐患排查治理双重预防机制，定期组织安全隐患排查治理，确保运营车辆及附属设备状况良好；
（四）对从业人员进行安全生产教育、培训和考核，并建档备查；
（五）配备符合要求的安保人员和相应设备设施，加强安全检查和保卫工作；
（六）制定城市公共汽车客运安全生产突发事件应急预案，定期组织演练，发生安全生产事故，及时采取应急处置措施，并向事件发生地县级人民政府及其有关主管部门报告，配合有关部门依法调查处理；
（七）依法应当履行的其他安全生产职责。
-/

/- 从业人员培训档案。企业对从业人员进行教育、培训和考核并建档备查。 -/
def personnelTrainingCompliance (education training assessment archived : Bool) : Bool :=
  education && training && assessment && archived
theorem training_compliance_requires_records (archived : Bool) :
    personnelTrainingCompliance true true true archived = archived := by
  cases archived <;> rfl
example : personnelTrainingCompliance true true true true = true := rfl
example : personnelTrainingCompliance true true true false = false := rfl

/- 原文
第三十七条　乘客应当遵守下列规定：
（一）遵守乘车秩序，在站点区域内文明有序乘车；
（二）不得携带爆炸性、毒害性、放射性、腐蚀性物质，传染病病原体等危险物品或者国家规定的管制器具乘车；
（三）不得携带犬、猫等动物乘车，但携带有证明文件并且采取了保护措施的导盲犬除外；
（四）不得在城市公共汽车客运车辆或者场站内饮酒、吸烟、乞讨、卖艺或者乱扔废弃物等；
（五）不得损坏车内设备，不得妨碍车辆行驶、停靠等运营秩序，不得实施危及他人安全的行为；
（六）对运营企业履行安全生产职责予以配合。
乘客违反本条前款规定，经劝阻拒不改正的，驾驶员、乘务员有权拒绝为其提供运营服务。影响车辆正常运营的，报告公安机关依法处理。
-/

/- 劝阻后的拒绝运营服务。乘客违反本条前款且经劝阻拒不改正时，驾驶员、乘务员有权拒绝服务。 -/
def mayRefuseRide (violation advised corrected : Bool) : Bool :=
  violation && advised && !corrected
theorem correction_blocks_refusal (violation advised : Bool) :
    mayRefuseRide violation advised true = false := by
  cases violation <;> cases advised <;> rfl
example : mayRefuseRide true true false = true := rfl
example : mayRefuseRide true false false = false := rfl

/- 原文
第四十八条　经相关城市人民政府协商开通的毗邻城市间公共汽车客运，参照适用本条例。
-/

/- 毗邻城市间公共汽车客运。毗邻城市间公共汽车客运经相关城市人民政府协商开通的，参照适用本条例。 -/
def intercityReferenceApplies (neighboringIntercityBus negotiatedOpening : Bool) : Bool :=
  neighboringIntercityBus && negotiatedOpening
theorem agreement_required_for_reference_application (neighboring : Bool) :
    intercityReferenceApplies neighboring false = false := by
  cases neighboring <;> rfl
example : intercityReferenceApplies true true = true := rfl
example : intercityReferenceApplies false true = false := rfl

end LocalLaw.«四川省».«达州市».«达州市城市公共汽车客运条例»

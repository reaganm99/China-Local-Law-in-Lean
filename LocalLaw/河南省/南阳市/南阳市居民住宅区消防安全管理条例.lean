import Std

/- 《南阳市居民住宅区消防安全管理条例》
南阳市人民代表大会常务委员会 · 索引公布日 2021-11-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市居民住宅区消防安全管理条例»

/- 原文
第三条　居民住宅区消防安全管理贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、居民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络，增强居民住宅区的火灾防控能力。
-/

/- 管理机制。管理实行消防安全责任制，建立健全社会化消防工作网络。 -/
def fireManagementMechanisms (responsibilitySystem socialNetwork : Bool) : Bool :=
  responsibilitySystem && socialNetwork

theorem fireManagementMechanismsCases : fireManagementMechanisms true true = true ∧ fireManagementMechanisms true false = false := by decide

example : fireManagementMechanisms true true = true := by decide
example : fireManagementMechanisms true false = false := by decide

/- 原文
第八条　任何单位和个人都有依法维护消防安全、保护消防设施、预防火灾、报告火警的义务，有权对危害消防安全的行为进行制止和举报。
-/

/- 举报权。单位或个人有权举报危害消防安全的行为。 -/
def canReportFireHazard (unitReporter individualReporter fireHazard : Bool) : Bool :=
  (unitReporter || individualReporter) && fireHazard

theorem canReportFireHazardCases : canReportFireHazard false true true = true ∧ canReportFireHazard false true false = false := by decide

example : canReportFireHazard false true true = true := by decide
example : canReportFireHazard false true false = false := by decide

/- 原文
第十五条　公安机关应当履行下列职责：
（一）负责查处消防救援机构依法移送的消防安全违法行为；
（二）协助开展火灾扑救和应急救援行动中消防车辆及其他救援车辆的通行、停靠等保障工作；
（三）负责火灾扑救和应急救援现场及周边道路的交通管制、指挥、疏导工作。
公安派出所应当履行下列职责：
（一）开展消防安全宣传教育，指导、督促村（居）民委员会、物业服务人等有关单位和个人落实消防安全措施；
（二）开展日常消防监督检查，按照有关规定处理消防安全违法行为；
（三）协助消防救援机构开展火灾扑救、应急救援和火灾事故调查；
（四）法律、法规规定的其他职责。
-/

/- 公安机关移送查处。公安机关查处消防救援机构依法移送的消防安全违法行为。 -/
def investigateReferredViolation (lawfulFireRescueReferral fireViolation : Bool) : Bool :=
  lawfulFireRescueReferral && fireViolation

theorem investigateReferredViolationCases : investigateReferredViolation true true = true ∧ investigateReferredViolation false true = false := by decide

example : investigateReferredViolation true true = true := by decide
example : investigateReferredViolation false true = false := by decide

/- 原文
第十七条　物业服务人承接物业项目，应当与建设单位或者负有交接义务的物业管理单位按照相关规定和约定共同查验共用消防设施的设置以及完好状况，及时将查验结果书面报送住房城乡建设部门，并告知业主委员会或者全体业主。
-/

/- 承接查验程序。物业承接中共同查验、及时向住建部门书面报送结果并告知业委会或全体业主。 -/
def handoverProcedureCompleted (jointInspection timelyWrittenSubmission ownerNotification : Bool) : Bool :=
  jointInspection && timelyWrittenSubmission && ownerNotification

theorem handoverProcedureCompletedCases : handoverProcedureCompleted true true true = true ∧ handoverProcedureCompleted true false true = false := by decide

example : handoverProcedureCompleted true true true = true := by decide
example : handoverProcedureCompleted true false true = false := by decide

/- 原文
第十八条　居民住宅区的物业服务人应当在管理区域内履行下列消防安全责任：
（一）制定消防安全制度，确定消防安全管理人，对物业服务人员进行消防安全培训；
（二）开展消防安全巡查，进行初起火灾扑救，对高层住宅建筑进行每日防火巡查，并做好记录；
（三）按照规定每月至少进行一次防火检查，及时发现和消除火灾隐患，并做好记录；
（四）对共用消防设施、器材和消防标志定期进行检测、维护保养，确保其完好有效，并做好记录；
（五）制定灭火和应急疏散预案，定期开展消防演练；
（六）按照规定在物业管理区域显著位置定期公示消防安全管理相关信息，设置消防知识宣传设施，开展消防安全宣传教育，定期向业主委员会和业主、物业使用人通报消防安全情况、提示消防安全风险；
（七）高层住宅建筑的物业服务人应当按照规定建立微型消防站，配备必要的消防器材；
（八）督促业主、物业使用人履行消防安全义务，对业主、物业使用人违反消防安全管理规定的行为予以劝阻、制止，不听劝阻、制止的，及时向乡镇人民政府、街道办事处和负有消防安全监督管理职责的部门或者机构报告；
（九）法律、法规规定的其他责任。
-/

/- 月度防火检查和记录。每月至少检查一次并做好记录。 -/
def monthlyInspectionRecorded (inspections : Nat) (hasRecord : Bool) : Bool :=
  decide (1 ≤ inspections) && hasRecord

theorem monthlyInspectionBoundary :
    monthlyInspectionRecorded 1 true = true ∧
    monthlyInspectionRecorded 0 true = false := by decide

example : monthlyInspectionRecorded 1 true = true := by decide
example : monthlyInspectionRecorded 0 true = false := by decide

/- 原文
第二十一条　市、县（市、区）人民政府应当将公共消防设施与其他公共基础设施统一规划、统一设计、同步建设，做好消防救援站、市政消火栓、消防取水设施、智慧消防系统等公共消防设施及消防装备的规划、建设工作。
-/

/- 公共基础设施建设协调。政府应将公共消防设施与其他公共基础设施统一规划、统一设计、同步建设。 -/
def coordinatesPublicConstruction (jointPlanning jointDesign simultaneousConstruction : Bool) : Bool :=
  jointPlanning && jointDesign && simultaneousConstruction

theorem coordinatesPublicConstructionCases : coordinatesPublicConstruction true true true = true ∧ coordinatesPublicConstruction true true false = false := by decide

example : coordinatesPublicConstruction true true true = true := by decide
example : coordinatesPublicConstruction true true false = false := by decide

/- 原文
第二十二条　居民住宅区应当按照规定配置消防设施和器材，并保障其正常使用。
高层住宅建筑应当在公共区域的显著位置摆放灭火器材，按照规定配置自救呼吸器、逃生绳、救援哨、疏散用手电筒等疏散逃生器材。
-/

/- 普通配置义务。居民住宅区应按规定配置消防设施和器材并保障其正常使用。 -/
def generalEquipmentCompliance (lawfulProvision normalUseSecured : Bool) : Bool :=
  lawfulProvision && normalUseSecured

theorem generalEquipmentComplianceCases : generalEquipmentCompliance true true = true ∧ generalEquipmentCompliance true false = false := by decide

example : generalEquipmentCompliance true true = true := by decide
example : generalEquipmentCompliance true false = false := by decide

/- 原文
第二十七条　生产、储存、经营易燃易爆危险品的场所不得设置在居民住宅区，并应当与居民住宅区保持安全距离。
生产、储存、经营其他物品的场所与居住场所设置在同一建筑内的，应当按照消防技术标准和消防安全管理规定，采取防火分隔措施，设置报警、灭火和疏散等设施，加强用火、用电、用气等方面的管理。
-/

/- 居民住宅区选址限制。生产、储存、经营易燃易爆危险品的场所不得设置在居民住宅区。 -/
def residentialSitingProhibited (coveredHazardousGoodsSite inResidentialArea : Bool) : Bool :=
  coveredHazardousGoodsSite && inResidentialArea

theorem residentialSitingProhibitedCases : residentialSitingProhibited true true = true ∧ residentialSitingProhibited true false = false := by decide

example : residentialSitingProhibited true true = true := by decide
example : residentialSitingProhibited true false = false := by decide

/- 原文
第二十八条　按照规定住宅小区应当设置消防控制室的，物业服务人应当按照规定实行二十四小时专人值班制度，每班不应少于二名值班人员。
消防控制室值班操作人员应当依法取得相应等级的消防行业特有工种职业资格证书，熟练掌握火警处置程序和要求，按照有关规定检查自动消防设施、联动控制设备运行情况，确保其处于正常工作状态。
-/

/- 值班资格。值班操作人员须依法取得相应等级的消防行业特有工种职业资格证书。 -/
def hasRequiredDutyCredential (lawfullyCertified matchingGrade : Bool) : Bool :=
  lawfullyCertified && matchingGrade

theorem hasRequiredDutyCredentialCases : hasRequiredDutyCredential true true = true ∧ hasRequiredDutyCredential true false = false := by decide

example : hasRequiredDutyCredential true true = true := by decide
example : hasRequiredDutyCredential true false = false := by decide

/- 原文
第三十条　住宅局部改造或者内部装修，应当符合消防技术标准和消防安全管理规定，不得影响其他区域消防设施的使用，并事先告知物业服务人。
-/

/- 改造装修事先告知。住宅局部改造或者内部装修须事先告知物业服务人。 -/
def renovationNoticeSatisfied (coveredRenovation priorNotice : Bool) : Bool :=
  coveredRenovation && priorNotice

theorem renovationNoticeSatisfiedCases : renovationNoticeSatisfied true true = true ∧ renovationNoticeSatisfied true false = false := by decide

example : renovationNoticeSatisfied true true = true := by decide
example : renovationNoticeSatisfied true false = false := by decide

/- 原文
第三十三条　任何单位和个人不得在居民住宅区实施下列行为：
(一）遮挡、覆盖疏散指示标志，占用、堵塞、封闭疏散通道、安全出口、消防车通道；
(二）占用、堵塞、封闭消防车登高作业场地，在消防车通道上方、登高作业面设置妨碍消防车作业的障碍物；
（三）在建筑的公共走道、楼梯间、门厅、安全出口及居住场所内停放电动车或者对其充电；
（四）损坏、挪用或者擅自拆除、停用消防设施、器材；
（五）埋压、圈占、遮挡消火栓或者占用防火间距；
（六）妨碍防火门、防火卷帘的正常使用，或者拆除防火门、防火卷帘；
（七）侵占、损坏建筑共用部位、共用设施设备影响消防安全；
（八）损坏建筑内楼层间电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物；
（九）违反燃气安全使用规定，擅自安装、改装、拆除燃气设备和用具；
（十）违反规定进行电焊、气焊、气割作业；
（十一）违反消防安全管理规定对建筑物外立面进行装修、装饰，影响建筑防火、防烟性能和灭火救援；
（十二）在人员密集场所的窗户、阳台安装影响逃生和灭火救援的防盗网、户外广告、大型显示器等障碍物；
（十三）擅自改变住宅用途，用于餐饮、生产加工储存、歌舞娱乐、校外培训等经营活动。
（十四）其他影响消防安全的行为。
-/

/- 禁止擅自改变住宅用途经营。禁止在居民住宅区擅自改变住宅用途从事所列经营活动。 -/
def prohibitedResidentialBusinessConversion (unauthorizedConversion coveredBusiness inResidentialArea : Bool) : Bool :=
  unauthorizedConversion && coveredBusiness && inResidentialArea

theorem prohibitedResidentialBusinessConversionCases : prohibitedResidentialBusinessConversion true true true = true ∧ prohibitedResidentialBusinessConversion false true true = false := by decide

example : prohibitedResidentialBusinessConversion true true true = true := by decide
example : prohibitedResidentialBusinessConversion false true true = false := by decide

/- 原文
第四十一条　城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管委会根据市人民政府的授权，依据本条例做好本辖区居民住宅区消防安全管理工作。
-/

/- 管委会管理授权。所列管委会依据市人民政府的授权在辖区开展管理。 -/
def committeeManagementAuthorized (cityAuthorization inJurisdiction : Bool) : Bool :=
  cityAuthorization && inJurisdiction

theorem committeeManagementAuthorizedCases : committeeManagementAuthorized true true = true ∧ committeeManagementAuthorized false true = false := by decide

example : committeeManagementAuthorized true true = true := by decide
example : committeeManagementAuthorized false true = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市居民住宅区消防安全管理条例»

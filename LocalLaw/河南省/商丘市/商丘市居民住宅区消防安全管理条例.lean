import Std

/- 《商丘市居民住宅区消防安全管理条例》
商丘市人民代表大会常务委员会 · 索引公布日 2022-08-22，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市居民住宅区消防安全管理条例»

/- 原文
第五条　市、县（市）、区人民政府应急管理部门对本行政区域内居民住宅区的消防工作实施监督管理，并由本级人民政府消防救援机构负责实施。
教育体育、公安、民政、自然资源和规划、住房城乡建设、城市管理、农业农村、市场监管、政务服务和大数据管理等有关部门，按照法律、法规的规定以及消防安全责任制的要求做好居民住宅区的消防安全管理工作。
-/

/- 居民住宅区消防工作的部门分工。应急管理部门监督管理本辖区内居民住宅区消防工作，本级消防救援机构负责实施。有关部门依法律法规和消防安全责任制做好管理。 -/
inductive ResidentialFireAgency where
  | emergencyDepartment | rescueBody | otherDepartment

def designatedImplementation (agency : ResidentialFireAgency) (sameLevel : Bool) : Bool :=
  match agency with
  | .rescueBody => sameLevel
  | _ => false

theorem differentLevelNotDesignated (agency : ResidentialFireAgency) :
    designatedImplementation agency false = false := by cases agency <;> rfl

example : designatedImplementation .rescueBody true = true := rfl
example : designatedImplementation .emergencyDepartment true = false := rfl

/- 原文
第十一条　村（居）民委员会应当履行下列职责：
（一）确定消防安全管理人，组织制定防火安全公约，开展防火宣传教育、防火安全检查巡查、消防演练和初起火灾扑救等工作；
（二）根据需要，建立志愿消防队、微型消防站，配备必要的消防器材；
（三）协助消防救援机构及有关部门进行火灾扑救、火灾现场保护和火灾事故处理；
（四）对孤寡老人、残疾人、智障人、瘫痪病人等行动不便人员登记造册，帮助排查住所火灾隐患；
（五）在农业收获季节、重大节假日、农村庙会，以及各种集会期间，对居民集中居住区域开展有针对性的消防宣传教育，增加消防安全检查频率，及时发现和消除火灾隐患。
（六）法律、法规规定的其他职责。
-/

/- 村居委员会消防管理的组织职责。村居委员会应确定管理人并组织制定防火安全公约；消防组织与器材配置根据需要确定。本模型限组织职责。 -/
def committeeOrganization (manager agreement additionalResourcesNeeded resourcesArranged : Bool) : Bool :=
  manager && agreement && (!additionalResourcesNeeded || resourcesArranged)

theorem managerStillRequired (agreement needed arranged : Bool) :
    committeeOrganization false agreement needed arranged = false := rfl

example : committeeOrganization true true false false = true := rfl
example : committeeOrganization true true true false = false := rfl

/- 原文
第十四条　居民住宅区的业主大会、业主委员会应当履行下列消防安全责任:
（一）督促业主、物业使用人遵守消防安全管理规定，落实管理规约和物业服务合同约定的消防安全事项；
（二）监督和支持物业服务企业落实消防安全防范服务事项；
（三）配合乡镇人民政府、街道办事处和负有消防安全监督管理职责的部门、村（居）民委员会、物业服务企业依法履行消防安全管理职责；
（四）法律、法规规定的其他消防安全责任。
-/

/- 住宅区业主大会和业主委员会消防责任。列出对业主及使用人的督促、对物业服务企业的监督与支持，以及与相关主体依法配合的责任。 -/
def ownersBodyDuties (urgeCompliance superviseProvider supportProvider cooperate : Bool) : Bool :=
  urgeCompliance && superviseProvider && supportProvider && cooperate

theorem propertyServiceSupportRequired (cooperate : Bool) :
    ownersBodyDuties true true false cooperate = false := rfl

example : ownersBodyDuties true true true true = true := rfl
example : ownersBodyDuties false true true true = false := rfl

/- 原文
第二十六条　任何单位和个人不得在居民住宅区内实施下列行为：
（一）占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高作业场地等；
（二）损坏、挪用、埋压或者擅自拆除、停用消防设施、器材；
（三）遮挡、覆盖消防警示、指示标志；
（四）在居住建筑物的公共走道、楼梯间、门厅内存放电动非机动车或者为电动非机动车充电，或者在室内为电动非机动车充电；
（五）损坏电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物；
（六）在架空层、设备层、避难层、地下车库堆放杂物等影响消防安全；
（七）违反有关消防技术标准和管理规定进行电焊、气焊、气割等作业或者对建筑物外立面进行装修、装饰；
（八）违法设置经营性场所、库房或者住宿与生产、储存、经营合用场所；
（九）生产、储存、经营易燃易爆危险品；
（十）违反燃气、电器安全使用规定，安装、改装、使用、拆除燃气、电器设备和用具；
（十一）其他影响消防安全的行为。
-/

/- 住宅区电动非机动车存放和充电规则。本模型覆盖第四项。公共走道、楼梯间、门厅禁止存放电动非机动车，公共走道、楼梯间、门厅和其他室内区域禁止为其充电。 -/
inductive ResidentialBikeLocation where
  | commonCorridor | stairwell | lobby | otherIndoor | otherOutdoor

def prohibitedBikeUse (location : ResidentialBikeLocation) (charging : Bool) : Bool :=
  match location with
  | .commonCorridor | .stairwell | .lobby => true
  | .otherIndoor => charging
  | .otherOutdoor => false

theorem indoorChargingProhibited : prohibitedBikeUse .otherIndoor true = true := rfl

example : prohibitedBikeUse .lobby false = true := rfl
example : prohibitedBikeUse .otherIndoor false = false := rfl

end LocalLaw.«河南省».«商丘市».«商丘市居民住宅区消防安全管理条例»

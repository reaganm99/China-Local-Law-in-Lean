import Std

/- 《汕尾市居住出租房屋安全管理条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2020-12-08，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市居住出租房屋安全管理条例»

/- 原文
第五条　公安机关负责居住出租房屋安全管理服务的综合协调、组织、指导、督促工作，具体履行以下职责：
（一）完善租赁房屋信息管理网络系统，采集、查核租赁房屋信息；
（二）健全租赁房屋信息登记制度等管理制度；
（三）建立治安状况通报制度和租赁房屋治安违法行为举报制度, 接受并处理对出租房屋治安违法行为的投诉举报；
（四）指导、督促出租人和承租人做好安全防范措施，督促其依法报送租赁房屋信息；
（五）指导乡镇、街道和行政主管部门开展租赁房屋治安管理服务工作，培训机构工作人员；
（六）对出租房屋进行日常巡查，定期走访并进行治安安全检查，组织开展治安宣传教育；
（七）居住出租房屋其他治安管理服务工作。
-/

/- 第（三）项投诉举报管理。公安机关建立治安状况通报与违法举报制度，并接受和处理投诉举报。 -/
def rentalComplaintAdministration (hasStatusNotice hasReportingSystem acceptsReports processesReports : Bool) : Bool :=
  hasStatusNotice && hasReportingSystem && acceptsReports && processesReports

theorem rentalComplaintAdministration_requirements (hasStatusNotice hasReportingSystem acceptsReports processesReports : Bool) :
    rentalComplaintAdministration hasStatusNotice hasReportingSystem acceptsReports processesReports = true ↔ (hasStatusNotice && hasReportingSystem && acceptsReports && processesReports) = true := Iff.rfl

example : rentalComplaintAdministration true true true true = true := by decide
example : rentalComplaintAdministration true true true false = false := by decide

/- 原文
第六条　消防救援机构负责居住出租房屋消防安全综合监督管理工作，具体履行以下职责：
（一）建立完善居住出租房屋火灾防范工作指引；
（二）指导乡镇、街道落实居住出租房屋消防安全管理责任、开展居住出租房屋消防安全检查和落实消防安全投诉举报查处；
（三）指导乡镇、街道和行政主管部门开展居住出租房屋消防安全宣传与消防安全培训，开展居住出租房屋火灾警示教育；
（四）居住出租房屋其他消防安全管理工作。
-/

/- 消防行政职责。消防救援机构建立工作指引并指导镇街落实责任、开展检查、处理投诉举报和组织宣传培训。 -/
def fireSafetyAdministration (hasGuidance directsLocalResponsibility directsInspections directsComplaintHandling directsEducationAndTraining : Bool) : Bool :=
  hasGuidance && directsLocalResponsibility && directsInspections && directsComplaintHandling && directsEducationAndTraining

theorem fireSafetyAdministration_requirements (hasGuidance directsLocalResponsibility directsInspections directsComplaintHandling directsEducationAndTraining : Bool) :
    fireSafetyAdministration hasGuidance directsLocalResponsibility directsInspections directsComplaintHandling directsEducationAndTraining = true ↔ (hasGuidance && directsLocalResponsibility && directsInspections && directsComplaintHandling && directsEducationAndTraining) = true := Iff.rfl

example : fireSafetyAdministration true true true true true = true := by decide
example : fireSafetyAdministration true true true true false = false := by decide

/- 原文
第七条　住房和城乡建设(房地产)管理部门负责居住出租房屋租赁的监督管理工作，具体履行以下职责：
（一）指导、督促出租人、承租人做好居住出租房屋建筑安全防范措施；
（二）负责物业服务企业、房地产中介服务机构、燃气经营企业的监督管理工作；
（三）负责城镇居住出租房屋租赁登记备案，会同公安、消防、市场监督管理部门督促房屋租赁合同当事人使用统一格式的房屋租赁合同示范文本；
（四）居住出租房屋其他租赁管理工作。
-/

/- 第（三）项租赁备案及示范文本。城镇居住出租房屋由住建部门负责租赁登记备案，并会同有关部门督促合同当事人使用示范文本。 -/
def urbanRentalAdministration (urbanHome filesLease coordinatesModelContract : Bool) : Bool :=
  !urbanHome || (filesLease && coordinatesModelContract)

theorem urbanRentalAdministration_requirements (urbanHome filesLease coordinatesModelContract : Bool) :
    urbanRentalAdministration urbanHome filesLease coordinatesModelContract = true ↔ (!urbanHome || (filesLease && coordinatesModelContract)) = true := Iff.rfl

example : urbanRentalAdministration true true true = true := by decide
example : urbanRentalAdministration true true false = false := by decide

/- 原文
第九条　镇人民政府、街道办事处应当按属地管理履行以下职责：
（一）建立、健全居住出租房屋安全管理工作机制，落实网格化管理措施；
（二）对居住出租房屋以及出租人、承租人等信息进行动态核查，实时掌握本辖区内居住出租房屋以及出租人、承租人等基础数据；
（三）组织开展居住出租房屋安全检查；
（四）督促消除居住出租房屋安全隐患；
（五）对违反居住出租房屋安全管理相关规定的行为及时通报有关部门依法处理；
（六）开展居住出租房屋安全应急演练及宣传教育；
（七）法律法规规定的其他职责。
-/

/- 第（一）、（二）、（五）项属地管理。镇街建立健全管理机制、落实网格管理、动态核查并实时掌握基础数据，及时将违规行为通报有关部门。 -/
def localRentalAdministration (hasManagementMechanism appliesGridManagement checksDynamically keepsCurrentData notifiesDepartments : Bool) : Bool :=
  hasManagementMechanism && appliesGridManagement && checksDynamically && keepsCurrentData && notifiesDepartments

theorem localRentalAdministration_requirements (hasManagementMechanism appliesGridManagement checksDynamically keepsCurrentData notifiesDepartments : Bool) :
    localRentalAdministration hasManagementMechanism appliesGridManagement checksDynamically keepsCurrentData notifiesDepartments = true ↔ (hasManagementMechanism && appliesGridManagement && checksDynamically && keepsCurrentData && notifiesDepartments) = true := Iff.rfl

example : localRentalAdministration true true true true true = true := by decide
example : localRentalAdministration true true true true false = false := by decide

/- 原文
第十条　村民委员会、居民委员会协助做好居住出租房屋安全管理条例，履行以下职责：
（一）按照要求协助建立居住出租房屋信息化服务管理系统，并落实专人负责；
（二）协助做好本村、社区居住出租房屋信息采集、登记工作；
（三）协助有关部门和镇人民政府、街道办事处进行居住出租房屋安全检查，及时报告安全隐患；
（四）法律法规规定的其他职责。
鼓励村民委员会、居民委员会组织村民会议、居民会议，将居住出租房屋安全使用要求纳入村规民约、居民公约。
-/

/- 第（一）至（三）项村居协助。协助建立信息系统并落实专人，协助收集登记信息及检查，及时报告隐患。 -/
def villageRentalAssistance (helpsBuildSystem assignsStaff helpsCollectAndRegister assistsInspections reportsHazards : Bool) : Bool :=
  helpsBuildSystem && assignsStaff && helpsCollectAndRegister && assistsInspections && reportsHazards

theorem villageRentalAssistance_requirements (helpsBuildSystem assignsStaff helpsCollectAndRegister assistsInspections reportsHazards : Bool) :
    villageRentalAssistance helpsBuildSystem assignsStaff helpsCollectAndRegister assistsInspections reportsHazards = true ↔ (helpsBuildSystem && assignsStaff && helpsCollectAndRegister && assistsInspections && reportsHazards) = true := Iff.rfl

example : villageRentalAssistance true true true true true = true := by decide
example : villageRentalAssistance true true true true false = false := by decide

/- 原文
第十四条　居住出租房屋实行信息登记管理制度，公安机关应当积极开展出租房屋信息采集登记。
出租房屋的，应当向公安机关报送以下信息：
（一）出租人的姓名、身份证件的种类和号码、联系方式；
（二）承租人、共同居住人的姓名、身份证件的种类和号码、联系方式；
（三）出租房屋详细地址、出租用途和租期。
-/

/- 第二款房屋出租信息报送。报送出租人、承租人及共同居住人各自的姓名、证件种类和号码及联系方式、房屋详细地址、出租用途和租期。 -/
def rentalReportComplete (landlordIdentityAndContact tenantIdentityAndContact occupantsIdentityAndContact detailedAddress rentalPurpose term : Bool) : Bool :=
  landlordIdentityAndContact && tenantIdentityAndContact && occupantsIdentityAndContact && detailedAddress && rentalPurpose && term

theorem rentalReportComplete_requirements (landlordIdentityAndContact tenantIdentityAndContact occupantsIdentityAndContact detailedAddress rentalPurpose term : Bool) :
    rentalReportComplete landlordIdentityAndContact tenantIdentityAndContact occupantsIdentityAndContact detailedAddress rentalPurpose term = true ↔ (landlordIdentityAndContact && tenantIdentityAndContact && occupantsIdentityAndContact && detailedAddress && rentalPurpose && term) = true := Iff.rfl

example : rentalReportComplete true true true true true true = true := by decide
example : rentalReportComplete true true true true true false = false := by decide

/- 原文
第十七条　公安机关应当建立完善以下出租房屋信息报送途径：
（一）出租房屋所在地公安派出所；
（二）电话、传真、微信等；
（三）自助申报系统等。
-/

/- 报送途径建设。公安机关应当建立完善属地派出所、电话等联系渠道及自助申报系统等报送途径。 -/
def rentalReportingChannels (localPoliceStation contactChannels selfServiceChannel : Bool) : Bool :=
  localPoliceStation && contactChannels && selfServiceChannel

theorem rentalReportingChannels_requirements (localPoliceStation contactChannels selfServiceChannel : Bool) :
    rentalReportingChannels localPoliceStation contactChannels selfServiceChannel = true ↔ (localPoliceStation && contactChannels && selfServiceChannel) = true := Iff.rfl

example : rentalReportingChannels true true true = true := by decide
example : rentalReportingChannels true true false = false := by decide

/- 原文
第二十七条　居住出租房屋内禁止以下行为：
（一）制造、贩卖、非法持有、吸食、注射毒品或者容留他人吸食、注射毒品等涉嫌毒品违法犯罪行为；
（二）卖淫、嫖宿、赌博、传播淫秽物品等违法犯罪行为；
（三）生产、储存、经营爆炸性、毒害性、放射性、腐蚀性等危险品或者假冒伪劣商品等违法犯罪行为；
（四）私藏枪支、弹药或者弩、匕首等国家规定的管制器具；
（五）在不符合消防安全要求的居住出租房屋内停放电动车或者为电动车充电；
（六）占用、堵塞、封闭、锁闭疏散楼梯、疏散通道、疏散平台、安全出口，在疏散楼梯、疏散通道、疏散平台、安全出口停放电动车或者为电动车充电等妨碍安全疏散行为；
（七）损坏、挪用或者擅自拆除、停用消防设施和器材；
（八）危害供电、用电安全，扰乱供电、用电秩序；
（九）法律法规禁止的其他情形。
-/

/- 第（五）项电动车消防要求。在不符合消防安全要求的居住出租房屋停放电动车或者为其充电属于禁止行为。 -/
def unsafeRentalElectricVehicleProhibited (rentalHome meetsFireSafety parksElectricVehicle chargesElectricVehicle : Bool) : Bool :=
  rentalHome && !meetsFireSafety && (parksElectricVehicle || chargesElectricVehicle)

theorem unsafeRentalElectricVehicleProhibited_requirements (rentalHome meetsFireSafety parksElectricVehicle chargesElectricVehicle : Bool) :
    unsafeRentalElectricVehicleProhibited rentalHome meetsFireSafety parksElectricVehicle chargesElectricVehicle = true ↔ (rentalHome && !meetsFireSafety && (parksElectricVehicle || chargesElectricVehicle)) = true := Iff.rfl

example : unsafeRentalElectricVehicleProhibited true false false true = true := by decide
example : unsafeRentalElectricVehicleProhibited true true false true = false := by decide

/- 原文
第三十五条　鼓励和支持出租人、管理人主动安装符合技防标准的技防产品和技防系统，完善出租房屋消防设施、设备和器材。 
-/

/- 标准和鼓励措施。鼓励和支持出租人或管理人主动安装符合技防标准的产品及系统。 -/
def rentalSafetyInstallationEncouraged (landlordOrManager voluntary compliantProduct compliantSystem : Bool) : Bool :=
  landlordOrManager && voluntary && compliantProduct && compliantSystem

theorem rentalSafetyInstallationEncouraged_requirements (landlordOrManager voluntary compliantProduct compliantSystem : Bool) :
    rentalSafetyInstallationEncouraged landlordOrManager voluntary compliantProduct compliantSystem = true ↔ (landlordOrManager && voluntary && compliantProduct && compliantSystem) = true := Iff.rfl

example : rentalSafetyInstallationEncouraged true true true true = true := by decide
example : rentalSafetyInstallationEncouraged true true true false = false := by decide

/- 原文
第三十六条　负有居住出租房屋监督管理职责的部门及其工作人员对居住出租房屋管理服务中获悉的各类信息应当予以保密，不得用于法定职责以外的用途，不得泄露、出售或者非法提供给他人。
-/

/- 管理服务信息保密。受保密义务约束的部门及工作人员处理在管理服务中获悉的信息时，限于法定用途并禁止泄露、出售和非法提供。 -/
def rentalInformationHandling (coveredHandler obtainedInManagement statutoryPurpose discloses sells providesIllegally : Bool) : Bool :=
  !(coveredHandler && obtainedInManagement) || (statutoryPurpose && !discloses && !sells && !providesIllegally)

theorem rentalInformationHandling_requirements (coveredHandler obtainedInManagement statutoryPurpose discloses sells providesIllegally : Bool) :
    rentalInformationHandling coveredHandler obtainedInManagement statutoryPurpose discloses sells providesIllegally = true ↔ (!(coveredHandler && obtainedInManagement) || (statutoryPurpose && !discloses && !sells && !providesIllegally)) = true := Iff.rfl

example : rentalInformationHandling true true true false false false = true := by decide
example : rentalInformationHandling true true true false false true = false := by decide

/- 原文
第三十八条　违反本条例第十九条第一款、第二款，未按规定签订出租房屋治安安全责任书的，由公安机关责令补签；拒不补签的，处二百元罚款。
-/

/- 拒不补签处罚。违反第十九条第一、二款且拒不补签时，适用二百元罚款。 -/
def rentalSafetyFineApplies (missingRequiredAgreement refusesSupplement : Bool) : Bool :=
  missingRequiredAgreement && refusesSupplement

theorem rentalSafetyFineApplies_requirements (missingRequiredAgreement refusesSupplement : Bool) :
    rentalSafetyFineApplies missingRequiredAgreement refusesSupplement = true ↔ (missingRequiredAgreement && refusesSupplement) = true := Iff.rfl

example : rentalSafetyFineApplies true true = true := by decide
example : rentalSafetyFineApplies true false = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市居住出租房屋安全管理条例»

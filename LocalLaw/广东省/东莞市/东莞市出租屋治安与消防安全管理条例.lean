import Std

/- 《东莞市出租屋治安与消防安全管理条例》
东莞市人民代表大会常务委员会 · 索引公布日 2023-10-19，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市出租屋治安与消防安全管理条例»

/- 原文
第一条　为了加强出租屋治安与消防安全管理，根据《中华人民共和国治安管理处罚法》《中华人民共和国消防法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列举加强出租屋治安和消防安全管理两项立法目的。 -/
inductive RentalPurpose where
  | publicOrder | fireSafety | rentPriceControl

def rentalManagementPurposeDuty : RentalPurpose → Bool
  | .publicOrder => true
  | .fireSafety => true
  | _ => false
theorem rentalManagementPurpose : rentalManagementPurposeDuty .publicOrder = true := by decide
example : rentalManagementPurposeDuty .rentPriceControl = false := by decide
example : rentalManagementPurposeDuty .fireSafety = true := by decide

/- 原文
第二条　本条例适用于本市行政区域内出租屋治安与消防安全管理活动。
本条例所称出租屋是指除公共租赁住房、旅馆业客房、民宿和免费提供给员工居住的单位宿舍以外，出租用于居住或者兼用于居住的房屋，包括集体土地上向非本集体成员出租用于居住的房屋。
本条例所称出租人，包括房屋所有权人、转租人以及受委托管理出租屋的机构、人员。
-/

/- 适用地域与事项。本市行政区域内的出租屋治安与消防安全管理活动属于本条例适用范围。 -/
def territorialScopeRule (inCity rentalManagement : Bool) : Bool := inCity && rentalManagement
theorem territorialScope : territorialScopeRule true true = true := by decide
example : territorialScopeRule false true = false := by decide
example : territorialScopeRule true true = true := by decide

/- 原文
第五条　公安机关在出租屋治安监督管理工作中，具体履行以下职责：
（一）完善出租屋治安管理信息系统，做好出租屋治安管理相关信息采集、登记、查核工作，督促出租人依法报送出租屋相关信息；
（二）健全出租屋治安状况通报制度和涉出租屋违法犯罪行为举报奖励制度；
（三）对出租屋进行日常巡查，定期走访并进行治安安全检查，组织开展治安宣传教育；
（四）对出租人组织开展治安安全教育培训，指导、督促出租人、承租人和共同居住人采取和实施治安防范措施；
（五）出租屋的其他治安管理工作。
-/

/- 第一项行政信息工作。公安机关开展出租屋管理相关信息采集、登记、查核。 -/
inductive RentalDataTask where
  | collect | register | verify | priceReview

def rentalDataManagementDuty : RentalDataTask → Bool
  | .collect => true
  | .register => true
  | .verify => true
  | _ => false
theorem rentalDataManagement : rentalDataManagementDuty .collect = true := by decide
example : rentalDataManagementDuty .priceReview = false := by decide
example : rentalDataManagementDuty .verify = true := by decide

/- 原文
第六条　消防救援机构在出租屋消防安全管理工作中，具体履行以下职责：
（一）依法落实出租屋的消防救援、火灾预防、消防监督执法和火灾事故调查处理等工作；
（二）健全消防安全状况通报制度和出租屋消防违法行为举报奖励制度；
（三）加强对镇人民政府（街道办事处）、村民委员会、居民委员会开展出租屋消防安全排查整治工作的技术指导和业务培训；
（四）指导村（社区）开展出租屋消防安全演练活动及消防宣传教育；
（五）指导、督促出租人、承租人和共同居住人采取和实施消防安全防范措施；
（六）出租屋的其他消防安全监督管理工作。
-/

/- 第二项制度建设。消防救援机构健全消防安全状况通报制度、出租屋消防违法行为举报奖励制度。 -/
inductive FireAdministrationSystem where
  | statusNotification | reportReward | rentSubsidy

def fireAdministrationSystemsDuty : FireAdministrationSystem → Bool
  | .statusNotification => true
  | .reportReward => true
  | _ => false
theorem fireAdministrationSystems : fireAdministrationSystemsDuty .statusNotification = true := by decide
example : fireAdministrationSystemsDuty .rentSubsidy = false := by decide
example : fireAdministrationSystemsDuty .reportReward = true := by decide

/- 原文
第七条　镇人民政府（街道办事处）在出租屋治安与消防安全管理工作中，具体履行以下职责：
（一）在出租屋集中的区域，规划、建设、完善公共安全视频图像信息系统，完善公共消防基础设施建设；
（二）健全消防安全状况通报制度和出租屋消防信息报送管理制度；
（三）负责对出租屋开展消防安全检查，督促整改火灾隐患；依法受消防救援机构委托，对有关违反消防安全管理的行为依法实施行政处罚；
（四）宣传和推广普及治安与消防安全知识，对出租人组织开展消防安全教育培训；
（五）在出租屋集中的区域，根据需要合理规划设置符合规定的电动自行车集中停放及充电场所；
（六）出租屋的其他治安与消防安全管理工作。
园区管理委员会按照规定的职责做好出租屋治安与消防安全管理的相关工作。
-/

/- 第二项制度建设。镇政府、街道办健全消防安全状况通报制度和出租屋消防信息报送管理制度。 -/
inductive TownReportingSystem where
  | statusNotification | informationSubmission | rentSubsidy

def townReportingSystemsDuty : TownReportingSystem → Bool
  | .statusNotification => true
  | .informationSubmission => true
  | _ => false
theorem townReportingSystems : townReportingSystemsDuty .statusNotification = true := by decide
example : townReportingSystemsDuty .rentSubsidy = false := by decide
example : townReportingSystemsDuty .informationSubmission = true := by decide

/- 原文
第八条　出租屋实行治安与消防安全网格化管理措施。镇（街道）负责网格化社会服务管理的机构按照入格事项明确的巡查范围和工作要求，协助做好出租屋信息采集工作和治安与消防安全隐患排查，发现存在安全问题的，应当立即指导、教育、督促出租人、承租人、共同居住人及时整改，并将问题分别通报公安机关、消防救援机构或者其他负有安全管理职责的部门。
-/

/- 协助采集信息。承担网格化社会服务管理的机构，在入格事项明确的范围和要求内协助采集出租屋信息。 -/
def gridCollectionRule (gridAgency withinAssignedScope : Bool) : Bool := gridAgency && withinAssignedScope
theorem gridCollection : gridCollectionRule true true = true := by decide
example : gridCollectionRule true false = false := by decide
example : gridCollectionRule true true = true := by decide

/- 原文
第九条　村民委员会、居民委员会负责协助公安机关、消防救援机构和镇人民政府（街道办事处）做好出租屋治安与消防安全管理工作，具体履行以下职责：
（一）开展本村（社区）出租屋基础信息核查采集工作；
（二）开展出租屋巡查，及时报告安全隐患；
（三）督促出租人、承租人及时做好治安与消防安全隐患的整改，定期组织开展安全管理培训，开展村（社区）治安与消防组织建设；
（四）法律、法规规定的其他职责。
村民委员会、居民委员会可以结合当地实际，组织制定防火公约、村规民约或者居民公约，约定村民、居民对出租屋的治安与消防安全义务。
-/

/- 第一项基础信息工作。村民委员会和居民委员会开展本村、本社区出租屋基础信息核查采集。 -/
inductive CommitteeDataTask where
  | verifyBasicData | collectBasicData | setRentalPrices

def committeeDataWorkDuty : CommitteeDataTask → Bool
  | .verifyBasicData => true
  | .collectBasicData => true
  | _ => false
theorem committeeDataWork : committeeDataWorkDuty .verifyBasicData = true := by decide
example : committeeDataWorkDuty .setRentalPrices = false := by decide
example : committeeDataWorkDuty .collectBasicData = true := by decide

/- 原文
第十条　业主大会、业主委员会应当配合公安机关、消防救援机构及镇人民政府（街道办事处），与村民委员会、居民委员会相互协作，共同做好物业管理区域内出租屋治安与消防安全相关管理工作。
-/

/- 协作范围。业主大会、业主委员会在其物业管理区域内承担出租屋有关协作职责。 -/
def propertyCooperationRule (ownersBody withinPropertyArea : Bool) : Bool := ownersBody && withinPropertyArea
theorem propertyCooperation : propertyCooperationRule true true = true := by decide
example : propertyCooperationRule true false = false := by decide
example : propertyCooperationRule true true = true := by decide

/- 原文
第十二条　鼓励出租屋租赁当事人购买安全责任保险，鼓励保险机构提供出租屋治安与消防安全责任方面的保险产品和服务。
-/

/- 保险鼓励事项。鼓励租赁当事人购买安全责任保险，也鼓励保险机构提供相应产品和服务。 -/
inductive InsuranceActivity where
  | purchaseLiabilityPolicy | offerLiabilityProducts | setRentalPrices

def insuranceEncouragementDuty : InsuranceActivity → Bool
  | .purchaseLiabilityPolicy => true
  | .offerLiabilityProducts => true
  | _ => false
theorem insuranceEncouragement : insuranceEncouragementDuty .purchaseLiabilityPolicy = true := by decide
example : insuranceEncouragementDuty .setRentalPrices = false := by decide
example : insuranceEncouragementDuty .offerLiabilityProducts = true := by decide

/- 原文
第十三条　出租屋实行出租屋信息管理制度。出租人应当向公安机关报送以下信息：
（一）出租人的姓名或者名称、身份证件的类别和号码、联系方式；
（二）承租人和共同居住人的姓名或者名称、身份证件的类别和号码、联系方式；
（三）出租屋地址及出租房间号；
（四）出租用途和租期。
承租人和共同居住人应当向出租人出示有效身份证件和提供个人信息，不得提供虚假个人信息。
-/

/- 第一款第三、四项。出租人报送出租屋地址、房间号、用途和租期。 -/
inductive RentalReportField where
  | address | roomNumber | use | term | rentAmount

def rentalReportFieldsDuty : RentalReportField → Bool
  | .address => true
  | .roomNumber => true
  | .use => true
  | .term => true
  | _ => false
theorem rentalReportFields : rentalReportFieldsDuty .address = true := by decide
example : rentalReportFieldsDuty .rentAmount = false := by decide
example : rentalReportFieldsDuty .term = true := by decide

/- 原文
第十五条　公安机关应当建立完善以下出租屋信息报送途径，并保持畅通：
（一）公安机关提供的人口信息自助申报系统等网络系统；
（二）出租屋所在地公安派出所或者社区警务室；
（三）通讯软件或者短信、电话、传真等。
公安机关应当为信息报送提供便利，简化办事程序，在出租屋集中地区、办事窗口、网站公布报送出租屋信息的流程、途径、材料目录。
-/

/- 第二款应公布事项。公安机关公布出租屋信息报送流程、途径及材料目录。 -/
inductive SubmissionDetail where
  | workflow | channels | documentList | rentalPrices

def publishSubmissionDetailsDuty : SubmissionDetail → Bool
  | .workflow => true
  | .channels => true
  | .documentList => true
  | _ => false
theorem publishSubmissionDetails : publishSubmissionDetailsDuty .workflow = true := by decide
example : publishSubmissionDetailsDuty .rentalPrices = false := by decide
example : publishSubmissionDetailsDuty .documentList = true := by decide

/- 原文
第十八条　出租人应当履行出租屋治安与消防安全责任，遵守以下规定：
（一）不得向未提供有效身份证件或者证明的自然人、未提供营业执照或者其他有效证明的法人和其他组织出租房屋；
（二）未经依法许可，不得擅自经营旅馆业；
（三）按规定要求报送承租人和共同居住人信息，并确保信息真实准确；
（四）承租人或者共同居住人为港澳台居民、外国人的，督促其办理临时住宿登记；
（五）督促承租人和共同居住人遵守出租屋治安与消防安全管理规定，发现承租人和共同居住人涉嫌存在违反治安与消防安全管理规定等违法行为的，应当及时劝阻，报告公安机关或者消防救援机构，并配合查处；
（六）以原始设计或者经有关部门批准改建的房间为最小出租单位，不得分隔搭建出租，不得按照床位出租；厨房、卫生间、阳台、贮藏室以及其他非居住空间不得单独出租用于居住；
（七）按照消防安全技术标准，设置出租屋的疏散楼梯、疏散通道、疏散平台、安全出口、逃生窗口，配置消防设施、器材和消防安全标志等；在房屋出租前进行检查，及时消除消防安全隐患，并定期组织检查、维修，确保消防设施、器材和消防安全标志完好有效；
（八）确保出租屋的建筑构件、建筑材料和室内装修、装饰材料的防火性能必须符合国家标准，没有国家标准的，必须符合行业标准；出租屋内电器产品、燃气用具的安装、使用及其线路、管路的设计、敷设、维护保养、检测符合消防技术标准和管理规定；
（九）收到承租人或者共同居住人反映的治安与消防安全隐患应当及时采取适当措施；
（十）发现火灾时及时报警，并积极配合消防救援机构等有关部门做好火灾扑救、火灾事故调查工作；
（十一）配合公安机关、消防救援机构、镇（街道）负责网格化社会服务管理的机构的工作人员开展工作；
（十二）配合相关部门对出租屋的燃气灶具、燃气热水器等设施进行检查和对燃气使用安全进行宣传；
（十三）法律、法规规定的其他治安与消防安全管理义务。
-/

/- 第二项旅馆经营许可。出租人未经依法许可擅自经营旅馆业，属于本项禁止情形。 -/
def unlicensedLodgingRule (operatesHotel licensed : Bool) : Bool := operatesHotel && !licensed
theorem unlicensedLodging : unlicensedLodgingRule true false = true := by decide
example : unlicensedLodgingRule true true = false := by decide
example : unlicensedLodgingRule true false = true := by decide

/- 原文
第二十二条　出租屋内禁止以下行为：
（一）嫖娼、卖淫、吸毒、制作贩卖毒品、开设赌场、聚众赌博等违法行为；
（二）占用、堵塞、封闭、锁闭疏散楼梯、疏散通道、疏散平台、安全出口；
（三）损坏、挪用或者擅自拆除、停用消防设施和器材；
（四）携带电动自行车、电动摩托车及其电池进入电梯轿厢；
（五）在建筑物的公共门厅、疏散通道、安全出口、楼梯间以及不符合消防安全条件的室内场所停放电动自行车、电动摩托车，或者为电动自行车、电动摩托车及其电池充电；
（六）危害供电、用电安全，扰乱供电、用电秩序；
（七）危害燃气用气安全，使用直排式等国家明令禁止使用
的热水器；
（八）高空抛物；
（九）法律、法规禁止的其他情形。
-/

/- 第八项高空抛物。出租屋内实施高空抛物，属于本条第八项禁止行为。 -/
def throwingFromHeightRule (inRental throwingFromHeight : Bool) : Bool := inRental && throwingFromHeight
theorem throwingFromHeight : throwingFromHeightRule true true = true := by decide
example : throwingFromHeightRule true false = false := by decide
example : throwingFromHeightRule true true = true := by decide

/- 原文
第三十条　违反本条例第十三条第二款规定，承租人和共同居住人向出租人提供虚假个人信息的，由公安机关责令改正，处五百元罚款。
-/

/- 责令改正及罚款。承租人或共同居住人向出租人提供虚假个人信息时，由公安机关责令改正并处五百元罚款。 -/
def falseDataResponse (coveredPerson falseDataToLandlord : Bool) : Bool × Nat :=
  if coveredPerson && falseDataToLandlord then (true, 500) else (false, 0)
theorem falseDataPenalty : falseDataResponse true true = (true, 500) := by decide
example : falseDataResponse true false = (false, 0) := by decide
example : falseDataResponse false true = (false, 0) := by decide

/- 原文
第三十一条　违反本条例第十六条第一款规定，未按规定签订出租屋治安与消防安全责任保证书的，由公安机关责令补签；拒不补签的，处二百元罚款。
-/

/- 补签及拒不补签。未按规定签订责任保证书的责令补签，拒不补签的处二百元罚款。 -/
def signingResponse (missing refused : Bool) : Bool × Nat :=
  (missing, if missing && refused then 200 else 0)
theorem refusalPenalty : signingResponse true true = (true, 200) := by decide
example : signingResponse true false = (true, 0) := by decide
example : signingResponse false true = (false, 0) := by decide

/- 原文
第三十五条　出租屋不得与生产、储存、经营易燃、易爆、剧毒性、放射性、腐蚀性或者传染病病原体等危险物质的场所设置在同一建筑物内。
出租屋与生产、储存、经营除前款以外的其他物品的场所设置在同一建筑物内的，应当符合国家工程建设消防技术标准；其所属行业主管部门应当在法定职责范围内开展消防安全管理工作，及时督促整改火灾隐患。
出租屋中设置生产储存经营场所的，出租人、承租人应当在租赁合同中约定各自在生产储存经营场所的消防安全管理职责；未约定的，依照《中华人民共和国安全生产法》等有关法律法规的规定处罚。出租人应当定期对生产储存经营场所进行消防安全检查，发现消防安全问题的，及时督促承租人整改。
-/

/- 第三款租赁合同约定。出租屋中设置生产储存经营场所，双方须在租赁合同约定各自消防安全管理职责。 -/
def contractualAllocationRule (isRental hasBusinessPremises : Bool) : Bool := isRental && hasBusinessPremises
theorem contractualAllocation : contractualAllocationRule true true = true := by decide
example : contractualAllocationRule true false = false := by decide
example : contractualAllocationRule true true = true := by decide

end LocalLaw.«广东省».«东莞市».«东莞市出租屋治安与消防安全管理条例»

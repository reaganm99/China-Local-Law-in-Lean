import Std

/- 《宜昌市文明行为促进条例》
宜昌市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
-/

namespace LocalLaw.«湖北省».«宜昌市».«宜昌市文明行为促进条例»

/- 原文
第七条　鼓励和支持下列文明行为：
（一）积极参加扶贫帮困、扶老助残、慈善捐助、支教助学、医疗救助、应急救护、文明劝导等新时代文明实践志愿服务活动；
（二）见义勇为，参加抢险救灾，依法制止违法犯罪行为；
（三）无偿献血，依法自愿捐献人体细胞、人体组织、人体器官、遗体；
（四）国家机关、企业事业单位以及其他社会组织利用本单位场所、设施设立爱心服务点，为环卫工人、园林工人和其他户外劳动者提供饮用水、餐食加热、免费停车、休息、如厕等便利服务；
（五）其他鼓励和支持的文明行为。
-/

/- 第（四）项爱心服务点。鼓励有关单位或组织利用本单位场所、设施设立爱心服务点，为户外劳动者提供便利。 -/
def encouragedWorkerServicePoint (eligibleOrganization usesOwnPremises establishesPoint servesOutdoorWorkers : Bool) : Bool :=
  eligibleOrganization && usesOwnPremises && establishesPoint && servesOutdoorWorkers

theorem encouragedWorkerServicePoint_requires_servesOutdoorWorkers (eligibleOrganization usesOwnPremises establishesPoint servesOutdoorWorkers : Bool)
    (h : encouragedWorkerServicePoint eligibleOrganization usesOwnPremises establishesPoint servesOutdoorWorkers = true) : servesOutdoorWorkers = true := by
  unfold encouragedWorkerServicePoint at h
  exact (Bool.and_eq_true_iff.mp h).2

example : encouragedWorkerServicePoint true true true true = true := by decide
example : encouragedWorkerServicePoint true true true false = false := by decide

/- 原文
第十九条　本市持续治理违反法律、法规规定，损害他人合法权益，与文明行为规范不符的顽瘴痼疾和陈规陋习，以及与经济社会发展不相适应的不文明行为。
-/

/- 持续治理中违反法律法规的一类行为。市持续治理违反法律法规、损害他人合法权益且与文明行为规范不符的顽瘴痼疾和陈规陋习。 -/
def persistentPracticeTarget (persistentPractice violatesLaw harmsLawfulRights inconsistentWithNorms : Bool) : Bool :=
  persistentPractice && violatesLaw && harmsLawfulRights && inconsistentWithNorms

theorem persistentPracticeTarget_requires_inconsistentWithNorms (persistentPractice violatesLaw harmsLawfulRights inconsistentWithNorms : Bool)
    (h : persistentPracticeTarget persistentPractice violatesLaw harmsLawfulRights inconsistentWithNorms = true) : inconsistentWithNorms = true := by
  unfold persistentPracticeTarget at h
  exact (Bool.and_eq_true_iff.mp h).2

example : persistentPracticeTarget true true true true = true := by decide
example : persistentPracticeTarget true true true false = false := by decide

/- 原文
第二十三条　在旅游文明和网络文明方面，重点治理下列不文明行为：
（一）旅游经营者和从业人员虚假宣传、强迫消费、欺诈游客；
（二）以刻划、涂污或者其他方式损坏文物古迹、旅游设施；
（三）在网络上编造和传播虚假信息以及低俗、迷信、淫秽、暴力等信息；
（四）擅自泄露他人信息和隐私；
（五）拨打骚扰、诈骗电话，发送骚扰、诈骗信息。
-/

/- 第（一）项虚假宣传。重点治理旅游经营者或从业人员的虚假宣传。 -/
def tourismAdvertisingTarget (tourismOperatorOrWorker falseAdvertising : Bool) : Bool :=
  tourismOperatorOrWorker && falseAdvertising

theorem tourismAdvertisingTarget_requires_falseAdvertising (tourismOperatorOrWorker falseAdvertising : Bool)
    (h : tourismAdvertisingTarget tourismOperatorOrWorker falseAdvertising = true) : falseAdvertising = true := by
  unfold tourismAdvertisingTarget at h
  exact (Bool.and_eq_true_iff.mp h).2

example : tourismAdvertisingTarget true true = true := by decide
example : tourismAdvertisingTarget true false = false := by decide

/- 原文
第二十四条　在交通安全秩序方面，重点治理下列不文明行为：
（一）行人闯红灯、随意横穿道路、翻越交通护栏；
（二）驾驶机动车随意变道、加塞、占用应急车道，不按照规定使用远光灯和鸣笛，行至人行横道不礼让行人，驾驶机动车时使用手持电话或者影响交通安全的其他电子设备；穿高跟鞋、穿拖鞋、赤足、赤膊等驾驶机动车；
（三）驾驶机动车使用高音喇叭进行商业宣传，在车身张贴低俗、庸俗、媚俗广告等；
（四）驾驶摩托车、电动三轮车、电动自行车等不按照规定车道行驶，不按照交通信号通行；
（五）驾驶或者乘坐机动车时，向车外抛洒物品；
（六）使用互联网租赁车辆不按照规定停放；
（七）占用人行道、消防通道、医疗急救通道、无障碍设施等停放车辆。
-/

/- 第（六）项互联网租赁车辆停车。重点治理使用互联网租赁车辆未按规定停放的行为。 -/
def rentalParkingTarget (usesOnlineRentalVehicle parkingContraryToRules : Bool) : Bool :=
  usesOnlineRentalVehicle && parkingContraryToRules

theorem rentalParkingTarget_requires_parkingContraryToRules (usesOnlineRentalVehicle parkingContraryToRules : Bool)
    (h : rentalParkingTarget usesOnlineRentalVehicle parkingContraryToRules = true) : parkingContraryToRules = true := by
  unfold rentalParkingTarget at h
  exact (Bool.and_eq_true_iff.mp h).2

example : rentalParkingTarget true true = true := by decide
example : rentalParkingTarget true false = false := by decide

/- 原文
第二十五条　在社区文明方面，重点治理下列不文明行为：
（一）在楼道等公共区域堆放杂物；
（二）违反规定装修作业或者室内产生噪声，干扰周围居民正常生活；
（三）在公共区域内擅自设置地桩、地锁或者其他障碍物，阻碍机动车停放和通行；
（四）在建筑物内的共用走道、楼梯间、安全出口处等公共区域停放电动车或者为电动车充电；
（五）车辆未按照设置或者划定的车库、车位有序停放；
（六）占用、堵塞、封闭消防通道或者疏散通道；
（七）在建筑物楼顶、外立面、地下车库等公共区域进行违法建设。
-/

/- 第（一）项公共区域堆放杂物。重点治理在楼道等公共区域堆放杂物。 -/
def communityClutterTarget (storesClutter inCommonArea : Bool) : Bool :=
  storesClutter && inCommonArea

theorem communityClutterTarget_requires_inCommonArea (storesClutter inCommonArea : Bool)
    (h : communityClutterTarget storesClutter inCommonArea = true) : inCommonArea = true := by
  unfold communityClutterTarget at h
  exact (Bool.and_eq_true_iff.mp h).2

example : communityClutterTarget true true = true := by decide
example : communityClutterTarget true false = false := by decide

/- 原文
第四十三条　有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：
（一）拒不配合行政执法工作，拒不履行行政处罚决定；
（二）以威胁、侮辱、殴打等方式打击报复行政执法人员或者劝阻人、投诉人、举报人；
（三）违反本条例规定，情节严重、影响恶劣的其他情形。
对于前款规定的情形，有关行政执法部门可以依法告知行为人所在单位或者村（居）民委员会。
-/

/- 第二款告知权限及告知对象。有关行政执法部门对第一款所列情形可依法告知行为人所在单位或者村（居）民委员会。 -/
inductive NoticeRecipient where
  | employer | villageCommittee | residentsCommittee | other

def mayNotify (listedCase relevantDepartment lawful : Bool) (recipient : NoticeRecipient) : Bool :=
  listedCase && relevantDepartment && lawful &&
    (match recipient with
    | .employer | .villageCommittee | .residentsCommittee => true
    | .other => false)

theorem noNoticeOutsideListedCases (department lawful : Bool) (recipient : NoticeRecipient) :
    mayNotify false department lawful recipient = false := rfl

example : mayNotify true true true .residentsCommittee = true := by decide
example : mayNotify true true true .other = false := by decide

/- 原文
第四十九条　本条例自2021年12月31日起施行。
-/

/- 施行日。条文写明自2021年12月31日起施行，日期用八位年月日整数表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsBy (date : Nat) : Bool :=
  decide (20211231 ≤ date)

theorem article49IncludesStartDate : startsBy 20211231 = true := by decide

example : startsBy 20220101 = true := by decide
example : startsBy 20211230 = false := by decide

end LocalLaw.«湖北省».«宜昌市».«宜昌市文明行为促进条例»

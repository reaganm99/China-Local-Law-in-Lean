import Std

/- 《长沙市关于集会游行示威的规定》
长沙市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287fff3c39e3
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市关于集会游行示威的规定»

/- 原文
第一条　为保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》和有关法规，结合本市情况，制定本规定。
-/

/- 立法目的。保障权利及维护社会安定和公共秩序。 -/
def assemblyPurposes (protectRights maintainOrder : Bool) : Bool :=
  protectRights && maintainOrder

theorem assemblyPurposes_rule (protectRights maintainOrder : Bool) (ha : protectRights = true) (hb : maintainOrder = true) : assemblyPurposes protectRights maintainOrder = true := by
  simp [assemblyPurposes, *]

example : assemblyPurposes true true = true := by decide
example : assemblyPurposes true false = false := by decide

/- 原文
第三条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的区公安分局、县公安局；游行、示威路线经过两个以上区、县的，主管机关是市公安局。
-/

/- 市级主管机关。游行或示威路线跨越两个以上区县时由市公安局主管。 -/
def municipalJurisdiction (isProcessionOrDemonstration crossesAtLeastTwoDistrictsOrCounties : Bool) : Bool :=
  isProcessionOrDemonstration && crossesAtLeastTwoDistrictsOrCounties

theorem municipalJurisdiction_rule (isProcessionOrDemonstration crossesAtLeastTwoDistrictsOrCounties : Bool) (ha : isProcessionOrDemonstration = true) (hb : crossesAtLeastTwoDistrictsOrCounties = true) : municipalJurisdiction isProcessionOrDemonstration crossesAtLeastTwoDistrictsOrCounties = true := by
  simp [municipalJurisdiction, *]

example : municipalJurisdiction true true = true := by decide
example : municipalJurisdiction true false = false := by decide

/- 原文
第六条　申请集会、游行、示威的负责人向主管机关递交书面申请时，应交验本人居民身份证，填写集会游行示威申请登记表，回答经办人员的有关询问。以国家机关、社会团体、企业事业组织的名义组织或参加集会、游行、示威的，还应提交单位主要负责人签名和加盖公章的批准文书。
举行集会、游行、示威的申请时间，从主管机关接受集会游行示威申请登记表时起计算。
-/

/- 单位批准文书。以单位名义组织或参加时的单位批准文书须具备签名及公章。 -/
def organizationApproval (principalSigned officialSeal : Bool) : Bool :=
  principalSigned && officialSeal

theorem organizationApproval_rule (principalSigned officialSeal : Bool) (ha : principalSigned = true) (hb : officialSeal = true) : organizationApproval principalSigned officialSeal = true := by
  simp [organizationApproval, *]

example : organizationApproval true true = true := by decide
example : organizationApproval true false = false := by decide

/- 原文
第十一条　主管机关应当采取下列措施，保障依法举行的集会、游行、示威顺利进行：
（一）派出人民警察维持交通秩序和社会秩序，并指定人民警察现场负责人；
（二）对集会、游行、示威的机动车辆发给临时专用通行证；
（三）对使用的音响设备，发给现场使用许可证。
-/

/- 证件措施。依法举行活动的机动车辆应发临时专用通行证。 -/
def temporaryVehiclePass (lawfullyHeld usesMotorVehicle : Bool) : Bool :=
  lawfullyHeld && usesMotorVehicle

theorem temporaryVehiclePass_rule (lawfullyHeld usesMotorVehicle : Bool) (ha : lawfullyHeld = true) (hb : usesMotorVehicle = true) : temporaryVehiclePass lawfullyHeld usesMotorVehicle = true := by
  simp [temporaryVehiclePass, *]

example : temporaryVehiclePass true true = true := by decide
example : temporaryVehiclePass true false = false := by decide

/- 原文
第十二条　对下列破坏依法举行集会、游行、示威的人民警察应当予以制止；不听制止的，公安机关可以处以警告或者十五日以下拘留：
(一)以暴力、胁迫手段扰乱集会、游行、示威的；
(二)聚众冲击集会、游行、示威的；
(三)以其他方法破坏集会、游行、示威的。
-/

/- 拘留上限。仅核对本条规定的拘留期限上限。 -/
def withinDetentionCap (days : Nat) : Bool :=
  decide (days ≤ 15)

theorem withinDetentionCap_rule  : withinDetentionCap 15 = true := by
  simp [withinDetentionCap, *]

example : withinDetentionCap 15 = true := by decide
example : withinDetentionCap 16 = false := by decide

/- 原文
第十三条　举行集会、游行、示威，不得违反治安管理法规，不得进行犯罪活动或者煽动犯罪。
参加集会、游行、示威的公民，必须携带居民身份证或其他能证明本人身份的有效证件，并遵守下列规定：
（一）不得携带武器、管制刀具、爆炸物品和其他危险物品；
（二）不得拦截车辆、设置路障，不得破坏交通工具、交通设施；
（三）不得冲击国家机关、军事机关、广播电台、电视台、报社等单位；
（四）不得沿途涂写、张贴标语、漫画和其他宣传品；
（五）不得发表、呼喊、散发与本集会、游行、示威目的不相符合的演讲、口号、传单，不得打出与集会、游行、示威目的不相符的横幅标语；
（六）不得投掷危及人身安全的物品；
（七）不得损毁绿地、园林、公共设施；
（八）不得造谣惑众，不得诽谤、侮辱他人。
-/

/- 身份证件。参加人须携带身份证或其他有效身份证明。 -/
def carriesIdentityProof (residentId otherValidId : Bool) : Bool :=
  residentId || otherValidId

theorem carriesIdentityProof_rule (otherValidId : Bool) : carriesIdentityProof true otherValidId = true := by
  simp [carriesIdentityProof, *]

example : carriesIdentityProof true false = true := by decide
example : carriesIdentityProof false false = false := by decide

/- 原文
第十六条　下列场所周边距离十米至三百米内，非经湖南省人民政府批准不得举行集会、游行、示威：
（一）国宾下榻处；
（二）重要军事设施；
（三）飞机场、火车站。
前款所列场所的具体周边距离按省人民政府的规定执行。
-/

/- 批准机关。处于条文明示的须批准情形时，由省人民政府批准。 -/
def hasProvincialApproval (approvalRequired provinceApproved : Bool) : Bool :=
  approvalRequired && provinceApproved

theorem hasProvincialApproval_rule (approvalRequired provinceApproved : Bool) (ha : approvalRequired = true) (hb : provinceApproved = true) : hasProvincialApproval approvalRequired provinceApproved = true := by
  simp [hasProvincialApproval, *]

example : hasProvincialApproval true true = true := by decide
example : hasProvincialApproval true false = false := by decide

/- 原文
第十七条　集会、游行、示威的负责人，应与人民警察现场负责人保持联系，指定参加集会、游行、示威人数十分之一的人员佩戴统一标志，协助人民警
察维持秩序，严格防止其他人加入。
-/

/- 负责人联络及标志。负责人须与现场负责人保持联系，指定的协助人员须佩戴统一标志。 -/
def liaisonAndInsignia (liaisonMaintained uniformInsignia : Bool) : Bool :=
  liaisonMaintained && uniformInsignia

theorem liaisonAndInsignia_rule (liaisonMaintained uniformInsignia : Bool) (ha : liaisonMaintained = true) (hb : uniformInsignia = true) : liaisonAndInsignia liaisonMaintained uniformInsignia = true := by
  simp [liaisonAndInsignia, *]

example : liaisonAndInsignia true true = true := by decide
example : liaisonAndInsignia true false = false := by decide

/- 原文
第十八条　在游行、示威队伍行进路线前方出现下列情况之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行、示威队伍的行进路线，并立即通知游行示威的负责人：
（一）发生重大交通事故或者交通堵塞尚未排除；
（二）发生火灾事故或其他严重灾害事故；
（三）发生严重治安或刑事案件；
（四）发生其他不可预料的情况。
-/

/- 变更后的通知。现场负责人变更路线后应立即通知游行、示威负责人。 -/
def routeChangeNotice (routeChanged organizerImmediatelyNotified : Bool) : Bool :=
  routeChanged && organizerImmediatelyNotified

theorem routeChangeNotice_rule (routeChanged organizerImmediatelyNotified : Bool) (ha : routeChanged = true) (hb : organizerImmediatelyNotified = true) : routeChangeNotice routeChanged organizerImmediatelyNotified = true := by
  simp [routeChangeNotice, *]

example : routeChangeNotice true true = true := by decide
example : routeChangeNotice true false = false := by decide

/- 原文
第十九条　集会、游行、示威在下列单位所在地举行或者经过的，主管机关为维持秩序，可在附近设置临时警戒线，未经人民警察许可，不得逾越：
（一）国家机关、军事机关和其他重要机关；
（二）广播电台、电视台等重要新闻单位；
（三）国家规定的其他重要警卫目标和要害部位。
-/

/- 许可事项。仅核对条文所述越线须经人民警察许可的条件。 -/
def permissionToCross (temporaryLineApplies policePermissionGranted : Bool) : Bool :=
  temporaryLineApplies && policePermissionGranted

theorem permissionToCross_rule (temporaryLineApplies policePermissionGranted : Bool) (ha : temporaryLineApplies = true) (hb : policePermissionGranted = true) : permissionToCross temporaryLineApplies policePermissionGranted = true := by
  simp [permissionToCross, *]

example : permissionToCross true true = true := by decide
example : permissionToCross true false = false := by decide

/- 原文
第二十条　举行集会、游行、示威时使用未经许可或虽经许可未按主管机关规定使用机动车辆、音响设备和宣传品的，由公安机关予以制止，可以对其负责人和直接责任人员处以警告或者十五日以下拘留；不听制止的，由公安机关责令解散；拒不解散的，强行予以驱散，并将拒不服从的人员强行带离现场或者立即予以拘留。
-/

/- 警告适用条件。仅核对使用不符合许可规定的列明物品时可处警告。 -/
def warningAvailable (usesCoveredItem useUnauthorizedOrNoncompliant : Bool) : Bool :=
  usesCoveredItem && useUnauthorizedOrNoncompliant

theorem warningAvailable_rule (usesCoveredItem useUnauthorizedOrNoncompliant : Bool) (ha : usesCoveredItem = true) (hb : useUnauthorizedOrNoncompliant = true) : warningAvailable usesCoveredItem useUnauthorizedOrNoncompliant = true := by
  simp [warningAvailable, *]

example : warningAvailable true true = true := by decide
example : warningAvailable true false = false := by decide

/- 原文
第二十一条　举行集会、游行、示威有违法犯罪行为的，破坏依法举行集会、游行、示威的，依法追究法律责任。
-/

/- 依法追责。活动中违法犯罪或破坏依法举行的活动，依法追究法律责任。 -/
def legalAccountability (offenseDuringEvent disruptsLawfulEvent : Bool) : Bool :=
  offenseDuringEvent || disruptsLawfulEvent

theorem legalAccountability_rule (disruptsLawfulEvent : Bool) : legalAccountability true disruptsLawfulEvent = true := by
  simp [legalAccountability, *]

example : legalAccountability true false = true := by decide
example : legalAccountability false false = false := by decide

/- 原文
第二十三条　本规定自公布之日起施行。1987年1月21日公布的《长沙市关于游行示威的暂行规定》同时废止。
-/

/- 施行日。本规定于公布当日开始施行，采用相对日序表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startedOnPublication (publicationDay day : Int) : Bool :=
  decide (publicationDay ≤ day)

theorem startedOnPublication_rule (publicationDay : Int) : startedOnPublication publicationDay publicationDay = true := by
  simp [startedOnPublication, *]

example : startedOnPublication 0 0 = true := by decide
example : startedOnPublication 0 (-1) = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市关于集会游行示威的规定»

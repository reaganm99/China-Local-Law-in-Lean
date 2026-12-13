import Std

/- 《陇南市养犬管理条例》
陇南市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
-/

namespace LocalLaw.«甘肃省».«陇南市».«陇南市养犬管理条例»

/- 原文
第十一条　农业农村部门负责犬只的免疫和检疫、疫病监测、电子标识植入、养殖和诊疗等工作；建立犬只免疫档案，核发犬只免疫证和动物检疫合格证；合理设置犬只免疫点，开展疫苗接种；对涉疫犬只进行无害化处理。
-/

/- 发证机关。农业农村部门负责核发犬只免疫证和动物检疫合格证。 -/
def dogCertificateDuty (agricultureDepartment : Bool) (immunityCertificate : Bool) (quarantineCertificate : Bool) : Bool :=
  agricultureDepartment && (immunityCertificate || quarantineCertificate)

theorem dogCertificateDuty_conditions (agricultureDepartment : Bool) (immunityCertificate : Bool) (quarantineCertificate : Bool) :
    dogCertificateDuty agricultureDepartment immunityCertificate quarantineCertificate = true ↔ agricultureDepartment = true ∧ (immunityCertificate = true ∨ quarantineCertificate = true) := by
  simp [dogCertificateDuty]

example : dogCertificateDuty true false true = true := by decide

example : dogCertificateDuty false true true = false := by decide

/- 原文
第十三条　卫生健康部门负责狂犬病的健康宣传教育，预防人患狂犬病等疫病的监测，储备、调配狂犬病疫苗，科学设立犬伤门诊，监督及时诊治。
-/

/- 职责分工。狂犬病健康宣传教育由卫生健康部门负责。 -/
def rabiesEducationDuty (healthDepartment : Bool) (publicEducation : Bool) : Bool :=
  healthDepartment && publicEducation

theorem rabiesEducationDuty_conditions (healthDepartment : Bool) (publicEducation : Bool) :
    rabiesEducationDuty healthDepartment publicEducation = true ↔ healthDepartment = true ∧ publicEducation = true := by
  simp [rabiesEducationDuty]

example : rabiesEducationDuty true true = true := by decide

example : rabiesEducationDuty false true = false := by decide

/- 原文
第十五条　严格管理区实行犬只免疫、登记和年审制度，一般管理区实行免疫制度。
-/

/- 登记和年审。严格管理区实行犬只登记和年审制度。 -/
def requiresRegistrationAndReview (strictArea : Bool) (registration : Bool) (annualReview : Bool) : Bool :=
  strictArea && (registration || annualReview)

theorem requiresRegistrationAndReview_conditions (strictArea : Bool) (registration : Bool) (annualReview : Bool) :
    requiresRegistrationAndReview strictArea registration annualReview = true ↔ strictArea = true ∧ (registration = true ∨ annualReview = true) := by
  simp [requiresRegistrationAndReview]

example : requiresRegistrationAndReview true false true = true := by decide

example : requiresRegistrationAndReview false true true = false := by decide

/- 原文
第十七条　养犬人应当在犬只出生满三个月后十五日内或者免疫间隔期满前十五日内，携带犬只到农业农村部门指定地点接受狂犬病等免疫接种，取得犬只免疫证，植入电子标识。
-/

/- 行政凭证。按条文办理指定地点免疫后，养犬人应取得犬只免疫证。 -/
def mustObtainDogCertificate (keeper : Bool) (designatedProcedure : Bool) : Bool :=
  keeper && designatedProcedure

theorem mustObtainDogCertificate_conditions (keeper : Bool) (designatedProcedure : Bool) :
    mustObtainDogCertificate keeper designatedProcedure = true ↔ keeper = true ∧ designatedProcedure = true := by
  simp [mustObtainDogCertificate]

example : mustObtainDogCertificate true true = true := by decide

example : mustObtainDogCertificate true false = false := by decide

/- 原文
第二十四条　一个年审期内，养犬人受到三次以上行政处罚或者犬只出现两次以上伤人事件的，注销养犬登记证，自注销之日起三年内不予办理养犬登记。
-/

/- 注销阈值。一个年审期内处罚至少三次或伤人事件至少两次，注销登记证。 -/
def cancelsDogRegistration (penalties : Nat) (injuries : Nat) : Bool :=
  decide (3 ≤ penalties) || decide (2 ≤ injuries)

theorem cancelsDogRegistration_conditions (penalties : Nat) (injuries : Nat) :
    cancelsDogRegistration penalties injuries = true ↔ 3 ≤ penalties ∨ 2 ≤ injuries := by
  simp [cancelsDogRegistration]

example : cancelsDogRegistration 3 0 = true := by decide

example : cancelsDogRegistration 0 2 = true := by decide

example : cancelsDogRegistration 2 1 = false := by decide

/- 原文
第二十五条　有下列情形的，养犬人应当在十五日内到原犬只登记部门办理变更或者注销登记：
（一）养犬人、养犬地变更的；
（二）犬只死亡、失踪的；
（三）放弃饲养并将犬只送至犬只收容留检场所的；
（四）其他相关信息发生变更的。
4.  养犬行为规范
-/

/- 变更及注销办理期限。发生条文所列事由时，十五日内向原犬只登记部门办理。 -/
def timelyDogRegistrationUpdate (trigger : Bool) (originalOffice : Bool) (elapsedDays : Nat) : Bool :=
  trigger && (originalOffice && decide (elapsedDays ≤ 15))

theorem timelyDogRegistrationUpdate_conditions (trigger : Bool) (originalOffice : Bool) (elapsedDays : Nat) :
    timelyDogRegistrationUpdate trigger originalOffice elapsedDays = true ↔ trigger = true ∧ originalOffice = true ∧ elapsedDays ≤ 15 := by
  simp [timelyDogRegistrationUpdate]

example : timelyDogRegistrationUpdate true true 15 = true := by decide

example : timelyDogRegistrationUpdate true true 16 = false := by decide

example : timelyDogRegistrationUpdate true false 15 = false := by decide

/- 原文
第二十九条　禁止携带犬只进入下列区域:
（一）机关、团体、企事业单位办公区;
（二）学校、幼儿园及其他青少年儿童活动场所;
（三）博物馆、图书馆、美术馆、文化馆、档案馆、影剧院、体育场馆、会展中心等公共文化娱乐场所;
（四）医院、商场、候车（机）厅、餐厅等人员密集场所；
（五）文物保护单位；
（六）其他设有禁止携带犬只进入标志的区域。
盲人携带导盲犬或者重度肢体残疾人携带扶助犬的，不适用前款规定。
-/

/- 入内禁令及例外。犬只禁止进入所列区域，适用导盲犬或扶助犬例外的除外。 -/
def dogEntryProhibited (listedArea : Bool) (assistanceException : Bool) : Bool :=
  listedArea && !assistanceException

theorem dogEntryProhibited_conditions (listedArea : Bool) (assistanceException : Bool) :
    dogEntryProhibited listedArea assistanceException = true ↔ listedArea = true ∧ assistanceException = false := by
  simp [dogEntryProhibited]

example : dogEntryProhibited true false = true := by decide

example : dogEntryProhibited true true = false := by decide

/- 原文
第三十条　一般管理区内饲养犬只应当拴养、圈养，禁养犬只等因免疫、诊疗等原因需要进入严格管理区的，应当将其装入犬袋、犬笼。
-/

/- 一般管理区饲养方式。一般管理区饲养犬只应拴养或圈养。 -/
def ordinaryAreaKeepingMethod (ordinaryArea : Bool) (tethered : Bool) (enclosed : Bool) : Bool :=
  ordinaryArea && (tethered || enclosed)

theorem ordinaryAreaKeepingMethod_conditions (ordinaryArea : Bool) (tethered : Bool) (enclosed : Bool) :
    ordinaryAreaKeepingMethod ordinaryArea tethered enclosed = true ↔ ordinaryArea = true ∧ (tethered = true ∨ enclosed = true) := by
  simp [ordinaryAreaKeepingMethod]

example : ordinaryAreaKeepingMethod true false true = true := by decide

example : ordinaryAreaKeepingMethod true false false = false := by decide

/- 原文
第三十九条　从事犬只养殖、销售、诊疗、培训、展览、表演等经营活动的，应当符合国家规定的经营和防疫条件，依法办理相关的许可、登记、证明。
从事犬只诊疗活动的，还应当依法取得农业农村部门发放的动物诊疗许可证，诊疗人员应当具有相应的执业资格。
-/

/- 经营手续。从事犬只经营活动应依法办理适用的许可、登记、证明。 -/
def dogBusinessFilingDuty (runsDogBusiness : Bool) (applicableFiling : Bool) : Bool :=
  runsDogBusiness && applicableFiling

theorem dogBusinessFilingDuty_conditions (runsDogBusiness : Bool) (applicableFiling : Bool) :
    dogBusinessFilingDuty runsDogBusiness applicableFiling = true ↔ runsDogBusiness = true ∧ applicableFiling = true := by
  simp [dogBusinessFilingDuty]

example : dogBusinessFilingDuty true true = true := by decide

example : dogBusinessFilingDuty true false = false := by decide

/- 原文
第四十一条　从事犬只经营活动的单位和个人应当遵守养犬行为规范，同时遵守下列规定：
（一）及时开展犬只经营场所防疫和环境卫生清洁；
（二）销售的犬只应当具有动物检疫合格证明；
（三）健全完善犬只经营台账；
（四）除免疫、诊疗、训练、配种和销售外，不得将所养犬只带出饲养场所。
-/

/- 经营台账和销售证明。犬只经营者应健全经营台账，销售犬只应具有动物检疫合格证明。 -/
def dogBusinessRecordsDuty (operator : Bool) (ledgerMatter : Bool) (saleCertificateMatter : Bool) (sellsDogs : Bool) : Bool :=
  operator && (ledgerMatter || (saleCertificateMatter && sellsDogs))

theorem dogBusinessRecordsDuty_conditions (operator : Bool) (ledgerMatter : Bool) (saleCertificateMatter : Bool) (sellsDogs : Bool) :
    dogBusinessRecordsDuty operator ledgerMatter saleCertificateMatter sellsDogs = true ↔ operator = true ∧ (ledgerMatter = true ∨ (saleCertificateMatter = true ∧ sellsDogs = true)) := by
  simp [dogBusinessRecordsDuty]

example : dogBusinessRecordsDuty true true false false = true := by decide

example : dogBusinessRecordsDuty true false true false = false := by decide

/- 原文
第四十二条　禁止在居民小区、商住楼内从事犬只诊疗、繁殖、销售、培训、展览、表演等活动。
7.  法律责任
-/

/- 禁止经营地点。居民小区及商住楼内禁止开展所列犬只活动。 -/
def dogBusinessLocationProhibited (residentialCompound : Bool) (mixedUseBuilding : Bool) (listedActivity : Bool) : Bool :=
  (residentialCompound || mixedUseBuilding) && listedActivity

theorem dogBusinessLocationProhibited_conditions (residentialCompound : Bool) (mixedUseBuilding : Bool) (listedActivity : Bool) :
    dogBusinessLocationProhibited residentialCompound mixedUseBuilding listedActivity = true ↔ (residentialCompound = true ∨ mixedUseBuilding = true) ∧ listedActivity = true := by
  simp [dogBusinessLocationProhibited]

example : dogBusinessLocationProhibited false true true = true := by decide

example : dogBusinessLocationProhibited true false false = false := by decide

end LocalLaw.«甘肃省».«陇南市».«陇南市养犬管理条例»

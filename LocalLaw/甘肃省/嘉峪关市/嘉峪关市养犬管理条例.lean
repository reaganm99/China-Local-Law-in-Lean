import Std

/- 《嘉峪关市养犬管理条例》
嘉峪关市人民代表大会常务委员会 · 索引公布日 2021-04-20，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
-/

namespace LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市养犬管理条例»

/- 原文
第二条　本市行政区域内犬只的饲养、登记、经营、免疫、检疫、收容及其他管理活动，适用本条例。
公安机关、应急管理部门以及动物园、专业表演团体、科研机构等单位因工作需要饲养犬只的，不适用本条例。
-/

/- 地域与公务例外。本市行政区域内犬只管理活动适用，指定单位因工作需要饲养的例外。 -/
def dogRulesApply (inCity outsideWorkDogException : Bool) : Bool := inCity && outsideWorkDogException
theorem dogRulesApplyBoundary (v : Bool) : dogRulesApply v true = v := by cases v <;> rfl
example : dogRulesApply true true = true := by decide
example : dogRulesApply false true = false := by decide

/- 原文
第五条　鼓励符合条件的犬只经营诊疗机构、动物保护组织参与养犬登记、犬只免疫和收治等工作；鼓励志愿者组织和志愿者参与养犬管理活动。
养犬管理职责
-/

/- 志愿者参与。鼓励志愿者组织和志愿者参与养犬管理活动。 -/
def volunteerEncouraged (volunteerGroup individualVolunteer : Bool) : Bool := volunteerGroup || individualVolunteer
theorem volunteerEncouragedBoundary (v : Bool) : volunteerEncouraged v false = v := by cases v <;> rfl
example : volunteerEncouraged true false = true := by decide
example : volunteerEncouraged false false = false := by decide

/- 原文
第六条　公安机关是养犬管理工作的主管部门，负责犬只扰民伤人事件处置、禁养犬处置、犬牌、犬证和电子标识制作，公布举报、投诉电话并受理处理举报等工作。
-/

/- 公安机关投诉职责。公安机关负责公布举报投诉电话并受理处理举报。 -/
def complaintDutiesMet (phonePublished reportsHandled : Bool) : Bool := phonePublished && reportsHandled
theorem complaintDutiesMetBoundary (v : Bool) : complaintDutiesMet v true = v := by cases v <;> rfl
example : complaintDutiesMet true true = true := by decide
example : complaintDutiesMet false true = false := by decide

/- 原文
第十一条　卫生健康部门负责人患狂犬病防治、健康教育等工作。
-/

/- 健康教育。卫生健康部门负责健康教育。 -/
def educationAssigned (healthDepartment healthEducation : Bool) : Bool := healthDepartment && healthEducation
theorem educationAssignedBoundary (v : Bool) : educationAssigned v true = v := by cases v <;> rfl
example : educationAssigned true true = true := by decide
example : educationAssigned false true = false := by decide

/- 原文
第十三条　居民委员会、村民委员会、业主委员会、物业服务企业协助做好养犬管理工作，制定养犬行为公约并监督实施，开展依法养犬、文明养犬宣传，引导、督促养犬人遵守养犬行为规范。
-/

/- 养犬公约。所列基层主体制定养犬行为公约并监督实施。 -/
def conventionDutiesMet (conventionMade implementationSupervised : Bool) : Bool := conventionMade && implementationSupervised
theorem conventionDutiesMetBoundary (v : Bool) : conventionDutiesMet v true = v := by cases v <;> rfl
example : conventionDutiesMet true true = true := by decide
example : conventionDutiesMet false true = false := by decide

/- 原文
第十四条　实行犬只狂犬病免疫制度。犬只出生满三个月或者免疫有效期满前三十日内，养犬人应当将饲养的犬只送农业农村部门确定的免疫接种点注射狂犬疫苗，取得犬只免疫证明。
-/

/- 行政认定及凭证。条文要求送指定接种点并取得免疫证明，仅核验行政认定及凭证。 -/
def dogCertificateCriteria (designatedSite certificateObtained : Bool) : Bool := designatedSite && certificateObtained
theorem dogCertificateCriteriaBoundary (v : Bool) : dogCertificateCriteria v true = v := by cases v <;> rfl
example : dogCertificateCriteria true true = true := by decide
example : dogCertificateCriteria false true = false := by decide

/- 原文
第二十二条　饲养犬只应当遵守有关法律、法规和规章，尊重社会公德，遵守公共秩序，不得伤害他人，不得干扰他人正常生活，不得破坏环境卫生和公共设施，不得占用住宅小区绿地、楼道、房顶等公用区域，不得虐待或者遗弃饲养的犬只。
-/

/- 公用区域和正常生活。不得占用小区公用区域，不得干扰他人正常生活。 -/
def commonAreaDutiesMet (noOccupation noDisruption : Bool) : Bool := noOccupation && noDisruption
theorem commonAreaDutiesMetBoundary (v : Bool) : commonAreaDutiesMet v true = v := by cases v <;> rfl
example : commonAreaDutiesMet true true = true := by decide
example : commonAreaDutiesMet false true = false := by decide

/- 原文
第三十一条　犬只收容场所应当建立犬只分类处置制度，对无主、弃养、收容的健康犬只,允许单位和个人进行领养、认养；对感染、疑似感染狂犬病或者其他传染病的犬只，依法进行处理；超过三十日无人认领、领养、认养的犬只，视为无主犬只，予以处置。
-/

/- 无人认领领养认养的犬只。超过三十日无人认领、领养、认养的，视为无主。 -/
def ownerlessWaitingElapsed (n : Nat) := decide (30 < n)
theorem ownerlessWaitingElapsedBoundary : ownerlessWaitingElapsed 30 = false := by decide
example : ownerlessWaitingElapsed 31 = true := by decide
example : ownerlessWaitingElapsed 29 = false := by decide

/- 原文
第三十三条　养犬人、犬只经营诊疗机构发现犬只感染、疑似感染狂犬病或者其他传染病的，应当报告农业农村部门依法进行处理，不得擅自处置。
-/

/- 报告及处置程序。发现条文规定情形时，应报告农业农村部门且不得擅自处置。 -/
def requiredReportCompliant (reportedToAgriculturalDepartment noSelfDisposal : Bool) : Bool := reportedToAgriculturalDepartment && noSelfDisposal
theorem requiredReportCompliantBoundary (v : Bool) : requiredReportCompliant v true = v := by cases v <;> rfl
example : requiredReportCompliant true true = true := by decide
example : requiredReportCompliant false true = false := by decide

/- 原文
第三十六条　违反本条例第十五条第二款规定，未经登记饲养犬只的，由公安机关责令限期办理登记，每只处二百元罚款；逾期未补办登记的，每只处五百元罚款，并收容犬只。
违反本条例第十五条第三款规定，饲养禁养犬的，由公安机关每只处一千元罚款，并收容犬只。
-/

/- 未登记饲养罚款。仅取第一款。外部确认未经登记饲养及逾期仍未补办的事实，分别核对初次处罚和逾期处罚的每只金额，不计算两次累计金额。 -/
def unregisteredFine (unregistered overdueAndStillUnregistered : Bool) : Option Nat :=
  if !unregistered then none else if overdueAndStillUnregistered then some 500 else some 200

theorem unregisteredFineBoundary : unregisteredFine true true = some 500 := rfl

example : unregisteredFine true false = some 200 := rfl
example : unregisteredFine false false = none := rfl
example : unregisteredFine true true ≠ some 200 := by decide

/- 原文
第三十七条　违反本条例第十六条第一款规定，饲养犬只超过限养数量的，由公安机关每只处二百元罚款，并收容超养的犬只。
-/

/- 超养罚款。按超养犬只每只二百元计算。 -/
def excessDogFine (n : Nat) := n * 200
theorem excessDogFineBoundary : excessDogFine 1 = 200 := by decide
example : excessDogFine 2 = 400 := by decide
example : excessDogFine 0 ≠ 200 := by decide

end LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市养犬管理条例»

import Std

/- 《随州市城区燃放烟花爆竹管理条例》
随州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032aef0942885
-/

namespace LocalLaw.«湖北省».«随州市».«随州市城区燃放烟花爆竹管理条例»

/- 原文
第一条　为加强燃放烟花爆竹管理，保障公共安全和公民人身、财产安全，保护和改善生态环境和生活环境，根据《中华人民共和国生态环境法典》、《中华人民共和国治安管理处罚法》、《烟花爆竹安全管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。条例保护生态环境、生活环境及人身财产安全。 -/
def environment_is_stated_purpose_applies (environment populationAndProperty : Bool) : Bool := environment || populationAndProperty
theorem environment_is_stated_purpose (s : Bool) : environment_is_stated_purpose_applies true s = true := by simp [environment_is_stated_purpose_applies]
example : environment_is_stated_purpose_applies true false = true := by decide
example : environment_is_stated_purpose_applies false false = false := by decide

/- 原文
第二条　本市城区禁止燃放烟花爆竹，具体范围由市人民政府划定并向社会公开。
-/

/- 禁放范围公开。市政府划定城区禁放范围并公开。 -/
def designation_requires_disclosure_applies (designated disclosed : Bool) : Bool := designated && disclosed
theorem designation_requires_disclosure (d : Bool) : designation_requires_disclosure_applies false d = false := by simp [designation_requires_disclosure_applies]
example : designation_requires_disclosure_applies true true = true := by decide
example : designation_requires_disclosure_applies true false = false := by decide

/- 原文
第三条　在禁止燃放烟花爆竹区域内，禁止生产、经营、储存烟花爆竹。
禁止非法经由道路运输烟花爆竹，禁止携带烟花爆竹搭乘公共交通工具。
-/

/- 禁放区经营限制。禁放区域内禁止经营烟花爆竹。 -/
def sale_ban_requires_zone_applies (inZone sellsFireworks : Bool) : Bool := inZone && sellsFireworks
theorem sale_ban_requires_zone (s : Bool) : sale_ban_requires_zone_applies false s = false := by simp [sale_ban_requires_zone_applies]
example : sale_ban_requires_zone_applies true true = true := by decide
example : sale_ban_requires_zone_applies false true = false := by decide

/- 原文
第四条　本条例由市人民政府组织实施。
县（市、区）人民政府、高新区管委会负责所辖区域内禁止燃放烟花爆竹工作的组织领导。
-/

/- 辖区组织领导。县级政府和高新区管委会负责其所辖区域的组织领导。 -/
def local_leadership_requires_jurisdiction_applies (localAuthority withinJurisdiction : Bool) : Bool := localAuthority && withinJurisdiction
theorem local_leadership_requires_jurisdiction (a : Bool) : local_leadership_requires_jurisdiction_applies a false = false := by simp [local_leadership_requires_jurisdiction_applies]
example : local_leadership_requires_jurisdiction_applies true true = true := by decide
example : local_leadership_requires_jurisdiction_applies true false = false := by decide

/- 原文
第五条　公安机关是禁止燃放烟花爆竹工作的主管部门，负责禁止燃放烟花爆竹的公共安全管理工作。
负有应急管理、生态环境、城市管理、市场监督管理等职责的部门和组织，按照各自的职责配合公安机关做好禁止燃放烟花爆竹的工作。
-/

/- 部门配合。具有相关管理职责的部门和组织依职责配合公安机关。 -/
def support_follows_assigned_duties_applies (listedFunction withinDuties : Bool) : Bool := listedFunction && withinDuties
theorem support_follows_assigned_duties (f : Bool) : support_follows_assigned_duties_applies f false = false := by simp [support_follows_assigned_duties_applies]
example : support_follows_assigned_duties_applies true true = true := by decide
example : support_follows_assigned_duties_applies true false = false := by decide

/- 原文
第六条　禁止燃放烟花爆竹区域内的乡镇人民政府、街道办事处、村（居）民委员会、机关以及其他企事业单位和组织应当履行其辖区、单位禁止燃放烟花爆竹管理职责，设置禁鞭标识，深入开展禁止燃放烟花爆竹宣传教育，及时制止、劝阻违反本条例的行为。
禁止燃放烟花爆竹区域内的宾馆、饭店等经营单位应当告知有关人员禁止燃放烟花爆竹管理规定，及时劝阻、举报违反本条例的行为。
-/

/- 经营单位告知。禁放区宾馆、饭店等经营单位须告知有关人员管理规定。 -/
def operator_notice_requires_zone_applies (operator inZone : Bool) : Bool := operator && inZone
theorem operator_notice_requires_zone (o : Bool) : operator_notice_requires_zone_applies o false = false := by simp [operator_notice_requires_zone_applies]
example : operator_notice_requires_zone_applies true true = true := by decide
example : operator_notice_requires_zone_applies true false = false := by decide

/- 原文
第八条　监护人应当履行教育和管理的监护职责，引导被监护人遵守禁止燃放烟花爆竹管理规定。
-/

/- 监护教育管理。监护人应通过教育和管理引导被监护人遵守规定。 -/
def guardian_guidance_requires_management_applies (educates manages : Bool) : Bool := educates && manages
theorem guardian_guidance_requires_management (e : Bool) : guardian_guidance_requires_management_applies e false = false := by simp [guardian_guidance_requires_management_applies]
example : guardian_guidance_requires_management_applies true true = true := by decide
example : guardian_guidance_requires_management_applies true false = false := by decide

/- 原文
第九条　在禁止燃放烟花爆竹区域内燃放烟花爆竹的，由公安机关依法责令停止燃放、收缴其烟花爆竹、予以警告或者罚款，并可以实施信用惩戒，纳入社会诚信档案。
在禁止燃放烟花爆竹区域内的宾馆、饭店等公共场所燃放烟花爆竹，宾馆、饭店等经营单位未履行本条例第六条第二款规定责任的，除对违法燃放者进行处罚外，对场所经营责任人并处罚款。
-/

/- 经营责任人并罚。禁放区公共场所发生违法燃放且经营单位未履行第六条第二款责任时，对经营责任人并处罚款。 -/
def venue_fine_requires_duty_failure_applies (incident failedDuty : Bool) : Bool := incident && failedDuty
theorem venue_fine_requires_duty_failure (i : Bool) : venue_fine_requires_duty_failure_applies i false = false := by simp [venue_fine_requires_duty_failure_applies]
example : venue_fine_requires_duty_failure_applies true true = true := by decide
example : venue_fine_requires_duty_failure_applies true false = false := by decide

/- 原文
第十一条　被监护人违反本条例规定燃放烟花爆竹的，责令监护人对被监护人进行教育；造成国家、集体、个人财产损失或其他人身伤害的，由其监护人依法承担民事赔偿责任。
-/

/- 责令监护人教育的触发条件。被监护人违反本条例规定燃放烟花爆竹时责令监护人教育，不以损害发生为前提。民事赔偿另核。 -/
def educationOrder (isWard prohibitedDischarge _damage : Bool) : Bool :=
  isWard && prohibitedDischarge

theorem educationOrder_iff (w v d : Bool) :
    educationOrder w v d = true ↔ w = true ∧ v = true := by
  simp [educationOrder]

example : educationOrder true true false = true := by rfl
example : educationOrder true true true = true := by rfl
example : educationOrder false true true = false := by rfl
example : educationOrder true false true = false := by rfl

/- 原文
第十二条　在禁止燃放烟花爆竹区域内生产、经营、储存烟花爆竹的，由应急管理、市场监督管理、公安等部门按照各自职责依法处理。
-/

/- 按职责处理。有关部门按各自职责依法处理禁放区生产、经营、储存行为。 -/
def department_handling_requires_competence_applies (coveredIncident competent : Bool) : Bool := coveredIncident && competent
theorem department_handling_requires_competence (i : Bool) : department_handling_requires_competence_applies i false = false := by simp [department_handling_requires_competence_applies]
example : department_handling_requires_competence_applies true true = true := by decide
example : department_handling_requires_competence_applies true false = false := by decide

/- 原文
第十六条　在禁止燃放烟花爆竹管理工作中负有职责的单位、部门及其工作人员，有下列行为之一的，由其上级行政管理部门或监察机关责令改正；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）不履行禁止燃放烟花爆竹管理职责的；
（二）对举报人的举报不受理、不及时调查处理的；
（三）违法实施行政处罚的；
（四）徇私枉法、以权谋私、贪污受贿的；
（五）其他违法行为。
-/

/- 责令改正。负有职责者不履行管理职责时，由上级行政管理部门或监察机关责令改正。 -/
def correction_requires_duty_holder_applies (dutyHolder omission : Bool) : Bool := dutyHolder && omission
theorem correction_requires_duty_holder (o : Bool) : correction_requires_duty_holder_applies false o = false := by simp [correction_requires_duty_holder_applies]
example : correction_requires_duty_holder_applies true true = true := by decide
example : correction_requires_duty_holder_applies false true = false := by decide

/- 原文
第十七条　重大节庆活动确需在禁止燃放烟花爆竹区域内燃放烟花爆竹的，由市人民政府决定并予以公告。
-/

/- 决定与公告。符合重大节庆确需条件的，由市政府决定并公告。 -/
def festival_decision_requires_announcement_applies (cityDecision announced : Bool) : Bool := cityDecision && announced
theorem festival_decision_requires_announcement (d : Bool) : festival_decision_requires_announcement_applies d false = false := by simp [festival_decision_requires_announcement_applies]
example : festival_decision_requires_announcement_applies true true = true := by decide
example : festival_decision_requires_announcement_applies true false = false := by decide

/- 原文
第十八条　在禁止燃放烟花爆竹区域内施放电子礼炮、燃放孔明灯等的，参照燃放烟花爆竹管理。
-/

/- 参照管理范围。禁放区域内电子礼炮和孔明灯等参照管理。 -/
def analogous_management_requires_zone_applies (inZone listedAct : Bool) : Bool := inZone && listedAct
theorem analogous_management_requires_zone (a : Bool) : analogous_management_requires_zone_applies false a = false := by simp [analogous_management_requires_zone_applies]
example : analogous_management_requires_zone_applies true true = true := by decide
example : analogous_management_requires_zone_applies false true = false := by decide

/- 原文
第十九条　本条例自2017年3月1日起施行。
-/

/- 施行日。原文规定自2017年3月1日施行，日期采用年月日八位编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def firework_ordinance_start_applies (date : Nat) : Bool := 20170301 ≤ date
theorem firework_ordinance_start  : firework_ordinance_start_applies 20170301 = true := by simp [firework_ordinance_start_applies]
example : firework_ordinance_start_applies 20170301 = true := by decide
example : firework_ordinance_start_applies 20170228 = false := by decide

end LocalLaw.«湖北省».«随州市».«随州市城区燃放烟花爆竹管理条例»

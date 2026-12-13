import Std

/- 《襄阳市文明行为促进条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市文明行为促进条例»

/- 原文
第四十条　因违反本条例规定应当受到行政罚款处罚，违法行为人自愿参加相关社会服务的，有关行政执法部门可以安排其参加相应的社会服务，并根据违法行为人完成社会服务的情况，依法减轻或者免除对违法行为人的罚款处罚。
-/

/- 违反文明行为促进条例的罚款。应受罚款且自愿参加相关社会服务时，执法部门可安排服务，并按完成情况依法减免罚款。 -/
def mayArrangeService (fineDue voluntary : Bool) : Bool :=
  fineDue && voluntary

theorem noArrangementWithoutConsent : mayArrangeService true false = false := by decide

example : mayArrangeService true true = true := by decide
example : mayArrangeService false true = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市文明行为促进条例»


/- 《襄阳市文明行为促进条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市文明行为促进条例».Extra6

/- 原文
第六条　发展改革、财政、教育、公安、卫生健康、民政、城市管理、交通运输、农业农村、商务、文化和旅游、市场监督管理等部门，工会、共青团、妇联等群团组织，按照各自职责做好文明行为促进相关工作。
-/

/- 文明行为促进的部门及群团组织职责。列举主体依法按各自职责做好文明行为促进相关工作；未枚举主体由外部确认是否属于该条部门或群团组织。 -/
inductive PromotionBody where
  | developmentReform | finance | education | publicSecurity | health | civilAffairs
  | urbanManagement | transport | agriculture | commerce | cultureTourism
  | marketRegulation | tradeUnion | youthLeague | womensFederation
  | otherDepartment | otherMassOrganization | unrelated

def coveredPromotionBody : PromotionBody → Bool → Bool
  | .otherDepartment, recognized | .otherMassOrganization, recognized => recognized
  | .unrelated, _ => false
  | _, _ => true

def owesPromotionWork (body : PromotionBody) (recognized withinRemit : Bool) : Bool :=
  coveredPromotionBody body recognized && withinRemit

theorem listed_body_duty_within_remit (body : PromotionBody) (recognized : Bool)
    (covered : coveredPromotionBody body recognized = true) :
    owesPromotionWork body recognized true = true := by
  simp [owesPromotionWork, covered]

example : owesPromotionWork .tradeUnion false true = true := by decide
example : owesPromotionWork .education false false = false := by decide
example : owesPromotionWork .otherMassOrganization false true = false := by decide

/- 原文
第十七条　鼓励无偿献血和捐献造血干细胞、遗体、人体器官（组织）的行为。献血者、捐献者及其配偶和直系血亲等亲属在临床用血、造血干细胞移植、人体器官（组织）移植等方面有权依法获得优先或者优惠待遇，尊重和保护捐献人的捐献意愿、捐献行为和人格尊严。
-/

/- 捐献人的意愿、行为和人格尊严的保护要求。对已确认适用本条的保护事项，分别核查捐献人的意愿、行为、人格尊严是否受到尊重和保护。 -/
structure DonorSafeguards where
  wishesRespected : Bool
  wishesProtected : Bool
  conductRespected : Bool
  conductProtected : Bool
  dignityRespected : Bool
  dignityProtected : Bool

def meetsDonorSafeguards (s : DonorSafeguards) : Bool :=
  s.wishesRespected && s.wishesProtected && s.conductRespected &&
  s.conductProtected && s.dignityRespected && s.dignityProtected

theorem dignity_protection_required (s : DonorSafeguards)
    (missing : s.dignityProtected = false) : meetsDonorSafeguards s = false := by
  simp [meetsDonorSafeguards, missing]

example : meetsDonorSafeguards ⟨true, true, true, true, true, true⟩ = true := by decide
example : meetsDonorSafeguards ⟨true, true, true, true, true, false⟩ = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市文明行为促进条例».Extra6

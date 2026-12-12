import Std

/- 《淮安市养犬管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-10-01，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市养犬管理条例»

/- 原文
第六条　居民委员会、村民委员会协助做好养犬管理工作，调解养犬纠纷，可以依法组织制定养犬公约并监督实施。
物业服务人应当对本物业管理区域内的违法养犬行为进行劝阻、制止，对犬只扰民、伤人等情况予以记录，并及时向公安机关报告。未委托物业服务人实施物业管理的，由所在的居民委员会、村民委员会进行劝阻、制止、记录、报告。
-/

/- 物业管理区域内养犬事件的处置主体。对违法养犬进行劝阻、制止，对犬只扰民、伤人等情况记录并及时报告。委托物业服务人时由其办理，未委托时由所在居民委员会或村民委员会办理。 -/
inductive ResponsibleParty where
  | propertyManager
  | localCommittee
  deriving DecidableEq

def incidentDuties (managerEngaged unlawfulKeeping disturbanceOrInjury : Bool) :
    Option ResponsibleParty × Option ResponsibleParty :=
  let party : ResponsibleParty := if managerEngaged then .propertyManager else .localCommittee
  (if unlawfulKeeping then some party else none,
   if disturbanceOrInjury then some party else none)

theorem local_committee_handles_both_without_manager :
    incidentDuties false true true = (some .localCommittee, some .localCommittee) := by decide

example : incidentDuties true false true = (none, some .propertyManager) := by decide
example : incidentDuties false true false = (some .localCommittee, none) := by decide
example : incidentDuties true false false = (none, none) := by decide

/- 原文
第二十条　携带外地犬只进入本市的，应当遵守本条例规定，并持有有效的犬只免疫、检疫证明。停留时间超过九十日的，依照本条例规定办理登记手续。
-/

/- 外地犬只入市证明与超过九十日的登记要求。持有有效的犬只免疫和检疫证明。停留超过九十日时，还须按条例办理登记。模型只判断本条列明的证明和登记。 -/
def visitDocumentsComplete (stayDays : Nat)
    (immunizationCertificate quarantineCertificate registered : Bool) : Bool :=
  immunizationCertificate && quarantineCertificate && (decide (stayDays ≤ 90) || registered)

theorem long_stay_requires_registration_with_certificates (days : Nat)
    (longStay : 90 < days) : visitDocumentsComplete days true true false = false := by
  have beyondLimit : ¬ days ≤ 90 := Nat.not_le.mpr longStay
  simp [visitDocumentsComplete, beyondLimit]

example : visitDocumentsComplete 90 true true false = true := by decide
example : visitDocumentsComplete 91 true true true = true := by decide
example : visitDocumentsComplete 90 true false true = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市养犬管理条例»

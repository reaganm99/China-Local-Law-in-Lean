import Std

/- 《江苏省社区矫正工作条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
-/

namespace LocalLaw.«江苏省».«本级».«江苏省社区矫正工作条例»

/- 原文
第四条　县级以上地方人民政府对本行政区域内社区矫正工作负责，将社区矫正工作纳入国民经济和社会发展规划，健全完善社区矫正工作体制机制，保障社区矫正工作场所、人员和经费，鼓励和支持社会力量参与社区矫正工作。
乡镇人民政府、街道办事处按照职责做好社区矫正相关工作。
-/

/- 县级以上地方人民政府的规划和资源保障。县级以上地方人民政府应将社区矫正工作纳入发展规划，并保障场所、人员和经费。 -/
def planningAndResourcesProvided (inPlan premises staff funding : Bool) : Prop :=
  inPlan = true ∧ premises = true ∧ staff = true ∧ funding = true

theorem planning_and_resources_include_staff_and_funding
    (inPlan premises staff funding : Bool)
    (provided : planningAndResourcesProvided inPlan premises staff funding) :
    staff = true ∧ funding = true :=
  provided.2.2

example : planningAndResourcesProvided true true true true := by unfold planningAndResourcesProvided; decide
example : ¬ planningAndResourcesProvided true true true false := by unfold planningAndResourcesProvided; decide

/- 原文
第十二条　社区矫正机构工作人员、社区矫正专职社会工作者应当严格遵守宪法和法律，忠于职守，严守纪律，清正廉洁。
社区矫正机构工作人员、社区矫正专职社会工作者和其他参与社区矫正工作的人员，依法开展社区矫正工作，其人身安全和职业尊严受法律保护。
-/

/- 依法开展社区矫正工作的人员权益。依法开展社区矫正工作的机构工作人员、专职社会工作者和其他参与人员的人身安全和职业尊严受法律保护。 -/
def workerProtectionApplies
    (agencyWorker dedicatedSocialWorker otherParticipant lawfulWork : Bool) : Prop :=
  lawfulWork = true ∧
    (agencyWorker = true ∨ dedicatedSocialWorker = true ∨ otherParticipant = true)

theorem lawful_other_participant_is_covered
    (agencyWorker dedicatedSocialWorker otherParticipant lawfulWork : Bool)
    (participates : otherParticipant = true) (lawful : lawfulWork = true) :
    workerProtectionApplies agencyWorker dedicatedSocialWorker otherParticipant lawfulWork :=
  ⟨lawful, Or.inr (Or.inr participates)⟩

example : workerProtectionApplies false false true true := by unfold workerProtectionApplies; decide
example : ¬ workerProtectionApplies false false false true := by unfold workerProtectionApplies; decide
example : ¬ workerProtectionApplies true false false false := by unfold workerProtectionApplies; decide

end LocalLaw.«江苏省».«本级».«江苏省社区矫正工作条例»

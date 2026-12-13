import Std

/- 《鹤壁市文明行为促进条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市文明行为促进条例»

/- 原文
第十四条　公民应当文明饲养宠物，遵守以下规定：
（一）做好宠物日常管理，不干扰他人正常生活；
（二）携带宠物出户采取必要的安全和卫生措施；
（三）不携带宠物进入禁止宠物入内的公共场所；
（四）不饲养藏獒等烈性犬种和其他具有危险性的宠物。
-/

/- 携带宠物出户。出户须采取必要安全和卫生措施，且不得进入禁止宠物入内的公共场所。 -/
def outingCompliant (outside safety hygiene prohibitedVenue : Bool) : Bool :=
  !outside || (safety && hygiene && !prohibitedVenue)

theorem prohibitedVenueFails (safety hygiene : Bool) :
    outingCompliant true safety hygiene true = false := by
  cases safety <;> cases hygiene <;> decide

example : outingCompliant true true true false = true := by decide
example : outingCompliant true true false false = false := by decide

/- 原文
第三十九条　违反本条例规定应当受到行政处罚，违法行为人自愿参加并完成与文明行为促进工作相关社会服务的，行政执法部门可以依法从轻、减轻或者不予处罚。
-/

/- 完成文明行为促进社会服务后的行政处罚裁量。本应受行政处罚且自愿参加并完成相关社会服务的，可以依法从轻、减轻或不予处罚。 -/
def discretionaryRelief (punishable voluntary relevant finished : Bool) : Bool :=
  punishable && voluntary && relevant && finished

theorem unfinishedServiceInsufficient (punishable voluntary relevant : Bool) :
    discretionaryRelief punishable voluntary relevant false = false := by
  cases punishable <;> cases voluntary <;> cases relevant <;> decide

example : discretionaryRelief true true true true = true := by decide
example : discretionaryRelief true false true true = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市文明行为促进条例»


/- 《鹤壁市文明行为促进条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市文明行为促进条例».Extra4

/- 原文
第四条　文明行为促进工作在党委的统一领导下，政府组织推进，部门各负其责，社会共同参与，形成共建、共治、共享的长效机制。
-/

/- 文明行为促进工作的领导、组织、分工、参与及机制。党委统一领导，政府组织推进，部门各负其责，社会共同参与，形成共建共治共享的长效机制。 -/
def promotionFramework
    (partyLeadership governmentPromotion departmentalResponsibility socialParticipation
      jointBuilding jointGovernance jointBenefits lastingMechanism : Bool) : Bool :=
  partyLeadership && governmentPromotion && departmentalResponsibility && socialParticipation &&
    jointBuilding && jointGovernance && jointBenefits && lastingMechanism

theorem promotion_requires_department_responsibility
    (lead organize participate build govern benefit lasting : Bool) :
    promotionFramework lead organize false participate build govern benefit lasting = false := by
  simp [promotionFramework]

example : promotionFramework true true true true true true true true = true := rfl
example : promotionFramework true true false true true true true true = false := rfl

/- 原文
第十七条　学习和尊重中华文明史和中国革命史，崇尚和捍卫杰出历史人物、英雄烈士和模范人物。
-/

/- 两类历史与三类人物的行为规范。学习和尊重中华文明史及中国革命史，并对杰出历史人物、英雄烈士和模范人物均予以崇尚和捍卫。 -/
structure HistoryConduct where
  studies : Bool
  respects : Bool

structure FigureConduct where
  honors : Bool
  defends : Bool

def historicalCivicConduct (civilization revolution : HistoryConduct)
    (historicalFigures martyrs roleModels : FigureConduct) : Bool :=
  civilization.studies && civilization.respects && revolution.studies && revolution.respects &&
    historicalFigures.honors && historicalFigures.defends && martyrs.honors && martyrs.defends &&
    roleModels.honors && roleModels.defends

theorem honoring_without_defending_martyrs_is_insufficient
    (civilization revolution : HistoryConduct) (historicalFigures roleModels : FigureConduct) :
    historicalCivicConduct civilization revolution historicalFigures ⟨true, false⟩ roleModels =
      false := by
  simp [historicalCivicConduct]

example : historicalCivicConduct ⟨true, true⟩ ⟨true, true⟩
    ⟨true, true⟩ ⟨true, true⟩ ⟨true, true⟩ = true := rfl
example : historicalCivicConduct ⟨true, true⟩ ⟨true, true⟩
    ⟨true, true⟩ ⟨true, false⟩ ⟨true, true⟩ = false := rfl

end LocalLaw.«河南省».«鹤壁市».«鹤壁市文明行为促进条例».Extra4


/- 《鹤壁市文明行为促进条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市文明行为促进条例».Extra21

/- 原文
第二十一条　倡导和鼓励公民无偿献血，捐献造血干细胞和人体器官。
-/

/- 公民捐献的倡导与鼓励。倡导和鼓励公民无偿献血、捐献造血干细胞及人体器官。 -/
inductive DonationCategory where
  | blood | hematopoieticStemCells | humanOrgan | other

def donationEncouraged (citizen unpaidBloodDonation : Bool) (donation : DonationCategory) : Bool :=
  citizen && match donation with
  | .blood => unpaidBloodDonation
  | .hematopoieticStemCells | .humanOrgan => true
  | .other => false

theorem unpaidBloodDonationAdvocacyIff (citizen unpaidBloodDonation : Bool) :
    donationEncouraged citizen unpaidBloodDonation .blood = true ↔
      citizen = true ∧ unpaidBloodDonation = true := by
  simp [donationEncouraged, Bool.and_eq_true]

example : donationEncouraged true true .blood = true := by decide
example : donationEncouraged true false .blood = false := by decide
example : donationEncouraged true true .hematopoieticStemCells = true := by decide
example : donationEncouraged true true .humanOrgan = true := by decide
example : donationEncouraged true true .other = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市文明行为促进条例».Extra21

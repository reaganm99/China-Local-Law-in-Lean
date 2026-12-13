import Std

/- 《铜陵市文明行为促进条例》
铜陵市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市文明行为促进条例»

/- 原文
第十三条　个体工商户和其他经营者应当自觉文明经营：
（一）诚信经营、公平竞争，自觉履行法定和约定义务；
（二）保持门前清洁卫生，不违反规定摆摊设点、出店经营；
（三）在商业经营活动中不违反规定使用高音喇叭或者通过其他高噪音的方式招揽顾客；
（四）遵守法律、法规规定的其他文明经营行为规范。
-/

/- 第二项门前卫生、违规设摊及出店经营。对个体工商户和其他经营者，以门前清洁且无违规设摊或出店经营表述第二项合规。 -/
def StorefrontCompliant (operator clean irregularStall irregularStreetTrading : Bool) : Prop :=
  operator = true → clean = true ∧ irregularStall = false ∧ irregularStreetTrading = false

theorem storefront_stall_defeats_compliance (operator clean irregularStall irregularStreetTrading : Bool)
    (hOperator : operator = true) (hStall : irregularStall = true) :
    ¬ StorefrontCompliant operator clean irregularStall irregularStreetTrading := by
  intro compliant
  have hNoStall := (compliant hOperator).2.1
  rw [hStall] at hNoStall
  contradiction

example : StorefrontCompliant true true false false := by
  unfold StorefrontCompliant
  decide

example : ¬ StorefrontCompliant true true true false := by
  unfold StorefrontCompliant
  decide

/- 原文
第三十三条　任何单位和个人有权对文明行为促进工作提出意见和建议，投诉、举报违反本条例的行为以及不履行工作职责的部门和单位。
负责处理投诉、举报的部门应当依法及时处理、答复，并为投诉、举报人保密。
-/

/- 第二款投诉举报处理职责。负有处理职责的部门对投诉或者举报应依法及时处理、答复，并为投诉举报人保密。 -/
def ComplaintHandlingCompliant
    (responsible complaint report lawfulTimelyHandling lawfulTimelyReply confidential : Bool) : Prop :=
  responsible = true → (complaint = true ∨ report = true) →
    lawfulTimelyHandling = true ∧ lawfulTimelyReply = true ∧ confidential = true

theorem report_requires_confidentiality
    (responsible complaint report lawfulTimelyHandling lawfulTimelyReply confidential : Bool)
    (hResponsible : responsible = true) (hReport : report = true)
    (hCompliant : ComplaintHandlingCompliant responsible complaint report
      lawfulTimelyHandling lawfulTimelyReply confidential) :
    confidential = true :=
  (hCompliant hResponsible (Or.inr hReport)).2.2

example : ComplaintHandlingCompliant true false true true true true := by
  unfold ComplaintHandlingCompliant
  decide

example : ¬ ComplaintHandlingCompliant true false true true true false := by
  unfold ComplaintHandlingCompliant
  decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市文明行为促进条例»


/- 《铜陵市文明行为促进条例》
铜陵市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市文明行为促进条例».Extra16

/- 原文
第十六条　鼓励公民参与无偿献血和自愿捐献造血干细胞、人体（遗体）组织及器官的行为。
-/

/- 公民捐献鼓励范围。鼓励公民无偿献血和自愿捐献造血干细胞、人体或遗体组织及器官。 -/
inductive DonationKind where
  | blood | stemCells | humanOrCadaverTissueAndOrgans | other
def encouragesCitizenDonation (citizen unpaid voluntary : Bool) (kind : DonationKind) : Bool :=
  citizen && match kind with
  | .blood => unpaid
  | .stemCells | .humanOrCadaverTissueAndOrgans => voluntary
  | .other => false
theorem organAndTissueDonationVoluntaryIff (citizen unpaid voluntary : Bool) :
    encouragesCitizenDonation citizen unpaid voluntary .humanOrCadaverTissueAndOrgans = true ↔
    citizen = true ∧ voluntary = true := by
  simp [encouragesCitizenDonation, Bool.and_eq_true]
example : encouragesCitizenDonation true true false .blood = true := by decide
example : encouragesCitizenDonation true false true .blood = false := by decide
example : encouragesCitizenDonation true true false .stemCells = false := by decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市文明行为促进条例».Extra16

import Std

/- 《宁夏回族自治区司法鉴定管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-09-23，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区司法鉴定管理条例»

/- 原文
第十三条　司法鉴定许可证件自颁发之日起五年内有效。有效期届满需要延续的，司法鉴定机构、司法鉴定人应当在届满三十日前提出延续申请。
司法鉴定许可证件的登记事项发生变化的，司法鉴定机构、司法鉴定人应当及时提出变更申请。
司法鉴定许可证件延续、变更的，执行本条例第九条、第十条、第十二条的规定。
-/

/- 第一款续期申请期限、第二款登记事项变更。以申请日距有效期届满的天数表示续期申请期限；登记事项变化触发及时提出变更申请的要求。 -/
def article13ApplicationDuties
    (needsRenewal registrationChanged timelyChangeApplication : Bool)
    (daysBeforeExpiry : Nat) : Prop :=
  (needsRenewal = true → 30 ≤ daysBeforeExpiry) ∧
    (registrationChanged = true → timelyChangeApplication = true)

theorem article13_renewal_and_change (timelyChangeApplication : Bool)
    (daysBeforeExpiry : Nat) :
    article13ApplicationDuties true true timelyChangeApplication daysBeforeExpiry ↔
      30 ≤ daysBeforeExpiry ∧ timelyChangeApplication = true := by
  simp [article13ApplicationDuties]

example : article13ApplicationDuties true true true 30 := by
  unfold article13ApplicationDuties
  decide

example : ¬ article13ApplicationDuties true true true 29 := by
  unfold article13ApplicationDuties
  decide

example : ¬ article13ApplicationDuties false true false 0 := by
  unfold article13ApplicationDuties
  decide

/- 原文
第三十六条　自治区人民政府司法行政部门按年度编制司法鉴定机构、司法鉴定人名册并予以公告，名册实行动态管理。
对增加、依法注销或者撤销登记的司法鉴定机构、司法鉴定人，应当及时更新电子名册并向社会公告。
-/

/- 第二款。增加、依法注销或撤销登记时，及时更新电子名册并向社会公告。 -/
def article36RosterDuties
    (added lawfullyCancelled revoked timelyUpdated publiclyAnnounced : Bool) : Prop :=
  (added = true ∨ lawfullyCancelled = true ∨ revoked = true) →
    timelyUpdated = true ∧ publiclyAnnounced = true

theorem article36_cancellation_requires_update_and_notice
    (added revoked timelyUpdated publiclyAnnounced : Bool) :
    article36RosterDuties added true revoked timelyUpdated publiclyAnnounced ↔
      timelyUpdated = true ∧ publiclyAnnounced = true := by
  simp [article36RosterDuties]

example : article36RosterDuties true false false true true := by
  simp [article36RosterDuties]

example : ¬ article36RosterDuties false false true true false := by
  simp [article36RosterDuties]

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区司法鉴定管理条例»

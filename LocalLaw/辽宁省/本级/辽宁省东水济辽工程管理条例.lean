import Std

/- 《辽宁省东水济辽工程管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省东水济辽工程管理条例»

/- 原文
第八条　任何单位和个人对危害工程安全等违法行为均有权举报。有关部门应当公布举报电话、电子邮箱等，接到举报后及时调查处理，并向举报人反馈，为其保密。
对工程管理做出突出贡献的单位和个人，由有关部门给予表彰或者奖励。
工程保护
-/

/- 工程管理贡献表彰。有关部门对作出突出贡献的单位和个人给予表彰或者奖励 -/
def recognitionDutyMet (outstandingContribution commended awarded : Prop) : Prop :=
  outstandingContribution → commended ∨ awarded

theorem awardMeetsRecognitionDuty (outstandingContribution commended awarded : Prop)
    (h : awarded) : recognitionDutyMet outstandingContribution commended awarded :=
  fun _ => Or.inr h

example : recognitionDutyMet True False True := by
  unfold recognitionDutyMet
  decide

example : ¬ recognitionDutyMet True False False := by
  unfold recognitionDutyMet
  decide

/- 原文
第二十条　出现严重危害供水工程及其附属设施安全等紧急情况抢修、抢险，需要使用相邻土地或者设施的，工程管理单位可以先行使用，但应当及时告知该土地或者设施的所有权人、使用权人，并于事后恢复原状或者依法办理相关手续。需要采伐林木的，可以先行采伐，但应当自紧急情况结束之日起十五日内报告林业草原主管部门，并依法补办相关手续；造成损失的，应当依法予以补偿。
水量调配
-/

/- 相邻土地或设施先行使用的告知和事后处理。紧急先行使用相邻土地或设施后，须及时告知所有权人、使用权人，并恢复原状或者依法办理相关手续 -/
def adjacentUseDutiesMet
    (used ownerNotifiedInTime userNotifiedInTime restored proceduresCompleted : Prop) : Prop :=
  used → ownerNotifiedInTime ∧ userNotifiedInTime ∧ (restored ∨ proceduresCompleted)

theorem missingUserNoticeDefeatsCompliance
    (used ownerNotifiedInTime userNotifiedInTime restored proceduresCompleted : Prop)
    (hUsed : used) (hNotice : ¬ userNotifiedInTime) :
    ¬ adjacentUseDutiesMet used ownerNotifiedInTime userNotifiedInTime restored proceduresCompleted :=
  fun h => hNotice (h hUsed).2.1

example : adjacentUseDutiesMet True True True False True := by
  unfold adjacentUseDutiesMet
  decide

example : ¬ adjacentUseDutiesMet True True False True False := by
  unfold adjacentUseDutiesMet
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省东水济辽工程管理条例»

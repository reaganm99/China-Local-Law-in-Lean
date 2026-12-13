import Std

/- 《南昌市人民代表大会议事规则》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287ab3f4373a
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市人民代表大会议事规则»

/- 原文
第五条　市人民代表大会会议有三分之二以上的代表出席，始得举行。
-/

/- 会议出席门槛。出席代表人数达到全体代表人数的三分之二时即满足本条出席门槛。 -/
def meetsMeetingQuorum (present total : Nat) : Prop :=
  2 * total ≤ 3 * present

theorem exactQuorumMeetsThreshold (present total : Nat)
    (boundary : 3 * present = 2 * total) :
    meetsMeetingQuorum present total := by
  unfold meetsMeetingQuorum
  exact Nat.le_of_eq boundary.symm

example : meetsMeetingQuorum 20 30 := by unfold meetsMeetingQuorum; decide
example : ¬ meetsMeetingQuorum 19 30 := by unfold meetsMeetingQuorum; decide

/- 原文
第七条　市人民代表大会常务委员会在市人民代表大会会议举行的15日前，应当将开会日期、地点和建议会议审议的主要事项通知代表，并予以公布。如会议议程草案中列有审议地方性法规草案的，应当将地方性法规草案及其说明同时发给代表。
临时召集的市人民代表大会会议不适用前款有关通知和公布时间的规定。
-/

/- 会议通知和公布期限。常规会议的通知及公布至少提前十五日；临时召集不适用该时限。 -/
def meetsMeetingNoticeTiming (temporary : Bool) (noticeDays publicationDays : Nat) : Prop :=
  temporary = true ∨ (15 ≤ noticeDays ∧ 15 ≤ publicationDays)

theorem shortNoticeRequiresTemporaryMeeting (temporary : Bool) (noticeDays publicationDays : Nat)
    (shortNotice : noticeDays < 15)
    (compliant : meetsMeetingNoticeTiming temporary noticeDays publicationDays) :
    temporary = true := by
  rcases compliant with temporaryMeeting | ⟨enoughNotice, _⟩
  · exact temporaryMeeting
  · exact False.elim (Nat.not_le_of_gt shortNotice enoughNotice)

example : meetsMeetingNoticeTiming true 3 4 := by unfold meetsMeetingNoticeTiming; decide
example : ¬ meetsMeetingNoticeTiming false 15 14 := by unfold meetsMeetingNoticeTiming; decide

end LocalLaw.«江西省».«南昌市».«南昌市人民代表大会议事规则»

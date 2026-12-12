import Std

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
青海省人民代表大会常务委员会 · 索引公布日 2020-03-25，施行日 2020-03-25
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
-/

namespace LocalLaw.«青海省».«本级».«青海省人民代表大会常务委员会任免国家机关工作人员办法»

/- 原文
第二十七条　提请省人大常委会任命、决定任命的国家机关工作人员人选在省人大常委会会议未获通过，提请机关认为必要的，可以提请下次省人大常委会会议任命。经省人大常委会两次会议未获通过的，不得再次提名为同一职务人选。\
-/

/- 任命或决定任命的人选未获通过后的同一职务再次提名。首次会议未通过且提请机关认为必要时，可以提请下次会议；两次未通过后不得再次提名同一职务。 -/
def mayRenominateSameOffice (failedMeetings : Nat) (agencyDeemsNecessary : Bool) : Bool :=
  (failedMeetings == 1) && agencyDeemsNecessary

theorem twoRejectionsBarRenomination (agencyDeemsNecessary : Bool) :
    mayRenominateSameOffice 2 agencyDeemsNecessary = false := rfl

example : mayRenominateSameOffice 1 true = true := rfl
example : mayRenominateSameOffice 1 false = false := rfl

/- 原文
第三十条　任免案应当于省人大常委会会议召开十日前送达省人大常委会办公厅。逾期送达的任免案，可以安排在常委会下一次会议审议。
-/

/- 任免案送达省人大常委会办公厅的期限。送达应至少提前十天，逾期可以安排到下一次会议审议。 -/
def timelyAppointmentDelivery (daysBeforeMeeting : Nat) : Prop :=
  10 ≤ daysBeforeMeeting

def mayDeferForLateDelivery (daysBeforeMeeting : Nat) : Prop :=
  daysBeforeMeeting < 10

theorem timelyAtTenDaysOrMore {daysBeforeMeeting : Nat}
    (enoughTime : 10 ≤ daysBeforeMeeting) :
    timelyAppointmentDelivery daysBeforeMeeting ∧
      ¬ mayDeferForLateDelivery daysBeforeMeeting :=
  ⟨enoughTime, Nat.not_lt_of_ge enoughTime⟩

example : timelyAppointmentDelivery 10 := by unfold timelyAppointmentDelivery; decide
example : ¬ timelyAppointmentDelivery 9 ∧ mayDeferForLateDelivery 9 := by unfold timelyAppointmentDelivery mayDeferForLateDelivery; decide

end LocalLaw.«青海省».«本级».«青海省人民代表大会常务委员会任免国家机关工作人员办法»

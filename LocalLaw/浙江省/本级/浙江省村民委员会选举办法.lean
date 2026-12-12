import Std

/- 《浙江省村民委员会选举办法》
浙江省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-11-26
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
-/

namespace LocalLaw.«浙江省».«本级».«浙江省村民委员会选举办法»

/- 原文
第十三条　村民委员会选举前，应当对下列人员进行登记，列入选民名单：
（一）户籍在本村并且在本村居住的村民；
（二）户籍在本村，不在本村居住，本人表示参加选举的村民；
（三）户籍不在本村，在本村居住一年以上或者在本村从事村务工作一年以上，本人申请参加选举，并经村民会议或者村民代表会议同意参加选举的公民。
已在户籍所在村或者居住村、工作所在村登记为选民的，不得再参加其他地方村民委员会的选举。
-/

/- 三类选民登记及异地重复参选限制。区分本村户籍居住、本村户籍外居且表示参加、外村户籍满足居住或村务年限并申请且获同意，并检查异地登记 -/
def registration (localHousehold localResident expressedIntent : Bool)
    (residenceYears villageWorkYears : Nat)
    (applied villageMeetingConsent representativeMeetingConsent registeredElsewhere : Bool) : Bool :=
  !registeredElsewhere &&
    (if localHousehold then localResident || expressedIntent
     else (decide (1 ≤ residenceYears) || decide (1 ≤ villageWorkYears)) &&
       applied && (villageMeetingConsent || representativeMeetingConsent))

theorem nonlocalRegistrationRequiresOneYear (residenceYears villageWorkYears : Nat) :
    registration false false false residenceYears villageWorkYears true false true false =
      (decide (1 ≤ residenceYears) || decide (1 ≤ villageWorkYears)) := by
  simp [registration]

example : registration false false false 0 1 true true false false = true := rfl
example : registration false false false 1 0 true true false true = false := rfl

/- 原文
第二十八条　经另行选举，应选职位仍未选足，但村民委员会成员已选足三人，不足职位可以空缺。主任未选出的，由副主任主持工作。主任、副主任都未选出的，由村民代表会议在当选的委员中推选一人主持工作。
-/

/- 另行选举后职位仍未选足。成员达到三人时不足职位可以空缺，主任空缺由副主任主持，两职皆空缺由村民代表会议从当选委员中推选 -/
def mayLeaveVacancy (elected : Nat) : Bool :=
  decide (3 ≤ elected)

inductive PresidingArrangement where
  | electedDirector
  | deputyPresides
  | representativesSelectElectedMember

def presidingArrangement (directorElected deputyElected : Bool) : PresidingArrangement :=
  if directorElected then .electedDirector
  else if deputyElected then .deputyPresides
  else .representativesSelectElectedMember

theorem representativesSelectWhenBothOfficesVacant (elected : Nat) (minimum : 3 ≤ elected) :
    mayLeaveVacancy elected = true ∧
    presidingArrangement false false = .representativesSelectElectedMember := by
  simp [mayLeaveVacancy, minimum, presidingArrangement]

example : mayLeaveVacancy 3 = true := rfl
example : mayLeaveVacancy 2 = false := rfl
example : presidingArrangement false true = .deputyPresides := rfl

end LocalLaw.«浙江省».«本级».«浙江省村民委员会选举办法»

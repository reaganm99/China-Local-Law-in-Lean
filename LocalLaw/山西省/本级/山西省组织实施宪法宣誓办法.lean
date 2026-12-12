import Std

/- 《山西省组织实施宪法宣誓办法》
山西省人民代表大会常务委员会 · 索引公布日 2015-11-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4
-/

namespace LocalLaw.«山西省».«本级».«山西省组织实施宪法宣誓办法»

/- 原文
第二条　本省各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者任命、决定任命、批准任命的国家工作人员，以及各级人民政府、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
-/

/- 就职时公开宣誓。条文所列机关依所列方式产生的国家工作人员，在就职时应当公开宣誓。 -/
def publicOathDue (stateWorker coveredSelection takingOffice : Bool) : Bool :=
  stateWorker && coveredSelection && takingOffice

theorem oathRequiresTakingOffice (stateWorker coveredSelection : Bool) :
    publicOathDue stateWorker coveredSelection false = false := by
  cases stateWorker <;> cases coveredSelection <;> rfl

example : publicOathDue true true true = true := rfl
example : publicOathDue true false true = false := rfl

/- 原文
第八条　设区的市、县（市、区）人民代表大会及其常务委员会选举或者任命、决定任命、批准任命的国家工作人员，乡（镇）人民代表大会选举的国家工作人员，在依照法定程序产生后，分别由选举或者任命、决定任命的机关参照本办法组织进行宪法宣誓。
县级以上人民政府及其部门、人民法院、人民检察院以及乡镇人民政府任命的国家工作人员，在就职时进行宪法宣誓，宣誓仪式由任命机关组织。
-/

/- 县级以上有关机关和乡镇政府任命人员的宣誓。对第二款适用范围内任命的国家工作人员，由任命机关在就职时组织宣誓。 -/
def appointmentCeremonyConditions (coveredAppointment takingOffice : Bool)
    (appointingAuthority organizingAuthority : Nat) : Prop :=
  coveredAppointment = true ∧ takingOffice = true ∧ organizingAuthority = appointingAuthority

theorem differentOrganizerFails {coveredAppointment takingOffice : Bool}
    {appointingAuthority organizingAuthority : Nat}
    (h : organizingAuthority ≠ appointingAuthority) :
    ¬ appointmentCeremonyConditions coveredAppointment takingOffice
      appointingAuthority organizingAuthority :=
  fun conditions => h conditions.2.2

example : appointmentCeremonyConditions true true 1 1 := by
  unfold appointmentCeremonyConditions; decide
example : ¬ appointmentCeremonyConditions true true 1 2 := by
  unfold appointmentCeremonyConditions; decide

/- 原文
第九条　宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
宣誓仪式可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由负责组织宣誓仪式的机关指定一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词。
负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对宣誓的具体事项作出规定。
-/

/- 宣誓场所和集体宣誓。场所须庄重严肃并悬挂国旗或者国徽。集体宣誓由组织机关指定一人领誓，领誓人和其他宣誓人须分别符合规定动作。 -/
def groupOathConditions (solemn flag emblem leaderActions groupActions : Bool)
    (designatedLeaders : Nat) : Prop :=
  solemn = true ∧ (flag = true ∨ emblem = true) ∧ designatedLeaders = 1 ∧
    leaderActions = true ∧ groupActions = true

theorem twoLeadersFail (solemn flag emblem leaderActions groupActions : Bool) :
    ¬ groupOathConditions solemn flag emblem leaderActions groupActions 2 :=
  fun h => (by decide : (2 : Nat) ≠ 1) h.2.2.1

example : groupOathConditions true false true true true 1 := by
  unfold groupOathConditions; decide
example : ¬ groupOathConditions true false false true true 1 := by
  unfold groupOathConditions; decide

end LocalLaw.«山西省».«本级».«山西省组织实施宪法宣誓办法»

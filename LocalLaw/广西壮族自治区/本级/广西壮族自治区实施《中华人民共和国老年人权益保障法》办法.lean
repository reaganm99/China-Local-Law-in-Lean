import Std

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国老年人权益保障法》办法»

/- 原文
第二十二条　县级以上人民政府卫生健康、民政、财政、人力资源社会保障、住房城乡建设等有关部门应当按照国家和自治区有关规定，完善独生子女家庭老年人扶助制度，在生活保障、医疗服务、养老服务、住房保障、精神慰藉等方面，对符合条件的独生子女伤残、死亡家庭的老年人给予特别扶助。
独生子女父母年满六十周岁的，患病住院期间，用人单位应当给予其子女每年累计不超过十五天的护理假。护理期间的工资、津贴、补贴和奖金，其用人单位不得扣减。
-/

/- 独生子女住院护理假的年度日数。父母一方年满六十周岁且处于患病住院期间时，以累计不超过十五天核对护理假日数。 -/
def careLeaveWithinLimit (onlyChild parentHospitalized : Bool)
    (parentAge usedDays requestedDays : Nat) : Prop :=
  onlyChild = true ∧ parentHospitalized = true ∧ 60 ≤ parentAge ∧
    usedDays + requestedDays ≤ 15

theorem oneMoreDayAfterFifteenExceedsAnnualLimit (parentAge : Nat) :
    ¬ careLeaveWithinLimit true true parentAge 15 1 := by
  intro eligible
  have withinLimit : 15 + 1 ≤ 15 := eligible.2.2.2
  omega

example : careLeaveWithinLimit true true 60 12 3 := by
  unfold careLeaveWithinLimit
  decide

example : ¬ careLeaveWithinLimit true true 59 12 3 := by
  unfold careLeaveWithinLimit
  decide

/- 原文
第四十条　自治区建立八十周岁以上老年人高龄津贴制度。高龄津贴具体标准由设区的市、县级人民政府根据当地经济社会发展状况规定，并适时调整。
有条件的地方可以根据当地实际降低享受高龄津贴的年龄。
-/

/- 高龄津贴的年龄条件。自治区一般年龄起点为八十周岁。有条件的地方可以降低年龄起点。以有效的地方降低年龄为输入。 -/
def meetsAllowanceAge (age : Nat) (lowerLocalAge : Option Nat) : Prop :=
  80 ≤ age ∨ ∃ threshold, lowerLocalAge = some threshold ∧ threshold < 80 ∧ threshold ≤ age

theorem ageEightyAlwaysMeetsAgeCondition (age : Nat) (lowerLocalAge : Option Nat)
    (oldEnough : 80 ≤ age) : meetsAllowanceAge age lowerLocalAge :=
  Or.inl oldEnough

example : meetsAllowanceAge 75 (some 75) :=
  Or.inr ⟨75, rfl, by decide, by decide⟩

example : ¬ meetsAllowanceAge 79 none := by
  intro eligible
  rcases eligible with standard | ⟨threshold, localAge, _, _⟩
  · omega
  · cases localAge

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国老年人权益保障法》办法»

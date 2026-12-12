import Std

/- 《宁夏回族自治区长城保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-11-30，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区长城保护条例»

/- 原文
第十二条　自治区人民政府应当按照国家长城保护总体规划的要求，划定本行政区域内长城的保护范围和建设控制地带，并予以公布。
自治区人民政府文物主管部门应当将公布的保护范围和建设控制地带依法报备案。
-/

/- 长城保护范围与建设控制地带的划定、公布和备案。自治区政府依据总体规划划定两类区域并公布。自治区文物主管部门依法对已公布的两类区域报备案。 -/
def wallDesignationProcedure
    (followsPlan protectionDesignated controlDesignated published protectionFiled controlFiled : Bool) :
    Bool :=
  followsPlan && protectionDesignated && controlDesignated && published &&
    (protectionFiled && controlFiled)

theorem wallDesignationRequiresBothFilings (plan protection control published a b : Bool)
    (h : wallDesignationProcedure plan protection control published a b = true) :
    a = true ∧ b = true := by
  simp [wallDesignationProcedure] at h
  exact h.2

example : wallDesignationProcedure true true true true true true = true := by decide
example : wallDesignationProcedure true true true true true false = false := by decide

/- 原文
第三十条　长城点段辟为参观游览区的，应当坚持科学规划、原状保护的原则，并具备下列条件：
（一）该长城点段的安全状况适宜公众参观游览;
（二）该长城点段有明确的保护机构，已依法划定保护范围、建设控制地带，并已建立保护标志、档案;
（三）符合国家长城保护总体规划要求。
长城参观游览区的经营性收入应当优先用于长城保护。
在长城参观游览区内举行活动，其人数不得超过核定的容量指标。
-/

/- 长城参观游览区举行活动的容量限制。在参观游览区举行活动，人数不得超过核定容量。 -/
def visitorActivityCapacity (inVisitorArea : Bool) (attendees capacity : Nat) : Prop :=
  inVisitorArea = true → attendees ≤ capacity

theorem visitorActivityExceedingCapacityFails (attendees capacity : Nat)
    (h : capacity < attendees) : ¬ visitorActivityCapacity true attendees capacity := by
  intro compliant
  exact Nat.not_le_of_gt h (compliant rfl)

example : visitorActivityCapacity true 120 120 := by
  intro _
  decide
example : ¬ visitorActivityCapacity true 121 120 := by
  exact visitorActivityExceedingCapacityFails 121 120 (by decide)

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区长城保护条例»

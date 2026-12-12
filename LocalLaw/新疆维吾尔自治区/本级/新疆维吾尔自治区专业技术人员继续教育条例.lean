import Std

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区专业技术人员继续教育条例»

/- 原文
第十一条　继续教育内容包括公需科目和专业科目。
公需科目包括专业技术人员应当普遍掌握的法律法规、理论政策、职业道德、技术信息等基本知识。专业科目包括专业技术人员从事专业技术工作应当掌握的新理论、新知识、新技术、新方法等专业知识。
专业技术人员参加继续教育的时间，每年累计应不少于90学时，其中，专业科目一般不少于总学时的三分之二。
-/

/- 专业技术人员年度继续教育学时。年度继续教育至少九十学时，专业科目通常至少占总学时的三分之二。 -/
def meetsOrdinaryHours (totalHours professionalHours : Nat) : Prop :=
  90 ≤ totalHours ∧ 2 * totalHours ≤ 3 * professionalHours

theorem professionalHours_atLeastSixty (totalHours professionalHours : Nat)
    (h : meetsOrdinaryHours totalHours professionalHours) :
    60 ≤ professionalHours := by
  unfold meetsOrdinaryHours at h
  omega

example : meetsOrdinaryHours 90 60 := by unfold meetsOrdinaryHours; decide
example : ¬ meetsOrdinaryHours 91 60 := by unfold meetsOrdinaryHours; decide

/- 原文
第十七条　从事继续教育的培训机构设立继续教育基地应当具备下列条件：
（一）健全的继续教育组织机构和管理制度；
（二）相适应的教学场所和设施；
（三）必要的经费；
（四）与从事继续教育相适应的师资及管理人员；
（五）法律、法规规定的其他条件。
自治区，州、市（地）人民政府（行政公署）人力资源和社会保障主管部门按照有关规定，对继续教育基地进行认定，并向社会公告。
-/

/- 培训机构设立继续教育基地。设立继续教育基地须具备组织与管理制度、教学场所与设施、经费、师资与管理人员以及适用的其他法定条件。 -/
def satisfiesBaseRequirements
    (organization facilities funding staff otherConditions : Bool) : Prop :=
  organization = true ∧ facilities = true ∧ funding = true ∧
    staff = true ∧ otherConditions = true

theorem baseRequirements_iff_noMissing
    (organization facilities funding staff otherConditions : Bool) :
    satisfiesBaseRequirements organization facilities funding staff otherConditions ↔
      ¬ (organization = false ∨ facilities = false ∨ funding = false ∨
        staff = false ∨ otherConditions = false) := by
  cases organization <;> cases facilities <;> cases funding <;>
    cases staff <;> cases otherConditions <;> simp [satisfiesBaseRequirements]

example : satisfiesBaseRequirements true true true true true := by
  unfold satisfiesBaseRequirements
  decide
example : ¬ satisfiesBaseRequirements true true false true true := by
  unfold satisfiesBaseRequirements
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区专业技术人员继续教育条例»

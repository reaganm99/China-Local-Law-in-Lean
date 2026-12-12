import Std

/- 《宁夏回族自治区人才市场条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-03-26，施行日 2019-03-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人才市场条例»

/- 原文
第八条　设立人才中介服务机构应当具备下列条件:
（一）具有明确的机构名称、业务范围和机构章程； 
（二）有开展中介服务活动的固定场所、设施和相应的资金; 
（三）有三名以上经过岗位培训并取得自治区人民政府人力资源社会保障行政部门颁发的人才中介服务资格证书的专职人员; 
（四）能够独立承担民事责任; 
（五）其他依法应当具备的条件。
-/

/- 人才中介服务机构的设立条件。核查各项设立条件及符合所列培训和资格要求的专职人员数量。 -/
def establishmentConditions (governance premises civilCapacity otherConditions : Bool)
    (qualifiedFullTimeStaff : Nat) : Bool :=
  governance && premises && decide (3 ≤ qualifiedFullTimeStaff) && civilCapacity && otherConditions

theorem personnelShortfall (staff : Nat) (h : staff < 3) :
    establishmentConditions true true true true staff = false := by
  simp [establishmentConditions, Nat.not_le.mpr h]

example : establishmentConditions true true true true 3 = true := by decide
example : establishmentConditions true true true true 2 = false := by decide

/- 原文
第三十一条　人才流动发生争议，当事人有合同约定的，按合同约定处理；当事人没有合同约定的，协商解决；协商不成的，当事人应当在争议发生之日起六十日内，以书面形式向人事、劳动争议仲裁机构申请仲裁；对仲裁不服的，可以向人民法院提起诉讼。
-/

/- 人才流动争议的书面仲裁申请。有合同约定的按约定处理。无合同约定且协商不成时，应自争议发生之日起六十日内书面申请仲裁。 -/
def requiresArbitrationApplication (contractTerms negotiationsFailed : Bool) : Bool :=
  !contractTerms && negotiationsFailed

def followsArbitrationApplicationRule (contractTerms negotiationsFailed written : Bool)
    (elapsedDays : Nat) : Bool :=
  !(requiresArbitrationApplication contractTerms negotiationsFailed) ||
    (written && decide (elapsedDays ≤ 60))

theorem writtenArbitrationDeadline (days : Nat) :
    followsArbitrationApplicationRule false true true days = true ↔ days ≤ 60 := by
  simp [followsArbitrationApplicationRule, requiresArbitrationApplication]

example : followsArbitrationApplicationRule false true true 60 = true := by decide
example : followsArbitrationApplicationRule false true true 61 = false := by decide
example : followsArbitrationApplicationRule false true false 59 = false := by decide
example : followsArbitrationApplicationRule true true false 61 = true := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人才市场条例»

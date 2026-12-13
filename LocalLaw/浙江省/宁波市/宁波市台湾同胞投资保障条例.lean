import Std

/- 《宁波市台湾同胞投资保障条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-06-05，施行日 2020-06-05
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市台湾同胞投资保障条例»

/- 原文
第十八条　除法律、法规另有规定外，任何部门或者单位不得对台湾同胞投资企业另列收费项目或者擅自提高收费标准。\
-/

/- 收费限制。无另行法律法规规定时，禁止另列收费项目或擅自提高收费标准 -/
def feeProhibited (separateCharge unauthorizedIncrease statutoryException : Bool) : Bool :=
  !statutoryException && (separateCharge || unauthorizedIncrease)

theorem noExtraFeesWithoutException (separateCharge unauthorizedIncrease : Bool)
    (h : feeProhibited separateCharge unauthorizedIncrease false = false) :
    separateCharge = false ∧ unauthorizedIncrease = false := by
  cases separateCharge <;> cases unauthorizedIncrease <;> simp_all [feeProhibited]

example : feeProhibited false true false = true := by decide
example : feeProhibited true true true = false := by decide

/- 原文
第十九条　除法律、法规另有规定外，任何部门或者单位不得对台湾同胞投资企业进行检查，不得强制台湾同胞投资企业参加各类培训、评比、展览活动。\
-/

/- 检查及强制参与限制。无另行法律法规规定时，禁止检查或强制参加培训、评比、展览 -/
def inspectionOrParticipationProhibited
    (inspection training contest exhibition statutoryException : Bool) : Bool :=
  !statutoryException && (inspection || training || contest || exhibition)

theorem compulsoryParticipationWithoutInspection (training contest exhibition : Bool)
    (h : (training || contest || exhibition) = true) :
    inspectionOrParticipationProhibited false training contest exhibition false = true := by
  simpa [inspectionOrParticipationProhibited] using h

example : inspectionOrParticipationProhibited false false true false false = true := by decide
example : inspectionOrParticipationProhibited false false false false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市台湾同胞投资保障条例»


/- 《宁波市台湾同胞投资保障条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-06-05，施行日 2020-06-05
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市台湾同胞投资保障条例».Extra22

/- 原文
第二十二条　台湾同胞投资者持《台湾居民来往大陆通行证》来往宁波市。\
-/

/- 来往通行证。台湾投资者来往宁波须持台湾居民来往大陆通行证。 -/
def taiwanInvestorTravelDocument (taiwanInvestor travelsToOrFromNingbo holdsMainlandTravelPermit : Bool) : Bool :=
  !(taiwanInvestor && travelsToOrFromNingbo) || (holdsMainlandTravelPermit)
theorem taiwanInvestorTravelDocumentRequired (holdsMainlandTravelPermit : Bool) :
    taiwanInvestorTravelDocument true true holdsMainlandTravelPermit = true ↔ holdsMainlandTravelPermit = true := by
  simp [taiwanInvestorTravelDocument]
example : taiwanInvestorTravelDocument true true true = true := by decide
example : taiwanInvestorTravelDocument true true false = false := by decide

/- 原文
第二十三条　在宁波市投资的台湾同胞和其随行眷属以及受聘于台湾同胞投资企业的台湾员工（以下简称住甬台胞），在宁波市购房、住宿、医疗、交通、通讯等方面的生活消费享有与宁波市居民同等待遇。
-/

/- 生活消费同等待遇。在甬投资者、随行眷属及台资企业台湾员工，在所列本地生活消费享同等待遇。 -/
def taiwanResidentEqualTreatment (localConsumption investor accompanyingFamily employeeInTaiwanEnterprise
    coveredConsumption : Bool) : Bool :=
  localConsumption && (investor || accompanyingFamily || employeeInTaiwanEnterprise) && coveredConsumption
theorem accompanyingRelativeEqualTreatment (localConsumption coveredConsumption : Bool) :
    taiwanResidentEqualTreatment localConsumption false true false coveredConsumption = true ↔
    localConsumption = true ∧ coveredConsumption = true := by
  simp [taiwanResidentEqualTreatment, Bool.and_eq_true]
example : taiwanResidentEqualTreatment true false false true true = true := by decide
example : taiwanResidentEqualTreatment true false false false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市台湾同胞投资保障条例».Extra22

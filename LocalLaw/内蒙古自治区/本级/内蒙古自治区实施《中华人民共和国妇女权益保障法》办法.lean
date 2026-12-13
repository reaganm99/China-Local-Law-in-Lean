import Std

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国妇女权益保障法》办法»

/- 原文
第三十四条　学校在录取学生时，除国家规定的特殊专业外，不得限制女性的录取比例，不得以性别为由拒绝录取女性或者提高对女性的录取标准。
-/

/- 学校招生中的女性录取保护。国家规定的特殊专业之外，招生不得限制女性录取比例，也不得基于性别拒录或提高标准。 -/
def admissionRestriction (specialMajor quota refusal higherStandard : Bool) : Bool :=
  !specialMajor && (quota || refusal || higherStandard)

theorem admissionRestrictionIff (specialMajor quota refusal higherStandard : Bool) :
    admissionRestriction specialMajor quota refusal higherStandard = true ↔
      specialMajor = false ∧ (quota = true ∨ refusal = true ∨ higherStandard = true) := by
  cases specialMajor <;> cases quota <;> cases refusal <;> cases higherStandard <;> decide

example : admissionRestriction false false false true = true := by decide
example : admissionRestriction true true false false = false := by decide

/- 原文
第三十八条　用人单位在录（聘）用女职工时，应当依法与其签订劳动（聘用）合同或者服务协议，劳动（聘用）合同或者服务协议中应当具备女职工特殊保护条款，并不得规定限制女职工结婚、生育等内容。
职工一方与用人单位订立的集体合同中应当包含男女平等和女职工权益保护相关内容，也可以就相关内容制定专章、附件或者单独订立女职工权益保护专项集体合同。
-/

/- 录聘女职工时的合同或协议。须依法订立合同或服务协议，其中应有特殊保护条款，且不得限制结婚、生育。 -/
def agreementComplies (lawfullySigned specialProtection limitsMarriage limitsChildbearing : Bool) : Bool :=
  lawfullySigned && specialProtection && !limitsMarriage && !limitsChildbearing

theorem agreementWithProtectionIff (limitsMarriage limitsChildbearing : Bool) :
    agreementComplies true true limitsMarriage limitsChildbearing = true ↔
      limitsMarriage = false ∧ limitsChildbearing = false := by
  cases limitsMarriage <;> cases limitsChildbearing <;> decide

example : agreementComplies true true false false = true := by decide
example : agreementComplies true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国妇女权益保障法》办法»

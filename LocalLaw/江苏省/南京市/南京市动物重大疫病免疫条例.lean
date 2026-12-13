import Std

/- 《南京市动物重大疫病免疫条例》
南京市人民代表大会常务委员会 · 索引公布日 2007-12-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
-/

namespace LocalLaw.«江苏省».«南京市».«南京市动物重大疫病免疫条例»

/- 原文
第三十九条　本条例自2008年3月1日起施行。
-/

/- 施行日期。用年月日编码表示原文施行起点 -/
def commencementDate : Nat := 20080301

def hasCommenced (date : Nat) : Bool :=
  decide (commencementDate ≤ date)

theorem commencementBoundary :
    hasCommenced 20080229 = false ∧ hasCommenced 20080301 = true := by
  decide

example : hasCommenced 20080302 = true := by decide
example : hasCommenced 20071222 = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市动物重大疫病免疫条例»


/- 《南京市动物重大疫病免疫条例》
南京市人民代表大会常务委员会 · 索引公布日 2007-12-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
-/

namespace LocalLaw.«江苏省».«南京市».«南京市动物重大疫病免疫条例».Extra12

/- 原文
第十二条　农村动物散养户饲养动物的强制免疫注射由村级防疫员负责。
村级防疫员应当在实施强制免疫注射后，按照规定对动物加施标识，发放动物免疫证明，并在强制免疫档案内进行记录。标识载明的信息应当与动物免疫证明、强制免疫档案一致。
动物散养户应当妥善保管动物免疫证明。村级防疫员应当定期向基层兽医机构移交强制免疫档案。
-/

/- 档案、凭证和责任主体。防疫员按规定记录并移交档案，标识证件档案一致，散养户妥善保管凭证。 -/
def animalImmunizationEvidence12 (villageOfficer markMatchesRecordAndCertificate periodicallyTransfersFile holderKeepsCertificate : Bool) : Bool := villageOfficer && markMatchesRecordAndCertificate && periodicallyTransfersFile && holderKeepsCertificate
theorem animalImmunizationEvidence12Positive : animalImmunizationEvidence12 true true true true = true := rfl
example : animalImmunizationEvidence12 true true true true = true := rfl
example : animalImmunizationEvidence12 true true false true = false := rfl

/- 原文
第二十九条　动物屠宰场应当建立查验标识和动物检疫证明屠宰动物的制度。禁止屠宰没有检疫证明和应当加施标识而没有标识的动物。
-/

/- 查验行政条件。屠宰场查验检疫证明和应施标识，未通过不得屠宰。 -/
def animalVerificationGate29 (slaughterhouse quarantineCertificate markRequired markPresent : Bool) : Bool := slaughterhouse && quarantineCertificate && (!markRequired || markPresent)
theorem animalVerificationGate29Positive : animalVerificationGate29 true true true true = true := rfl
example : animalVerificationGate29 true true true true = true := rfl
example : animalVerificationGate29 true true true false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市动物重大疫病免疫条例».Extra12

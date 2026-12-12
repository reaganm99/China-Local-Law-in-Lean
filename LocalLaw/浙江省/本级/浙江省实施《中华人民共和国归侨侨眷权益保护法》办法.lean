import Std

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第二条　本办法所称的归侨和侨眷，依照《中华人民共和国归侨侨眷权益保护法》第二条规定的范围确定。
与华侨、归侨有五年以上扶养关系的其他亲属，在申请认定侨眷身份时仍保持扶养关系的，应当认定其侨眷身份。
侨眷身份不因华侨、归侨死亡而丧失。因与华侨、归侨以及华侨、归侨子女有婚姻关系或者与华侨、归侨有扶养关系而取得侨眷身份的，在婚姻关系或者扶养关系依法解除后，其侨眷身份自行丧失。
-/

/- 第二款其他亲属侨眷身份认定。与华侨或归侨有至少五年扶养关系且申请时仍保持关系，触发认定要求。 -/
def supportRecognitionRequired (otherRelativeOfOverseasOrReturnedChinese : Bool)
    (yearsOfSupport : Nat) (stillSupportedAtApplication : Bool) : Bool :=
  otherRelativeOfOverseasOrReturnedChinese && decide (5 ≤ yearsOfSupport) &&
    stillSupportedAtApplication

theorem ended_support_blocks_recognition (relative : Bool) (years : Nat) :
    supportRecognitionRequired relative years false = false := by
  simp [supportRecognitionRequired]

example : supportRecognitionRequired true 5 true = true := by decide
example : supportRecognitionRequired true 4 true = false := by decide
example : supportRecognitionRequired true 8 false = false := by decide

/- 原文
第十九条　华侨子女在国内监护人所在地就读幼儿园、中小学的，应当视同就读地居民子女办理就学手续，收费按照国家和省有关规定执行。
对来本省就学的已加入外国国籍的华侨子女，公安机关在给予出入境签证、签发居留证件时，应当视其就学期限延长签证及居留时间。
-/

/- 第一款视同就读地居民子女办理就学手续。要求属于华侨子女、在国内监护人所在地就读，并且就读阶段为幼儿园、小学或中学。 -/
inductive EnrollmentStage where
  | kindergarten | primary | secondary | university

def equalEnrollmentProceduresRequired (childOfOverseasChinese
    atDomesticGuardiansLocality : Bool) (stage : EnrollmentStage) : Bool :=
  childOfOverseasChinese && atDomesticGuardiansLocality &&
    (match stage with
     | .kindergarten | .primary | .secondary => true
     | .university => false)

theorem university_outside_equal_enrollment_rule (child atGuardiansLocality : Bool) :
    equalEnrollmentProceduresRequired child atGuardiansLocality .university = false := by
  simp [equalEnrollmentProceduresRequired]

example : equalEnrollmentProceduresRequired true true .secondary = true := by decide
example : equalEnrollmentProceduresRequired true false .primary = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国归侨侨眷权益保护法》办法»

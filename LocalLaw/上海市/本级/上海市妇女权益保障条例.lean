import Std

/- 《上海市妇女权益保障条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-09-28
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
-/

namespace LocalLaw.«上海市».«上海市妇女权益保障条例»

/- 原文
第三十七条　学校和有关部门应当执行国家有关规定，保障妇女在入学、升学、授予学位、派出留学、就业指导和服务等方面享有与男子平等的权利。
学校在录取学生时，除国家规定的特殊专业外，不得以性别为由拒绝录取女性或者提高对女性的录取标准。
-/

/- 学校录取学生时的性别差别待遇。除国家规定的特殊专业外，学校不得因性别拒绝录取女性或者提高女性录取标准。 -/
def prohibitedAdmission (nationalSpecialMajor sexBasedRefusal sexBasedHigherStandard : Bool) : Bool :=
  !nationalSpecialMajor && (sexBasedRefusal || sexBasedHigherStandard)

theorem sexBasedAdmissionProhibition
    (special refusal higher : Bool) :
    prohibitedAdmission special refusal higher = true ↔
      special = false ∧ (refusal = true ∨ higher = true) := by
  cases special <;> cases refusal <;> cases higher <;> decide

example : prohibitedAdmission false true false = true := by decide
example : prohibitedAdmission false false true = true := by decide
example : prohibitedAdmission true true false = false := by decide

/- 原文
第六十一条　夫妻双方应当共同负担家庭义务，共同照顾家庭生活。
女方因抚育子女、照顾老人、协助男方工作等负担较多义务的，有权在离婚时要求男方予以补偿。
因男方重大过错导致离婚的，无过错的女方有权请求损害赔偿。
女方在离婚时生活困难的，有负担能力的男方应当给予适当帮助。
-/

/- 离婚时适当帮助义务。女方在离婚时生活困难的，有负担能力的男方应当给予适当帮助。 -/
def assistanceRequired (atDivorce wifeInHardship husbandCanAfford : Bool) : Bool :=
  atDivorce && wifeInHardship && husbandCanAfford

theorem divorceAssistanceConditions (divorce hardship ability : Bool) :
    assistanceRequired divorce hardship ability = true ↔
      divorce = true ∧ hardship = true ∧ ability = true := by
  cases divorce <;> cases hardship <;> cases ability <;> decide

example : assistanceRequired true true true = true := by decide
example : assistanceRequired true true false = false := by decide

end LocalLaw.«上海市».«上海市妇女权益保障条例»

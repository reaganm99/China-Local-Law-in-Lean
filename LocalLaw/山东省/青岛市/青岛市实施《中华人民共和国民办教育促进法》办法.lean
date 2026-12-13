import Std

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
青岛市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国民办教育促进法》办法»

/- 原文
第二十六条　民办学校的受教育者在升学、就业、评选先进、医疗保险、助学贷款、乘车优惠等方面，享有与同级同类公办学校的受教育者同等的权利。
在民办学校接受义务教育的学生，按照规定享有与公办学校同类学生同等标准的免除学杂费待遇。
-/

/- 全文。民办学生享同级同类公办学生所列权利，义务教育同标准免学杂费。 -/
def privateEducationParity26 (privateSchoolStudent sameLevelType equalListedRights compulsoryEducation equalFeeExemption : Bool) : Bool := privateSchoolStudent && sameLevelType && (equalListedRights || (compulsoryEducation && equalFeeExemption))
theorem privateEducationParity26Positive : privateEducationParity26 true true false true true = true := rfl
example : privateEducationParity26 true true false true true = true := rfl
example : privateEducationParity26 true false false true true = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市实施《中华人民共和国民办教育促进法》办法»

import Std

/- 《广州市白云山风景名胜区保护条例》
广州市人民代表大会常务委员会 · 索引公布日 2020-08-20，施行日 2020-08-20
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
-/

namespace LocalLaw.«广东省».«广州市».«广州市白云山风景名胜区保护条例»

/- 原文
第三十三条　白云山风景名胜区保护范围内军事禁区和军事管理区的确定及其范围的划定和保护，依照《中华人民共和国军事设施保护法》和国家有关规定执行。
-/

/- 法律转引。保护范围内法定特殊区域划定和保护依军事设施保护法及国家规定。 -/
def baiyunSpecialAreaReferral33 (insideBaiyunProtection militaryRestricted militaryManagement statutoryNationalRules : Bool) : Bool := insideBaiyunProtection && (militaryRestricted || militaryManagement) && statutoryNationalRules
theorem baiyunSpecialAreaReferral33Positive : baiyunSpecialAreaReferral33 true false true true = true := rfl
example : baiyunSpecialAreaReferral33 true false true true = true := rfl
example : baiyunSpecialAreaReferral33 false false true true = false := rfl

end LocalLaw.«广东省».«广州市».«广州市白云山风景名胜区保护条例»

import Std

/- 《随州市古银杏树保护条例》
随州市人民代表大会常务委员会 · 索引公布日 2023-04-27，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
-/

namespace LocalLaw.«湖北省».«随州市».«随州市古银杏树保护条例»

/- 原文
第十三条　已建的危害古银杏树正常生长的生产、生活设施，由所在地县（市、区）人民政府古银杏树主管部门责令有关单位或者个人限期采取措施，消除危害。
-/

/- 限期消除危害。对已建且危害古银杏正常生长的生产生活设施，由所在地主管部门责令限期采取措施。 -/
def remediation_order_requires_harm_applies (existingFacility harmsGrowth : Bool) : Bool := existingFacility && harmsGrowth
theorem remediation_order_requires_harm (e : Bool) : remediation_order_requires_harm_applies e false = false := by simp [remediation_order_requires_harm_applies]
example : remediation_order_requires_harm_applies true true = true := by decide
example : remediation_order_requires_harm_applies true false = false := by decide

end LocalLaw.«湖北省».«随州市».«随州市古银杏树保护条例»

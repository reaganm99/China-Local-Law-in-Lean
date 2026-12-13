import Std

/- 《阜阳市电梯安全管理规定》
阜阳市人民代表大会常务委员会 · 索引公布日 2024-10-14，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市电梯安全管理规定»

/- 原文
第二条　本规定适用于本市行政区域内电梯安全管理活动。
本规定所称电梯，是指按照国家规定的特种设备目录确定的载人（货）电梯、自动扶梯、自动人行道等。非公共场所安装且仅供单一家庭自用的电梯除外。
-/

/- 电梯管理规定的适用范围。市域内目录设备纳入范围，非公共场所安装且只供单个家庭自用时除外。 -/
def equipmentInScopeRule (inCity listed nonpublic singleHousehold : Bool) : Bool :=
  inCity && listed && !(nonpublic && singleHousehold)

theorem equipmentInScope (inCity listed nonpublic singleHousehold : Bool) : equipmentInScopeRule inCity listed nonpublic singleHousehold = (inCity && listed && !(nonpublic && singleHousehold)) := rfl

example : equipmentInScopeRule true true true false = true := by decide
example : equipmentInScopeRule true true true true = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市电梯安全管理规定»

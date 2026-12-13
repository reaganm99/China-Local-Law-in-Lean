import Std

/- 《长春市伊通河城区段管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2023-04-17，施行日 2023-04-17
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
-/

namespace LocalLaw.«吉林省».«长春市».«长春市伊通河城区段管理条例»

/- 原文
第二十六条　在伊通河城区段管理范围内从事其他有损城市市容和环境卫生的行为，依据《长春市市容和环境卫生管理条例》的有关规定予以处罚。
-/

/- 全文。伊通河城区段管理区有损市容环卫的其他行为按相关条例处罚。 -/
def yitongSanitationEnforcement26 (urbanYitongManagedArea harmsAppearanceOrSanitation statutoryCitation : Bool) : Bool := urbanYitongManagedArea && harmsAppearanceOrSanitation && statutoryCitation
theorem yitongSanitationEnforcement26Positive : yitongSanitationEnforcement26 true true true = true := rfl
example : yitongSanitationEnforcement26 true true true = true := rfl
example : yitongSanitationEnforcement26 false true true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市伊通河城区段管理条例»

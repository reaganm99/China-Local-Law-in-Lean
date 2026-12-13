import Std

/- 《福州市人民代表大会常务委员会立法听证办法》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612804ceac4671
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
-/

namespace LocalLaw.«福建省».«福州市».«福州市人民代表大会常务委员会立法听证办法»

/- 原文
第三条　 
组织听证会的市人民代表大会常务委员会(以下简称常委会)、市人民代表大会专门委员会(以下简称专门委员会)、市人民代表大会常务委员会工作机构(以下简称常委会工作机构)统称为听证机构。
-/

/- 所列实体条件及程序。市人大常委会、市人大专门委员会、市人大常委会工作机构在组织听证会时纳入听证机构。 -/
def legislativeHearingInstitution (organizes : Bool) (institution : Nat) : Bool :=
  organizes && decide (1 ≤ institution ∧ institution ≤ 3)
theorem legislativeHearingInstitution_rule : legislativeHearingInstitution true 3 = true := by decide
example : legislativeHearingInstitution true 3 = true := by decide
example : legislativeHearingInstitution false 1 = false := by decide

end LocalLaw.«福建省».«福州市».«福州市人民代表大会常务委员会立法听证办法»

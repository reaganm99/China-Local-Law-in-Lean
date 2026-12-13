import Std

/- 《南昌市城市绿化管理规定》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286d07612b66
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市城市绿化管理规定»

/- 原文
第三十八条　境外的苗木、花卉、种子和其他绿化繁殖物种，须经植物检疫机构检疫合格后方可引进。
-/

/- 境外绿化繁殖材料准入。境外苗木花卉种子等须经植物检疫机构检疫合格后引进 -/
def importedPlantQuarantineGate (fromAbroad listedGreeningMaterial plantQuarantineAuthority quarantinePassed : Bool) : Bool :=
  fromAbroad && listedGreeningMaterial && plantQuarantineAuthority && quarantinePassed

theorem importedPlantQuarantineGateBoundary :
    importedPlantQuarantineGate true true true true = true ∧ importedPlantQuarantineGate true true true false = false := by decide

example : importedPlantQuarantineGate true true true true = true := by decide
example : importedPlantQuarantineGate true true true false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市城市绿化管理规定»

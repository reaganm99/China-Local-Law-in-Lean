import Std

/- 《济南市城市公共交通条例》
济南市人民代表大会常务委员会 · 索引公布日 2013-11-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
-/

namespace LocalLaw.«山东省».«济南市».«济南市城市公共交通条例»

/- 原文
第三十三条　严禁携带易燃、易爆、有毒、放射性、腐蚀性等危险物品进入运营车辆和站台。
-/

/- 全文。运营车辆和站台禁止携带法定危险品进入。 -/
def transitHazardousItemBan33 (carriesDangerousItem operatingVehicle platform : Bool) : Bool := carriesDangerousItem && (operatingVehicle || platform)
theorem transitHazardousItemBan33Positive : transitHazardousItemBan33 true false true = true := rfl
example : transitHazardousItemBan33 true false true = true := rfl
example : transitHazardousItemBan33 false false true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市城市公共交通条例»

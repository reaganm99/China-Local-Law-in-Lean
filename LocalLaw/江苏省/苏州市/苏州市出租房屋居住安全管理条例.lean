import Std

/- 《苏州市出租房屋居住安全管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2019-01-20，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市出租房屋居住安全管理条例»

/- 原文
第二条　本市行政区域内出租用于居住的房屋的租赁、治安、消防等安全管理适用本条例。
出租用于居住的房屋的结构安全管理，法律、法规另有规定的，从其规定。
宿舍和以标准租金租赁的公有房屋的居住安全管理，按照国家、省、市有关规定执行。以标准租金租赁的公有房屋的承租人转租房屋的，按照本条例规定执行。
-/

/- 本市公有房屋标准租金情形。以标准租金租赁的公有房屋原则上按有关规定执行，承租人转租时适用本条例 -/
def article2AppliesToStandardRentHousing
    (inCity residentialRental publicHousing standardRent tenantSublets : Bool) : Bool :=
  inCity && residentialRental && publicHousing && standardRent && tenantSublets

theorem standardRentSubleaseApplies (inCity residentialRental publicHousing standardRent : Bool) :
    article2AppliesToStandardRentHousing inCity residentialRental publicHousing standardRent true =
      (inCity && residentialRental && publicHousing && standardRent) := by
  simp [article2AppliesToStandardRentHousing]

example : article2AppliesToStandardRentHousing true true true true true = true := rfl
example : article2AppliesToStandardRentHousing true true true true false = false := rfl

/- 原文
第二十七条　违反本条例第十四条、第十七条规定未办理住房租赁备案的，由住房城乡建设部门责令限期办理。
-/

/- 住房城乡建设部门限期办理命令。第十四条或第十七条规定被违反且住房租赁未备案时，责令限期办理 -/
def article27RequiresFilingOrder (violatesArticle14 violatesArticle17 filed : Bool) : Bool :=
  (violatesArticle14 || violatesArticle17) && !filed

theorem filedDoesNotTriggerOrder (violatesArticle14 violatesArticle17 : Bool) :
    article27RequiresFilingOrder violatesArticle14 violatesArticle17 true = false := by
  simp [article27RequiresFilingOrder]

example : article27RequiresFilingOrder false true false = true := rfl
example : article27RequiresFilingOrder false false false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市出租房屋居住安全管理条例»

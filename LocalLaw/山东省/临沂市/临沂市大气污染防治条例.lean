import Std

/- 《临沂市大气污染防治条例》
临沂市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市大气污染防治条例»

/- 原文
第二十二条　在城乡居民住宅区等人口密集区域及医院、学校、幼儿园、养老机构等其他需要特殊保护的区域及其周边，现有化工、涂装、印刷、家具制造等产生含挥发性有机物废气的生产经营项目，应当逐步迁出或者升级改造。
-/

/- 现有排放项目的迁出或改造。保护区域及其周边的现有生产经营项目，产生含挥发性有机物废气的，应当逐步迁出或升级改造。 -/
def existingProjectComplies (protectedVicinity existing emitsVoc
    phasedRelocation upgraded : Bool) : Bool :=
  !(protectedVicinity && existing && emitsVoc) || phasedRelocation || upgraded

theorem eitherMeasureSatisfiesExistingProjectDuty (phasedRelocation upgraded : Bool) :
    existingProjectComplies true true true phasedRelocation upgraded =
      (phasedRelocation || upgraded) := rfl

example : existingProjectComplies true true true false true = true := by decide
example : existingProjectComplies true true true false false = false := by decide

/- 原文
第三十六条　城市建成区内河道及河流沿线、道路沿线、临时闲置土地中的裸露地面及其他裸露地面，应当由下列单位或者个人采取绿化、遮盖或者透水铺装等方法防治扬尘污染：
（一）国有土地由使用人或者管理人负责，没有使用人或者管理人的由市、县（区）人民政府确定的部门负责；
（二）集体土地由所有人或者使用人负责。
-/

/- 城市建成区裸露地面防尘责任主体。城市建成区国有裸地由使用人或者管理人负责，两者均无时由政府确定的部门负责。集体裸地由所有人或者使用人负责。 -/
inductive DustControlRole where
  | user | manager | owner | designatedDepartment

def dustControlDuty (builtUpArea bareGround stateOwned hasUser hasManager : Bool)
    (role : DustControlRole) : Bool :=
  builtUpArea && bareGround &&
    (match role with
     | .user => hasUser
     | .manager => stateOwned && hasManager
     | .owner => !stateOwned
     | .designatedDepartment => stateOwned && !hasUser && !hasManager)

theorem designatedDepartmentIsFallback (hasUser hasManager : Bool) :
    dustControlDuty true true true hasUser hasManager .designatedDepartment =
      (!hasUser && !hasManager) := rfl

example : dustControlDuty true true true false false .designatedDepartment = true := by decide
example : dustControlDuty true true true false true .designatedDepartment = false := by decide
example : dustControlDuty true true false false false .owner = true := by decide

end LocalLaw.«山东省».«临沂市».«临沂市大气污染防治条例»

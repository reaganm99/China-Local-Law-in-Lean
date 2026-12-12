import Std

/- 《河北省乡村环境保护和治理条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-07-29
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
-/

namespace LocalLaw.«河北省».«本级».«河北省乡村环境保护和治理条例»

/- 原文
第二十一条　在村庄内从事生产经营的单位和个人不得占用乡村街道堆放加工原料，应当采取有效措施做好抑尘、除味、废弃物处理、绿化等清洁工作，保持区域内清洁卫生，防止对乡村环境造成污染。
-/

/- 村庄内生产经营。经营单位和个人不得占用乡村街道堆放加工原料 -/
def prohibitedStreetStorage (villageBusiness occupiesVillageStreet storesProcessingMaterials : Bool) : Bool :=
  villageBusiness && occupiesVillageStreet && storesProcessingMaterials

theorem rawMaterialStreetProhibition (villageBusiness occupiesVillageStreet storesProcessingMaterials : Bool)
    (business : villageBusiness = true) (occupies : occupiesVillageStreet = true)
    (storage : storesProcessingMaterials = true) :
    prohibitedStreetStorage villageBusiness occupiesVillageStreet storesProcessingMaterials = true := by
  simp [prohibitedStreetStorage, business, occupies, storage]

example : prohibitedStreetStorage true true true = true := by decide
example : prohibitedStreetStorage true false true = false := by decide

/- 原文
第三十九条　违反本条例规定，企业事业单位和生产经营者超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的，县级以上人民政府生态环境主管部门可以责令其采取限制生产、停产整治等措施；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
-/

/- 超标或超总量排放的责令措施。排放超标或超过重点污染物总量控制指标，且情节严重并经有批准权的人民政府批准时，可进入责令停业或关闭的分支 -/
def shutdownOrderAvailable (exceedsStandard exceedsKeyPollutantCap serious approved : Bool) : Bool :=
  (exceedsStandard || exceedsKeyPollutantCap) && serious && approved

theorem shutdownRequiresApproval (exceedsStandard exceedsKeyPollutantCap serious : Bool) :
    shutdownOrderAvailable exceedsStandard exceedsKeyPollutantCap serious false = false := by
  simp [shutdownOrderAvailable]

example : shutdownOrderAvailable false true true true = true := by decide
example : shutdownOrderAvailable true false true false = false := by decide
example : shutdownOrderAvailable false false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省乡村环境保护和治理条例»

import Std

/- 《苏州市古城墙保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2017-12-05，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市古城墙保护条例»

/- 原文
第十四条　除省级以上文物保护单位之外，古城墙的维修、保护性设施建设等工程项目由古城墙保护管理责任人报姑苏区文化（文物）主管部门批准，并由姑苏区文化（文物）主管部门报市文化（文物）主管部门备案。
-/

/- 古城墙工程项目报批与备案。对不属于省级及以上文物保护单位的古城墙维修及保护性设施建设等工程，保护管理责任人报姑苏区主管部门批准，区主管部门向市主管部门备案。 -/
def localWallProjectProcedure (coveredProject provincialOrHigher : Bool) : Bool :=
  coveredProject && !provincialOrHigher

def wallProjectProcedureComplete (coveredProject provincialOrHigher districtApproved cityFiled : Bool) : Bool :=
  localWallProjectProcedure coveredProject provincialOrHigher &&
    districtApproved && cityFiled

theorem wallProjectNeedsCityFiling (coveredProject provincialOrHigher districtApproved cityFiled : Bool)
    (h : wallProjectProcedureComplete coveredProject provincialOrHigher districtApproved cityFiled = true) :
    cityFiled = true := by
  cases cityFiled <;> simp [wallProjectProcedureComplete] at h ⊢

example : wallProjectProcedureComplete true false true true = true := by decide
example : wallProjectProcedureComplete true false true false = false := by decide
example : wallProjectProcedureComplete true true true true = false := by decide

/- 原文
第十五条　砖石城墙的维修应当保留原有构件，采用原样式，最大限度使用原工艺，保持历史风貌。
土城墙的保护应当遵循少干预原则，采取必要的隔离保护措施。
古城墙遗址应当实行遗址保护。
-/

/- 按古城墙类型采取措施。砖石墙维修保留构件、采用原样式、最大限度使用原工艺并保持风貌，土城墙遵循少干预并采取必要隔离，遗址实行遗址保护。 -/
inductive HistoricWallForm where
  | masonry
  | earth
  | ruins

def wallProtectionComplies (form : HistoricWallForm)
    (components style craft appearance minimalIntervention isolation siteProtection : Bool) : Bool :=
  match form with
  | .masonry => components && style && craft && appearance
  | .earth => minimalIntervention && isolation
  | .ruins => siteProtection

theorem masonryRepairRetainsComponents (components style craft appearance minimalIntervention isolation siteProtection : Bool)
    (h : wallProtectionComplies .masonry components style craft appearance minimalIntervention isolation siteProtection = true) :
    components = true := by
  cases components <;> simp [wallProtectionComplies] at h ⊢

example : wallProtectionComplies .masonry true true true true false false false = true := by decide
example : wallProtectionComplies .masonry true true false true false false false = false := by decide
example : wallProtectionComplies .earth false false false false true false true = false := by decide
example : wallProtectionComplies .ruins false false false false false false true = true := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市古城墙保护条例»

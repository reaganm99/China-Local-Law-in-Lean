import Std

/- 《西安市统计管理条例》
西安市人民代表大会常务委员会 · 索引公布日 2017-05-09，施行日 2017-05-09
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
-/

namespace LocalLaw.«陕西省».«西安市».«西安市统计管理条例»

/- 原文
第七条　市、区、县人民政府所属部门的统计机构或统计负责人，负责本部门及所属单位统计工作的组织、协调、管理、监督，统计业务受同级人民政府统计机构指导。
-/

/- 部门统计机构或统计负责人在本部门及所属单位的统计职责。将条文所列职责作为各自独立的条件。指导条件指同级人民政府统计机构进行统计业务指导。 -/
def statisticalDutiesArt7 (organized coordinated managed supervised guided : Bool) : Bool :=
  organized && coordinated && managed && supervised && guided

theorem statisticalDutiesArt7_requiresOrganization (organized coordinated managed supervised guided : Bool)
    (h : statisticalDutiesArt7 organized coordinated managed supervised guided = true) : organized = true := by
  cases organized <;> simp [statisticalDutiesArt7] at h ⊢

example : statisticalDutiesArt7 true true true true true = true := by decide
example : statisticalDutiesArt7 true true true true false = false := by decide

/- 原文
第八条　高新技术产业、经济等各类开发区的统计机构或专职统计员负责组织、领导、协调本开发区内的统计工作。
-/

/- 开发区统计机构或专职统计员在本开发区内的统计职责。将条文所列职责作为各自独立的条件。 -/
def statisticalDutiesArt8 (organized led coordinated : Bool) : Bool :=
  organized && led && coordinated

theorem statisticalDutiesArt8_requiresOrganization (organized led coordinated : Bool)
    (h : statisticalDutiesArt8 organized led coordinated = true) : organized = true := by
  cases organized <;> simp [statisticalDutiesArt8] at h ⊢

example : statisticalDutiesArt8 true true true = true := by decide
example : statisticalDutiesArt8 true false true = false := by decide

/- 原文
第九条　镇人民政府和街道办事处的统计工作站（办）或专职统计员负责组织、领导、协调、管理本镇和街道办事处的统计工作。
-/

/- 镇、街道统计工作站（办）或专职统计员在本镇或街道办事处的统计职责。将条文所列职责作为各自独立的条件。 -/
def statisticalDutiesArt9 (organized led coordinated managed : Bool) : Bool :=
  organized && led && coordinated && managed

theorem statisticalDutiesArt9_requiresOrganization (organized led coordinated managed : Bool)
    (h : statisticalDutiesArt9 organized led coordinated managed = true) : organized = true := by
  cases organized <;> simp [statisticalDutiesArt9] at h ⊢

example : statisticalDutiesArt9 true true true true = true := by decide
example : statisticalDutiesArt9 true true true false = false := by decide

/- 原文
第十条　企业事业组织的统计机构或统计负责人，负责本单位统计工作的组织、协调、管理、监督。
-/

/- 企业事业组织统计机构或统计负责人在本单位的统计职责。将条文所列职责作为各自独立的条件。 -/
def statisticalDutiesArt10 (organized coordinated managed supervised : Bool) : Bool :=
  organized && coordinated && managed && supervised

theorem statisticalDutiesArt10_requiresOrganization (organized coordinated managed supervised : Bool)
    (h : statisticalDutiesArt10 organized coordinated managed supervised = true) : organized = true := by
  cases organized <;> simp [statisticalDutiesArt10] at h ⊢

example : statisticalDutiesArt10 true true true true = true := by decide
example : statisticalDutiesArt10 true true false true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市统计管理条例»

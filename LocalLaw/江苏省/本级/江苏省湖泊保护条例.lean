import Std

/- 《江苏省湖泊保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
-/

namespace LocalLaw.«江苏省».«本级».«江苏省湖泊保护条例»

/- 原文
第六条　本省境内的洪泽湖、太湖、骆马湖、微山湖、里下河腹部地区湖泊湖荡、白马湖、高邮湖、宝应湖、邵伯湖、滆湖、长荡湖、石臼湖、固城湖，除水利部流域管理机构直接管理的外，由省水行政主管部门管理。
其他湖泊由设区的市、县（市、区，下同）水行政主管部门管理，城市市区内的湖泊按照现有管理权限进行管理。
跨行政区域的湖泊，由共同的上一级水行政主管部门或者其授权的水行政主管部门实施管理。
-/

/- 第一款通常省级管理的范围。仅对所列湖泊在非跨行政区域且不由流域管理机构直接管理时适用第一款的省级管理分配 -/
def provincialLakeManagement (listed directlyManaged crossRegional : Bool) : Bool :=
  listed && !directlyManaged && !crossRegional

theorem listed_lake_provincial_scope (listed directlyManaged crossRegional : Bool) :
    provincialLakeManagement listed directlyManaged crossRegional = true ↔
      listed = true ∧ directlyManaged = false ∧ crossRegional = false := by
  cases listed <;> cases directlyManaged <;> cases crossRegional <;> decide

example : provincialLakeManagement true false false = true := by decide
example : provincialLakeManagement true true false = false := by decide
example : provincialLakeManagement true false true = false := by decide

/- 原文
第二十三条　城市规划区内或者风景名胜区内的湖泊的管理，法律、法规另有规定的，从其规定。
-/

/- 特别规定的适用。位于城市规划区或风景名胜区内且法律法规另有管理规定的，适用该特别规定 -/
def useSpecialLakeRules (inPlanningArea inScenicArea hasSpecialRules : Bool) : Bool :=
  (inPlanningArea || inScenicArea) && hasSpecialRules

theorem special_lake_rules_apply (inPlanningArea inScenicArea hasSpecialRules : Bool) :
    useSpecialLakeRules inPlanningArea inScenicArea hasSpecialRules = true ↔
      (inPlanningArea = true ∨ inScenicArea = true) ∧ hasSpecialRules = true := by
  cases inPlanningArea <;> cases inScenicArea <;> cases hasSpecialRules <;> decide

example : useSpecialLakeRules false true true = true := by decide
example : useSpecialLakeRules true true false = false := by decide
example : useSpecialLakeRules false false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省湖泊保护条例»

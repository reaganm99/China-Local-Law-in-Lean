import Std

/- 《江苏省燃气管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
-/

namespace LocalLaw.«江苏省».«本级».«江苏省燃气管理条例»

/- 原文
第五条　县级以上地方人民政府住房和城乡建设行政主管部门或者政府确定的行政主管部门（以下简称燃气主管部门）负责本行政区域内的燃气管理工作。
发展改革、教育、工业和信息化、公安、规划、生态环境、交通运输、商务、卫生健康、应急管理、市场监督管理、城市管理等主管部门以及消防救援机构，依据法律、法规和同级人民政府规定的职责分工，负责燃气管理的相关工作。
-/

/- 燃气管理主管部门和协作部门。县级以上地方人民政府的行政主管部门由住建部门或者政府确定的部门担任，相关部门及消防救援机构按职责分工负责相关工作。 -/
def CompetentAgency (countyOrAbove housing designated : Bool) : Prop :=
  countyOrAbove = true ∧ (housing = true ∨ designated = true)

theorem competentAgencyIffHousingOrDesignated (housing designated : Bool) :
    CompetentAgency true housing designated ↔ housing = true ∨ designated = true := by
  simp [CompetentAgency]

example : CompetentAgency true false true := by simp [CompetentAgency]
example : ¬ CompetentAgency false true true := by simp [CompetentAgency]

end LocalLaw.«江苏省».«本级».«江苏省燃气管理条例»

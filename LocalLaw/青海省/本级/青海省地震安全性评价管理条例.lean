import Std

/- 《青海省地震安全性评价管理条例》
青海省人民代表大会常务委员会 · 索引公布日 2020-07-22，施行日 2020-07-22
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
-/

namespace LocalLaw.«青海省».«本级».«青海省地震安全性评价管理条例»

/- 原文
第八条　承担地震安全性评价的单位或者机构在本省行政区域内承揽地震安全性评价业务的，应当到省地震工作主管部门和建设工程所在地州（市）人民政府负责管理地震工作的部门备案。\
-/

/- 在青海省行政区域内承揽评价业务的单位或机构。须向省主管部门及项目所在地州（市）主管部门备案。 -/
def filingSatisfied (inProvince provincialFiling projectCityFiling : Bool) : Bool :=
  !inProvince || (provincialFiling && projectCityFiling)

theorem provincialFilingAloneInsufficient :
    filingSatisfied true true false = false := by decide

example : filingSatisfied true true true = true := by decide
example : filingSatisfied true false true = false := by decide

/- 原文
第十六条　县级以上人民政府负责管理地震工作的部门或者机构，应当向社会公布地震动参数区划图，并提供相关咨询服务。\
-/

/- 县级以上负责管理地震工作的部门或者机构。向社会公布地震动参数区划图并提供相关咨询服务。 -/
def publicInformationSatisfied
    (coveredAuthority mapPublished consultationOffered : Bool) : Bool :=
  !coveredAuthority || (mapPublished && consultationOffered)

theorem publicationAloneInsufficient :
    publicInformationSatisfied true true false = false := by decide

example : publicInformationSatisfied true true true = true := by decide
example : publicInformationSatisfied true false true = false := by decide

end LocalLaw.«青海省».«本级».«青海省地震安全性评价管理条例»

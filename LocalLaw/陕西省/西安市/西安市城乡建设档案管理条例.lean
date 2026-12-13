import Std

/- 《西安市城乡建设档案管理条例》
西安市人民代表大会常务委员会 · 索引公布日 2017-05-09，施行日 2017-05-09
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
-/

namespace LocalLaw.«陕西省».«西安市».«西安市城乡建设档案管理条例»

/- 原文
第十六条　新城区、碑林区、莲湖区、雁塔区、未央区、灞桥区和市级相关部门形成的勘测规划档案、文物古迹保护档案和建设基础资料档案，向市城建档案馆报送。
阎良区、临潼区、长安区、高陵区、鄠邑区和市辖县相关部门形成的勘测规划档案、文物古迹保护档案和建设基础资料档案，向所在区、县城建档案馆报送。
-/

/- 勘测文保及建设档案报送机关。市级部门及一组区报市馆，其余所列区县报各自城建档案馆 -/
def constructionArchiveSubmissionDestination (listedConstructionArchive cityDepartmentsOrFirstDistrictGroup sentToCityArchive secondDistrictGroupOrCounty sentToOwnLocalArchive : Bool) : Bool :=
  listedConstructionArchive && ((cityDepartmentsOrFirstDistrictGroup && sentToCityArchive) || (secondDistrictGroupOrCounty && sentToOwnLocalArchive))

theorem constructionArchiveSubmissionDestinationBoundary :
    constructionArchiveSubmissionDestination true true true true true = true ∧ constructionArchiveSubmissionDestination false true true true true = false := by decide

example : constructionArchiveSubmissionDestination true true true true true = true := by decide
example : constructionArchiveSubmissionDestination false true true true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市城乡建设档案管理条例»

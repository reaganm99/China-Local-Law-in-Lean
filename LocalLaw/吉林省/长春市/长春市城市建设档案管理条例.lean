import Std

/- 《长春市城市建设档案管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
-/

namespace LocalLaw.«吉林省».«长春市».«长春市城市建设档案管理条例»

/- 原文
第十九条　开发区的建设工程档案由所在地市、县（市）、双阳区、九台区城建档案管理机构接收；本市中心城区的建设工程跨县（市）、双阳区、九台区的，其建设工程档案由市城建档案管理机构接收。
-/

/- 全文。开发区档案归属地机构，中心城区跨列举区县工程档案由市机构接收。 -/
def constructionArchiveRouting19 (developmentZone competentLocalArchive centralCityProject crossesListedDistrict municipalArchive : Bool) : Bool := (developmentZone && competentLocalArchive) || (centralCityProject && crossesListedDistrict && municipalArchive)
theorem constructionArchiveRouting19Positive : constructionArchiveRouting19 false false true true true = true := rfl
example : constructionArchiveRouting19 false false true true true = true := rfl
example : constructionArchiveRouting19 false false true true false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市城市建设档案管理条例»

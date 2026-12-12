import Std

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2016-08-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市禁止销售燃放烟花爆竹管理规定»

/- 原文
第三条　本市下列区域内禁止销售、燃放烟花爆竹：
（一）上城区、下城区、江干区、拱墅区、西湖区、滨江区行政区域；
（二）萧山区、余杭区、富阳区、桐庐县、淳安县、建德市、临安市人民政府在本行政区域内确定的禁止销售、燃放烟花爆竹的区域。
-/

/- 第三条所列行政禁区的认定。第一项覆盖所列整个行政区域，第二项以所列政府在本行政区域内依法确定的范围为限 -/
inductive ArticleThreeArea where
  | fullyCoveredJurisdiction
  | designationJurisdiction
  | otherJurisdiction

def coveredByArticleThree (area : ArticleThreeArea) (locallyDesignated : Bool) : Bool :=
  match area with
  | .fullyCoveredJurisdiction => true
  | .designationJurisdiction => locallyDesignated
  | .otherJurisdiction => false

theorem designationRequiredInListedJurisdiction (locallyDesignated : Bool) :
    coveredByArticleThree .designationJurisdiction locallyDesignated = true ↔
      locallyDesignated = true := by
  rfl

example : coveredByArticleThree .fullyCoveredJurisdiction false = true := rfl
example : coveredByArticleThree .designationJurisdiction true = true := rfl
example : coveredByArticleThree .designationJurisdiction false = false := rfl
example : coveredByArticleThree .otherJurisdiction true = false := rfl

/- 原文
第六条　本市各级人民政府及其派出机构，基层群众性自治组织、社会团体、学校、企业事业单位，应当在本地区、本单位开展烟花爆竹管理的宣传教育活动。
广播、电视、报刊、网络等新闻媒体，应当做好烟花爆竹管理的宣传工作。
-/

/- 两款列举主体的宣传教育与媒体宣传义务。本市第一款所列主体承担本地区或本单位宣传教育义务，新闻媒体承担宣传义务 -/
def publicityDuties (inCity listedOrganization newsMedia : Bool) : Bool × Bool :=
  (inCity && listedOrganization, newsMedia)

theorem bothPublicityDutiesApply (inCity listedOrganization newsMedia : Bool) :
    publicityDuties inCity listedOrganization newsMedia = (true, true) ↔
      (inCity = true ∧ listedOrganization = true) ∧ newsMedia = true := by
  cases inCity <;> cases listedOrganization <;> cases newsMedia <;> decide

example : publicityDuties true true false = (true, false) := rfl
example : publicityDuties true false true = (false, true) := rfl
example : publicityDuties false true false = (false, false) := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市禁止销售燃放烟花爆竹管理规定»

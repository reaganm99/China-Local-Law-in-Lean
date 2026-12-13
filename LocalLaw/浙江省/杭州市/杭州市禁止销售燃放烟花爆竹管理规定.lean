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


/- 《杭州市禁止销售燃放烟花爆竹管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2016-08-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市禁止销售燃放烟花爆竹管理规定».Extra4

/- 原文
第四条　禁止在本规定第三条规定区域外的下列地点及其五十米距离范围内燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位、文物保护点、历史文化街区、历史建筑保护范围；
（三）易燃易爆物品生产、经营、储存单位；
（四）军事设施所在地；
（五）山林等重点防火区；
（六）医疗机构、幼儿园、学校、养老机构、宗教活动场所；
（七）输变电设施安全保护区内；
（八）车站、码头、机场等交通枢纽，轨道交通以及铁路线路安全保护区内；
（九）商品交易市场、建筑工地；
（十）住宅小区、高层建筑、地下建筑；
（十一）其他消防安全重点单位。
-/

/- 适用范围和距离阈值。第三条区域外法定地点及距离该地点不超过50米的范围属于本条禁放范围。 -/
def withinArticleFourArea4 (outsideArticleThree listedSite : Bool) (distanceMeters : Nat) : Bool :=
  outsideArticleThree && listedSite && decide (distanceMeters ≤ 50)

theorem fiftyMeterBoundary4 : withinArticleFourArea4 true true 50 = true := by decide
example : withinArticleFourArea4 true true 0 = true := by decide
example : withinArticleFourArea4 true true 51 = false := by decide
example : withinArticleFourArea4 false true 50 = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市禁止销售燃放烟花爆竹管理规定».Extra4

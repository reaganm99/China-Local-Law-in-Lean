import Std

/- 《丹东市农村垃圾管理条例》
丹东市人民代表大会常务委员会 · 索引公布日 2020-04-20，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市农村垃圾管理条例»

/- 原文
第十二条　人口稀少、居住分散或者地处偏远的乡（镇）、村，经所在地县（市）区人民政府批准，可以根据实际情况，合理确定农村垃圾的收集、运输和处置方式。
-/

/- 偏远或人口分布条件下的收运处置方式。三项地域事实具备其一且获得所在地县级人民政府批准时适用 -/
def mayDetermineLocalWasteArrangement
    (sparse scattered remote countyApproved : Bool) : Bool :=
  (sparse || scattered || remote) && countyApproved

theorem noLocalWasteArrangementWithoutApproval (sparse scattered remote : Bool) :
    mayDetermineLocalWasteArrangement sparse scattered remote false = false := by
  simp [mayDetermineLocalWasteArrangement]

example : mayDetermineLocalWasteArrangement false false true true = true := by decide
example : mayDetermineLocalWasteArrangement true true true false = false := by decide
example : mayDetermineLocalWasteArrangement false false false true = false := by decide

/- 原文
第十四条　实行农村垃圾清扫、投放责任人制度。
责任人的确定适用以下规定：
（一）村民的宅基地、承包地、自留地、林地及其他由村民个人经营使用的土地，该村民为责任人；
（二）行政村（社区）范围内的道路、沟塘等公共区域，村（居）民委员会为责任人；
（三）集镇、农贸市场，管理单位为责任人；
（四）旅游、餐饮、娱乐等经营场所，经营单位为责任人；
（五）公园、广场、公共绿地等公共场所，管理单位为责任人；
（六）机关、企事业单位、社会团体以及其他组织的办公和生产场所，该单位为责任人；
（七）施工现场，施工单位为责任人。
不能确定责任人的，由所在地乡（镇）人民政府、街道办事处确定。
-/

/- 清扫投放责任人认定。能确定时按场所类别登记责任人角色，无法确定时交所在地乡镇政府或街道办事处确定 -/
inductive WasteSite where
  | villagePrivateLand | villagePublicArea | marketOrTown | business
  | publicVenue | organisationPremises | constructionSite
  deriving DecidableEq

inductive WasteResponsibleRole where
  | individualVillager | villageOrResidentsCommittee | managingUnit | operator
  | premisesOrganisation | constructionUnit | designatedByTownshipOrSubdistrict
  deriving DecidableEq

def determineWasteResponsibleRole (site : Option WasteSite) : WasteResponsibleRole :=
  match site with
  | none => .designatedByTownshipOrSubdistrict
  | some .villagePrivateLand => .individualVillager
  | some .villagePublicArea => .villageOrResidentsCommittee
  | some .marketOrTown | some .publicVenue => .managingUnit
  | some .business => .operator
  | some .organisationPremises => .premisesOrganisation
  | some .constructionSite => .constructionUnit

theorem unresolvedSiteNeedsLocalDesignation (site : Option WasteSite)
    (h : site = none) :
    determineWasteResponsibleRole site = .designatedByTownshipOrSubdistrict := by
  cases h
  rfl

example : determineWasteResponsibleRole (some .constructionSite) = .constructionUnit := by decide
example : determineWasteResponsibleRole (some .marketOrTown) ≠ .operator := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市农村垃圾管理条例»


/- 《丹东市农村垃圾管理条例》
丹东市人民代表大会常务委员会 · 索引公布日 2020-04-20，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市农村垃圾管理条例».Extra32

/- 原文
第三十二条　违反本条例第二十一条规定的，依照《中华人民共和国动物防疫法》第七十五条的规定予以处罚。
-/

/- 第二十一条违规的处罚依据。按档案原文将违反第二十一条的行为转介至《中华人民共和国动物防疫法》第七十五条 -/
structure PenaltyReference where
  law : String
  article : Nat
  deriving DecidableEq

def ruralWastePenaltyReference (violatesArticle21 : Bool) : Option PenaltyReference :=
  if violatesArticle21 then some ⟨"中华人民共和国动物防疫法", 75⟩ else none

theorem article21ViolationRefersToArticle75 :
    (ruralWastePenaltyReference true).map PenaltyReference.article = some 75 := rfl

example : ruralWastePenaltyReference true = some ⟨"中华人民共和国动物防疫法", 75⟩ := by decide
example : ruralWastePenaltyReference false = none := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市农村垃圾管理条例».Extra32

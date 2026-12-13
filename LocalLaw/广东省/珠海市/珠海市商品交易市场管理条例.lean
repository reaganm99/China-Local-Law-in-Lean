import Std

/- 《珠海市商品交易市场管理条例》
珠海市人民代表大会常务委员会 · 索引公布日 2004-08-10，施行日 2004-09-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市商品交易市场管理条例»

/- 原文
第二十七条　除国家法律、法规规定的主管部门批准的经营者外，其他经营者不得经营下列商品：
（一）管制刀具和爆破器材；
（二）易燃、易爆、剧毒及其他化学危险品；
（三）麻醉药品、精神药品、毒性药品和放射性药品；
（四）金、银、文物和有价证券；
（五）法律、法规限制上市交易的其他商品。
-/

/- 第四项列举商品的经营限制。经营金、银、文物、有价证券的经营者，须经国家法律、法规规定的主管部门批准。 -/
inductive TradeItem where
  | gold | silver | culturalRelic | security | outsideFourthItem
  deriving DecidableEq

def meetsFourthItemRestriction (item : TradeItem) (approved : Bool) : Bool :=
  decide (item = .outsideFourthItem) || approved

theorem unapprovedListedTradeFails (item : TradeItem)
    (listed : item ≠ .outsideFourthItem) :
    meetsFourthItemRestriction item false = false := by
  simp [meetsFourthItemRestriction, listed]

example : meetsFourthItemRestriction .gold true = true := by decide
example : meetsFourthItemRestriction .culturalRelic false = false := by decide
example : meetsFourthItemRestriction .outsideFourthItem false = true := by decide

/- 原文
第三十条　公安、税务、食品卫生、畜牧兽医等行政部门可以根据需要，在市场内设置专门机构或者派驻专职人员分别负责市场的治安、税收、食品卫生监督管理和畜禽、肉类检疫检验工作。
-/

/- 税务部门的市场税收行政安排。税务部门可以根据需要，在市场内设置专门机构或者派驻专职人员负责市场税收工作。 -/
inductive TaxArrangement where
  | dedicatedOffice | fullTimeStaff | partTimeStaff

def taxArrangementWithinArticle (needed : Bool) (arrangement : TaxArrangement) : Bool :=
  match arrangement with
  | .dedicatedOffice | .fullTimeStaff => needed
  | .partTimeStaff => false

theorem taxOptionsAvailableWhenNeeded :
    taxArrangementWithinArticle true .dedicatedOffice = true ∧
    taxArrangementWithinArticle true .fullTimeStaff = true := by decide

example : taxArrangementWithinArticle true .fullTimeStaff = true := by decide
example : taxArrangementWithinArticle false .dedicatedOffice = false := by decide
example : taxArrangementWithinArticle true .partTimeStaff = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市商品交易市场管理条例»

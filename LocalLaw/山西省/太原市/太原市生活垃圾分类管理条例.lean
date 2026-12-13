import Std

/- 《太原市生活垃圾分类管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
-/

namespace LocalLaw.«山西省».«太原市».«太原市生活垃圾分类管理条例»

/- 原文
第二十一条　推行净菜上市、洁净农副产品进城。
果蔬批发市场、集贸市场的经营者或者管理者，应当配置果蔬垃圾就地处置设施。
-/

/- 市场的果蔬垃圾就地处置设施。果蔬批发市场或集贸市场的经营者或者管理者须配置就地处置设施。 -/
def produceFacilityDuty (wholesaleMarket bazaar operator manager : Bool) : Bool :=
  (wholesaleMarket || bazaar) && (operator || manager)

theorem produceFacilityDutyRequirements (wholesale bazaar operator manager : Bool) :
    produceFacilityDuty wholesale bazaar operator manager = true ↔
      (wholesale = true ∨ bazaar = true) ∧ (operator = true ∨ manager = true) := by
  simp [produceFacilityDuty, Bool.and_eq_true, Bool.or_eq_true]

example : produceFacilityDuty true false true false = true := by decide
example : produceFacilityDuty false true false true = true := by decide
example : produceFacilityDuty false false true true = false := by decide
example : produceFacilityDuty true false false false = false := by decide

/- 原文
第三十二条　生活垃圾应当按照以下方式进行分类处置：
（一）可回收物应当由依法设立的再生资源回收企业进行再生处置；
（二）有害垃圾应当进行无害化处置，其中经过分类的危险废物，由取得危险废物经营许可证的单位进行无害化处置；
（三）厨余垃圾应当按照规定进行就地就近生化处置或者交由符合规定的单位集中处置；
（四）其他垃圾应当按照规定进行无害化、资源化处置。
-/

/- 第三项厨余垃圾分类处置。按照规定就地就近进行生化处置，或者交由符合规定的单位集中处置。 -/
def kitchenWasteDisposal (localBiochemical compliantLocal centralized compliantUnit : Bool) : Bool :=
  (localBiochemical && compliantLocal) || (centralized && compliantUnit)

theorem kitchenWasteDisposalRequirements (localTreatment localComplies centralized unitComplies : Bool) :
    kitchenWasteDisposal localTreatment localComplies centralized unitComplies = true ↔
      (localTreatment = true ∧ localComplies = true) ∨
        (centralized = true ∧ unitComplies = true) := by
  simp [kitchenWasteDisposal, Bool.and_eq_true, Bool.or_eq_true]

example : kitchenWasteDisposal true true false false = true := by decide
example : kitchenWasteDisposal false false true true = true := by decide
example : kitchenWasteDisposal true false true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市生活垃圾分类管理条例»

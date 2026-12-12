import Std

/- 《宿迁市生活垃圾分类管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市生活垃圾分类管理条例»

/- 原文
第十九条　商场、超市、集贸市场等商品交易场所经营者不提供不可降解塑料袋等一次性塑料制品。
宾馆酒店、民宿等经营者按照国家有关规定不主动提供一次性用品。
餐饮服务经营者应当设置提示牌，提示消费者适量点餐，避免浪费。
公民应当增强绿色消费意识，养成绿色消费习惯，积极购买和使用绿色低碳产品，主动减少使用一次性用品、一次性塑料制品，自觉抵制过度包装。
-/

/- 经营者减量义务。分别描述交易场所、住宿和餐饮经营者的行为要求 -/
inductive OperatorKind where
  | marketplace | lodging | catering

def followsOperatorWasteRule (kind : OperatorKind) (offersDisposableNondegradablePlastic
    proactivelyOffersSingleUse hasAppropriateOrderingSign : Bool) : Bool :=
  match kind with
  | .marketplace => !offersDisposableNondegradablePlastic
  | .lodging => !proactivelyOffersSingleUse
  | .catering => hasAppropriateOrderingSign

theorem lodgingMaySupplyOnRequest (offered orderingSign : Bool) :
    followsOperatorWasteRule .lodging offered false orderingSign = true := rfl

example : followsOperatorWasteRule .marketplace false true false = true := rfl
example : followsOperatorWasteRule .catering false false false = false := rfl
example : followsOperatorWasteRule .lodging false true true = false := rfl

/- 原文
第二十八条　生活垃圾应当按照下列规定分类处置：
（一）可回收物采用资源化利用方式处置；
（二）有害垃圾由依法取得危险废物经营许可证的单位处置；
（三）厨余垃圾交由具备相应资质条件的单位，采用产沼、堆肥等资源化利用或者其他无害化方式处置；
（四）其他垃圾由符合规定的生活垃圾处置单位处置。
-/

/- 各类生活垃圾处置条件。分别按垃圾类别匹配资源化方式、处置单位许可或者资质条件 -/
inductive WasteKind where
  | recyclable | hazardous | food | other

def compliantDisposal (kind : WasteKind) (resourceRecovery
    hasHazardousWasteLicense qualifiedFoodWasteProcessor otherHarmlessMethod
    compliantHouseholdWasteProcessor : Bool) : Bool :=
  match kind with
  | .recyclable => resourceRecovery
  | .hazardous => hasHazardousWasteLicense
  | .food => qualifiedFoodWasteProcessor && (resourceRecovery || otherHarmlessMethod)
  | .other => compliantHouseholdWasteProcessor

theorem foodWasteRequiresQualificationAndMethod (licensed harmless household : Bool) :
    compliantDisposal .food true licensed false harmless household = false ∧
    compliantDisposal .food false licensed true false household = false ∧
    compliantDisposal .food false licensed true true household = true :=
  ⟨rfl, rfl, rfl⟩

example : compliantDisposal .hazardous false true false false false = true := rfl
example : compliantDisposal .recyclable false true true true true = false := rfl

end LocalLaw.«江苏省».«宿迁市».«宿迁市生活垃圾分类管理条例»

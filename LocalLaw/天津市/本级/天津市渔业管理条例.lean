import Std

/- 《天津市渔业管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
-/

namespace LocalLaw.«天津市».«本级».«天津市渔业管理条例»

/- 原文
第九条　从事养殖生产应当科学确定养殖密度，合理投饵、施肥、使用药物，不得使用含有毒有害物质的渔用饵料、饲料、饲料添加剂，不得利用污水进行养殖生产，不得污染水域环境。
-/

/- 养殖生产的环保义务。养殖生产不得使用有毒有害渔用饵料等、利用污水养殖或污染水域 -/
def aquaculturePollutionProhibition (aquacultureProduction toxicFishFeedMaterials sewageForProduction pollutesWaters : Bool) : Bool :=
  aquacultureProduction && (toxicFishFeedMaterials || sewageForProduction || pollutesWaters)

theorem aquaculturePollutionProhibitionBoundary :
    aquaculturePollutionProhibition true true true true = true ∧ aquaculturePollutionProhibition false true true true = false := by decide

example : aquaculturePollutionProhibition true true true true = true := by decide
example : aquaculturePollutionProhibition false true true true = false := by decide

/- 原文
第四十一条　非法出售水产苗种和出售、投放未经检验、检疫的水产苗种的，责令立即停止出售和投放，并按有关规定给予处罚。
-/

/- 水产苗种违法出售投放处理。非法出售或出售投放未经检验检疫苗种，责令立即停止并按规定处罚 -/
def unlawfulAquaticSeedOrders (illegalSeedSale uninspectedOrUnquarantinedSeed sale release : Bool) : Bool :=
  illegalSeedSale || (uninspectedOrUnquarantinedSeed && (sale || release))

theorem unlawfulAquaticSeedOrdersBoundary :
    unlawfulAquaticSeedOrders true true true true = true ∧ unlawfulAquaticSeedOrders false false true true = false := by decide

example : unlawfulAquaticSeedOrders true true true true = true := by decide
example : unlawfulAquaticSeedOrders false false true true = false := by decide

/- 原文
第四十二条　未取得动物检疫合格证，非法运输、销售水生动物及其产品的，责令停止经营，没收违法所得；对未售出的水生动物及其产品依法进行补检和处理。
-/

/- 无证非法运输销售的行政处置。未获动物检疫合格证而非法运输销售水生动物或产品的，责令停止及没收违法所得 -/
def uncertifiedAquaticTradePenalty (aquaticAnimalOrProduct animalQuarantineCertificate illegalTransportOrSale : Bool) : Bool :=
  aquaticAnimalOrProduct && !animalQuarantineCertificate && illegalTransportOrSale

theorem uncertifiedAquaticTradePenaltyBoundary :
    uncertifiedAquaticTradePenalty true false true = true ∧ uncertifiedAquaticTradePenalty true true true = false := by decide

example : uncertifiedAquaticTradePenalty true false true = true := by decide
example : uncertifiedAquaticTradePenalty true true true = false := by decide

/- 原文
第五十一条　本条例所称渔业船舶，是指从事渔业生产的船舶和为渔业生产提供服务的渔业辅助船舶及休闲渔业船舶，但从事国际航运的渔业辅助船舶除外。
-/

/- 渔业船舶法定范围和例外。从事生产、生产辅助及休闲渔业船舶纳入定义，国际航运的渔业辅助船例外 -/
def fisheryVesselScope (fishingProduction leisureFishery supportVessel internationalShipping : Bool) : Bool :=
  fishingProduction || leisureFishery || (supportVessel && !internationalShipping)

theorem fisheryVesselScopeBoundary :
    fisheryVesselScope true true true true = true ∧ fisheryVesselScope false false true true = false := by decide

example : fisheryVesselScope true true true true = true := by decide
example : fisheryVesselScope false false true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市渔业管理条例»

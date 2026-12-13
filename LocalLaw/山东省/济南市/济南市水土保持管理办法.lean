import Std

/- 《济南市水土保持管理办法》
济南市人民代表大会常务委员会 · 国家库快照版本 ff8080816f21a161016f227cac580694
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
-/

namespace LocalLaw.«山东省».«济南市».«济南市水土保持管理办法»

/- 原文
第十三条　山区、丘陵区、沿黄风沙地区的水土保持林、水源涵养林、防风固沙林只准进行补植抚育和更新性质的采伐。
-/

/- 全文。列举地区的保持林涵养林及防沙林只准采取补植抚育和更新性质采伐。 -/
def limitedConservationFelling13 (mountain hill yellowRiverSandRegion designatedForest replantingTending renewalFelling : Bool) : Bool := (mountain || hill || yellowRiverSandRegion) && designatedForest && (replantingTending || renewalFelling)
theorem limitedConservationFelling13Positive : limitedConservationFelling13 false false true true false true = true := rfl
example : limitedConservationFelling13 false false true true false true = true := rfl
example : limitedConservationFelling13 false false true true false false = false := rfl

end LocalLaw.«山东省».«济南市».«济南市水土保持管理办法»

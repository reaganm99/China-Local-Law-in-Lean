import Std

/- 《鞍山市矿山扬尘污染防治规定》
鞍山市人民代表大会常务委员会 · 索引公布日 2024-06-27，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市矿山扬尘污染防治规定»

/- 原文
第十三条　本规定所称易产生扬尘物料是指：破碎后的菱镁矿（粉）、破碎后的滑石矿（粉）、破碎后的白云石、破碎后的铁矿石、破碎后的岩石、铁精粉、铁尾矿、煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土、生石灰、烧结矿、球团矿、焦炭、矿渣粉、生料、矿渣、硅石、石灰石、熟料、水渣、钢渣、脱硫灰、除尘灰、渣土等。
-/

/- 明确列举的物料。区分明列物料与其余情形，对条文的开放列举不作穷尽认定 -/
inductive Material where
  | crushedMagnesite | crushedTalc | crushedDolomite | crushedIronOre
  | crushedRock | ironConcentrate | ironTailings | coal | coalGangue
  | coalSlag | coalAsh | cement | lime | gypsum | sandAndSoil | quicklime
  | sinter | pellets | coke | slagPowder | rawMeal | slag | silicaRock
  | limestone | clinker | granulatedSlag | steelSlag | desulfurizationAsh
  | collectedDust | spoil | other

def isExpresslyListed : Material → Bool
  | .other => false
  | _ => true

theorem crushedIronOreIsListed : isExpresslyListed .crushedIronOre = true := rfl

example : isExpresslyListed .ironTailings = true := rfl
example : isExpresslyListed .other = false := rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市矿山扬尘污染防治规定»

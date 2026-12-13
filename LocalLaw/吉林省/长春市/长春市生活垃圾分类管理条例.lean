import Std

/- 《长春市生活垃圾分类管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2019-04-11，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
-/

namespace LocalLaw.«吉林省».«长春市».«长春市生活垃圾分类管理条例»

/- 原文
第二十二条　本市生活垃圾分为以下四类：
1.  有害垃圾，指可能对人体健康或者自然环境造成直接或者潜在危害的生活垃圾。包括废电池（镉镍电池、氧化汞电池、铅蓄电池等），废荧光灯管（日光灯管、节能灯等），废温度计，废血压计，废药品及其包装物，废油漆、溶剂及其包装物，废杀虫剂、消毒剂及其包装物，废胶片及废相纸等；
（二）易腐垃圾，指餐饮经营者、单位食堂等生产过程中产生的餐厨垃圾，居民家庭生活中产生的厨余垃圾和集贸市场产生的易腐性垃圾等有机垃圾。包括蔬菜瓜果垃圾、腐肉、肉碎骨、蛋壳、畜禽产品内脏、废弃食用油脂、剩菜剩饭等；
（三）可回收物，指适宜回收和资源利用的生活垃圾。包括废塑料、废金属、废包装物、废旧纺织物、废玻璃、废纸塑铝复合包装等；
（四）其他垃圾，指除有害垃圾、易腐垃圾、可回收物之外的所有生活垃圾的总称。包括被污染的纸张、无法再生的生活用品、烟蒂、尘土等。
-/

/- 全文。生活垃圾分有害、易腐、可回收及其余剩余类。 -/
def householdWasteCategories22 (municipalHouseholdWaste hazardous perishable recyclable residual : Bool) : Bool := municipalHouseholdWaste && (hazardous || perishable || recyclable || residual)
theorem householdWasteCategories22Positive : householdWasteCategories22 true false false false true = true := rfl
example : householdWasteCategories22 true false false false true = true := rfl
example : householdWasteCategories22 false false false false true = false := rfl

/- 原文
第三十条　其他垃圾由政府通过招投标方式依法确定的服务企业上门收集，并使用密闭车辆运输至生活垃圾转运站，再由环卫作业单位运输至生活垃圾焚烧发电厂或者生活垃圾填埋场实施无害化处置。
-/

/- 全文。其他垃圾由依法招标企业上门收集密闭运至站，再由环卫单位运至焚烧或填埋设施。 -/
def residualWasteCustody30 (residual tenderedService collectionAtDoor sealedTransportToStation sanitationTransport approvedDestination : Bool) : Bool := residual && tenderedService && collectionAtDoor && sealedTransportToStation && sanitationTransport && approvedDestination
theorem residualWasteCustody30Positive : residualWasteCustody30 true true true true true true = true := rfl
example : residualWasteCustody30 true true true true true true = true := rfl
example : residualWasteCustody30 true true true false true true = false := rfl

/- 原文
第三十一条　在未建立餐厨、厨余垃圾末端处理系统区域内的生活垃圾按照有害垃圾、可回收物和其他垃圾（含餐厨垃圾和厨余垃圾）进行分类收集、运输和处置。
-/

/- 全文。未建餐厨厨余末端系统区域使用三分类，餐厨厨余计入其他垃圾。 -/
def threeWasteStreams31 (noTerminalFoodWasteSystem tracksHazardous tracksRecyclables includesKitchenInResidual : Bool) : Bool := noTerminalFoodWasteSystem && tracksHazardous && tracksRecyclables && includesKitchenInResidual
theorem threeWasteStreams31Positive : threeWasteStreams31 true true true true = true := rfl
example : threeWasteStreams31 true true true true = true := rfl
example : threeWasteStreams31 true true true false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市生活垃圾分类管理条例»

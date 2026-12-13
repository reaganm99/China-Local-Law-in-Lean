import Std

/- 《襄阳市城市生活垃圾治理条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市城市生活垃圾治理条例»

/- 原文
第三条　本条例所称城市生活垃圾（以下简称生活垃圾），是指单位和个人在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、法规规定视为生活垃圾的固体废物。
-/

/- 城市生活垃圾定义。固体废物符合生活来源、生活服务来源或法定视同任一项即可。 -/
def urbanWaste (solid daily service deemed : Bool) : Bool :=
  solid && (daily || service || deemed)
theorem deemedSolidWasteIncluded (daily service : Bool) : urbanWaste true daily service true = true := by
  simp [urbanWaste]
example : urbanWaste true false true false = true := rfl
example : urbanWaste false false false true = false := rfl

/- 原文
第十四条　生活垃圾分为以下四类：
（一）可回收物，是指废弃的纸张、塑料、金属、玻璃、纺织物、电器电子产品等适宜回收和再生利用的物质；
（二）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾；
（三）有害垃圾，是指废弃的充电电池、扣式电池、荧光灯管、药品、杀虫剂等生活垃圾中，对人体健康、自然环境造成直接或者潜在危害的物质；
（四）其他垃圾，是指除可回收物、厨余垃圾和有害垃圾之外的生活垃圾。
市人民政府可以根据前款规定制定公布生活垃圾分类细化目录，并根据情势变化适时予以调整。
-/

/- 四类垃圾的兜底类别。以已经确定为生活垃圾为前提，在排除其他三个类别后适用其他垃圾。 -/
def residualUrbanWaste (recyclable kitchen harmful : Bool) : Bool :=
  !(recyclable || kitchen || harmful)
theorem recyclableExcludedFromResidual (kitchen harmful : Bool) :
    residualUrbanWaste true kitchen harmful = false := rfl
example : residualUrbanWaste false false false = true := rfl
example : residualUrbanWaste false true false = false := rfl

/- 原文
第二十七条　从事生活垃圾经营性收运处置服务的单位，依法应当取得行政许可的，未取得许可不得从事生活垃圾经营性收集、运输和处理活动。
-/

/- 经营性生活垃圾收运处置的许可限制。依法应当取得许可的单位未取得许可时禁止开展相关活动。 -/
def commercialServiceBarred (legallyRequired permitObtained : Bool) : Bool :=
  legallyRequired && !permitObtained
theorem requiredPermitMissingBarsService : commercialServiceBarred true false = true := rfl
example : commercialServiceBarred true true = false := rfl
example : commercialServiceBarred false false = false := rfl

end LocalLaw.«湖北省».«襄阳市».«襄阳市城市生活垃圾治理条例»

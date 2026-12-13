import Std

/- 《榆林市生活垃圾分类管理办法》
榆林市人民代表大会常务委员会 · 索引公布日 2025-12-03，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市生活垃圾分类管理办法»

/- 原文
第三条　生活垃圾分为以下四类：
（一）可回收物，指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
（二）有害垃圾，指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品和电池等；
（三）厨余垃圾，指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾；
（四）其他垃圾，指除可回收物、有害垃圾、厨余垃圾外的生活垃圾。
-/

/- 第三条四类生活垃圾。其他垃圾是前三类以外的生活垃圾。 -/
def isOtherWaste (recyclable hazardous kitchen : Bool) : Bool :=
  !(recyclable || hazardous || kitchen)
theorem recyclable_not_other (h k : Bool) : isOtherWaste true h k = false := rfl
example : isOtherWaste false false false = true := rfl
example : isOtherWaste false true false = false := rfl

end LocalLaw.«陕西省».«榆林市».«榆林市生活垃圾分类管理办法»

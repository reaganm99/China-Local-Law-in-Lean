import Std

/- 《济南高新技术产业开发区条例》
济南市人民代表大会常务委员会 · 索引公布日 2003-01-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
-/

namespace LocalLaw.«山东省».«济南市».«济南高新技术产业开发区条例»

/- 原文
第五十五条　高新区行政事业性收费的项目、范围、标准、依据和手续，应当予以公开，除国家和省人民政府规定的收费外，任何单位不得向高新区内的企业和其他市场主体收取费用。
-/

/- 收费禁令。除国家和省政府规定外禁止收费，合法行政事业收费项目范围标准依据手续须公开。 -/
def zoneFeeBar55 (inHighTechZone marketParticipant charge nationallyAuthorized provinciallyAuthorized : Bool) : Bool := inHighTechZone && marketParticipant && charge && !(nationallyAuthorized || provinciallyAuthorized)
theorem zoneFeeBar55Positive : zoneFeeBar55 true true true false false = true := rfl
example : zoneFeeBar55 true true true false false = true := rfl
example : zoneFeeBar55 true true true false true = false := rfl

end LocalLaw.«山东省».«济南市».«济南高新技术产业开发区条例»

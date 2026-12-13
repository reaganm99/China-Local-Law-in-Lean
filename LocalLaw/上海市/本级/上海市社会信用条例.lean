import Std

/- 《上海市社会信用条例》
上海市人民代表大会常务委员会 · 索引公布日 2017-06-23，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
-/

namespace LocalLaw.«上海市».«本级».«上海市社会信用条例»

/- 原文
第十二条　市公共信用信息服务平台是本市社会信用体系建设的基础平台，承担信用信息互联互通的枢纽作用，对接国家信用信息共享平台和其他省（自治区、直辖市）信用信息平台，做好公共信用信息共享、发布和服务工作。
-/

/- 全文。市信用平台对接国家及异地平台并承担共享发布服务。 -/
def municipalCreditPlatform12 (cityCreditPlatform connectsNational connectsOtherRegions providesSharingPublicationServices : Bool) : Bool := cityCreditPlatform && connectsNational && connectsOtherRegions && providesSharingPublicationServices
theorem municipalCreditPlatform12Positive : municipalCreditPlatform12 true true true true = true := rfl
example : municipalCreditPlatform12 true true true true = true := rfl
example : municipalCreditPlatform12 true false true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市社会信用条例»

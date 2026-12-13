import Std

/- 《广州市政务服务条例》
广州市人民代表大会常务委员会 · 索引公布日 2025-04-10，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
-/

namespace LocalLaw.«广东省».«广州市».«广州市政务服务条例»

/- 原文
第二十三条　中央、省驻穗机构的政务服务事项进入市、区政务服务中心综合受理、办理的，参照本条例执行，国家、省另有规定的除外。
-/

/- 全文。驻穗中央省机构事项进入市区中心综合受理时参照本条例，国家省另有规定除外。 -/
def guangzhouServiceReference23 (centralResidentAgency provincialResidentAgency integratedCityDistrictCenter nationalOrProvincialException : Bool) : Bool := (centralResidentAgency || provincialResidentAgency) && integratedCityDistrictCenter && !nationalOrProvincialException
theorem guangzhouServiceReference23Positive : guangzhouServiceReference23 false true true false = true := rfl
example : guangzhouServiceReference23 false true true false = true := rfl
example : guangzhouServiceReference23 false true true true = false := rfl

end LocalLaw.«广东省».«广州市».«广州市政务服务条例»

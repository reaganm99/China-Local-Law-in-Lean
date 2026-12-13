import Std

/- 《渭南市城海绵城市建设管理条例》
渭南市人民代表大会常务委员会 · 索引公布日 2023-11-06，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
-/

namespace LocalLaw.«陕西省».«渭南市».«渭南市城海绵城市建设管理条例»

/- 原文
第二条　本市行政区域内海绵城市规划、建设、维护、管理等活动适用于本条例。
-/

/- 适用范围。本市行政区域内的海绵城市规划、建设、维护、管理等活动纳入适用范围。 -/
def spongeCityOrdinanceApplies (insideCity spongeCityActivity : Bool) : Bool := insideCity && spongeCityActivity

theorem spongeCityOrdinanceAppliesRule (spongeCityActivity : Bool) : spongeCityOrdinanceApplies true spongeCityActivity = spongeCityActivity := rfl

example : spongeCityOrdinanceApplies true true = true := rfl
example : spongeCityOrdinanceApplies false true = false := rfl

/- 原文
第二十九条　本条例所称海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，以及建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
（一）绿色屋顶、透水铺装、下沉式绿地、雨水花园、生物滞留池、渗透塘、渗井等滞蓄渗透设施；
（二）湿塘、蓄水池、雨水罐等集蓄利用设施；
（三）调节塘、调节池等调节设施；
（四）植草沟、渗管、渗渠等转输设施；
（五）植被缓冲带、人工土壤渗滤、雨水湿地、初期雨水弃流等净化设施；
（六）具有控制城市雨水径流功能的其他设施。
-/

/- 海绵城市设施的功能与方式。本条例所称海绵城市设施采用自然生态系统或人工模拟自然生态系统控制城市雨水径流。 -/
def qualifiesAsRunoffFacility (usesEcologicalSystem controlsUrbanRunoff : Bool) : Bool := usesEcologicalSystem && controlsUrbanRunoff

theorem qualifiesAsRunoffFacilityRule (usesEcologicalSystem : Bool) : qualifiesAsRunoffFacility usesEcologicalSystem true = usesEcologicalSystem := by cases usesEcologicalSystem <;> rfl

example : qualifiesAsRunoffFacility true true = true := rfl
example : qualifiesAsRunoffFacility true false = false := rfl

end LocalLaw.«陕西省».«渭南市».«渭南市城海绵城市建设管理条例»

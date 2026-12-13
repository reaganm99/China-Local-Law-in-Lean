import Std

/- 《朔州市大气污染防治条例》
朔州市人民代表大会常务委员会 · 索引公布日 2019-12-04，施行日 2019-12-20
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市大气污染防治条例»

/- 原文
第十三条　禁煤区内，除煤电、集中供热和原料用煤企业外，禁止向禁煤区运输或者在禁煤区内储存、销售和燃用煤炭及其制品。
地方各级人民政府应当采取措施，加强民用散煤的管理，禁止销售不符合民用散煤质量标准的煤炭，鼓励居民燃用优质煤炭和洁净型煤，推广节能环保型炉灶。
-/

/- 禁煤区运输、储存、销售和燃用。向禁煤区运输煤炭及其制品，或在禁煤区储存、销售或燃用，适用禁令，煤电、集中供热和原料用煤企业例外 -/
inductive CoalActivity where
  | transportIntoZone | storeInZone | sellInZone | burnInZone | other

def coalZoneProhibition (coalOrProduct coalPower districtHeat feedstock : Bool)
    (activity : CoalActivity) : Bool :=
  coalOrProduct && !(coalPower || districtHeat || feedstock) &&
    (match activity with | .other => false | _ => true)

theorem districtHeatExempt (coalOrProduct coalPower feedstock : Bool)
    (activity : CoalActivity) :
    coalZoneProhibition coalOrProduct coalPower true feedstock activity = false := by
  cases coalPower <;> simp [coalZoneProhibition]

example : coalZoneProhibition true false false false .transportIntoZone = true := by decide
example : coalZoneProhibition true false true false .burnInZone = false := by decide
example : coalZoneProhibition true false false false .other = false := by decide

/- 原文
第三十六条　市、县（市、区）人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据应急需要可以采取下列应急措施，相关单位和个人应当配合：
（一）责令有关企业停产、限产或者错峰生产；
（二）限制部分机动车行驶；
（三）禁止燃放烟花爆竹；
（四）停止工地土石方作业和建筑物拆除施工；
（五）全面停止露天烧烤；
（六）停止幼儿园和学校组织的户外活动；
（七）组织开展人工影响天气作业；
（八）其他应急措施。
-/

/- 第三十六条第六项列举的户外活动应急措施。市、县（市、区）人民政府在重污染天气应急响应中，根据应急需要可以停止幼儿园和学校组织的户外活动 -/
def mayStopSchoolOutdoorActivity (heavyPollutionResponse emergencyNeed school kindergarten outdoor : Bool) : Bool :=
  heavyPollutionResponse && emergencyNeed && (school || kindergarten) && outdoor

theorem indoorActivitiesOutsideListedMeasure (response need school kindergarten : Bool) :
    mayStopSchoolOutdoorActivity response need school kindergarten false = false := by
  simp [mayStopSchoolOutdoorActivity]

example : mayStopSchoolOutdoorActivity true true false true true = true := by decide
example : mayStopSchoolOutdoorActivity true false true false true = false := by decide
example : mayStopSchoolOutdoorActivity true true false false true = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市大气污染防治条例»

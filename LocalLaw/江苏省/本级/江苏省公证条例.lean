import Std

/- 《江苏省公证条例》
江苏省人民代表大会常务委员会 · 索引公布日 2011-09-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
-/

namespace LocalLaw.«江苏省».«本级».«江苏省公证条例»

/- 原文
第十条　因不可抗力或者其他正当理由，执业区域范围内的公证机构无法受理或者办理公证业务的，设区的市人民政府司法行政部门可以明确由符合条件的其他公证机构办理；公证业务跨设区的市行政区域的，由省人民政府司法行政部门予以明确。
-/

/- 公证业务指定办理。原辖区机构因不可抗力或者其他正当理由无法受理或办理时，按是否跨市确定指定办理的司法行政层级。 -/
inductive DesignatingLevel where
  | city | province
  deriving DecidableEq

def designatingLevel (unable forceMajeure otherJustification crossCity : Bool) :
    Option DesignatingLevel :=
  if unable && (forceMajeure || otherJustification) then
    if crossCity then some .province else some .city
  else none

theorem crossCityUsesProvince (forceMajeure otherJustification : Bool)
    (reason : (forceMajeure || otherJustification) = true) :
    designatingLevel true forceMajeure otherJustification true = some .province := by
  cases forceMajeure <;> cases otherJustification <;> simp_all [designatingLevel]

example : designatingLevel true true false false = some .city := by decide
example : designatingLevel true false false true = none := by decide

/- 原文
第十六条　自然人、法人或者其他组织申请办理公证，可以向住所地、经常居住地、行为地或者事实发生地的公证机构提出。
申请办理涉及不动产的公证，应当向不动产所在地的公证机构提出；申请办理涉及不动产的委托、声明、赠与、遗嘱的公证，可以适用前款规定。
申请办理公证的当事人应当向公证机构如实说明申请公证事项的有关情况，提供真实、合法、充分的证明材料。
-/

/- 公证申请地点。用四类一般联系地点和不动产所在地表达可申请地点，委托、声明、赠与、遗嘱涉及不动产时可适用一般规则。 -/
def validApplicationLocation (realEstate exception atSitus domicile habitualResidence
    actLocation factLocation : Bool) : Bool :=
  let ordinaryLocation := domicile || habitualResidence || actLocation || factLocation
  if realEstate then atSitus || (exception && ordinaryLocation) else ordinaryLocation

theorem ordinaryRealEstateRequiresSitus (domicile habitualResidence actLocation factLocation : Bool) :
    validApplicationLocation true false false domicile habitualResidence actLocation factLocation =
      false := by
  rfl

example : validApplicationLocation true true false false true false false = true := by decide
example : validApplicationLocation false false true false false false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省公证条例»

import Std

/- 《晋城市大气污染防治条例》
晋城市人民代表大会常务委员会 · 索引公布日 2020-06-19，施行日 2020-06-19
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市大气污染防治条例»

/- 原文
第二十三条　市、县（市、区）建成区内的裸露地面和城乡结合部暂不开发的裸露土地，宜绿化的，应当实施绿化；不宜绿化的，应当实施固化、硬化或者透水铺装，消除裸露地面扬尘污染。
绿化、固化、硬化或者透水铺装的责任人按照下列规定确定：国有土地由使用人或者管理人负责；集体土地由所有人或者使用人负责；没有使用人或者管理人的国有土地，由市、县（市、区）人民政府确定的部门负责。
-/

/- 适用范围内裸露土地的扬尘防治方式。适宜绿化的应绿化，不宜绿化的应固化、硬化或透水铺装。 -/
def bareGroundTreatment (suitable planted stabilized hardened permeable : Bool) : Bool :=
  if suitable then planted else stabilized || hardened || permeable

theorem alternativeTreatmentRequired {suitable planted stabilized hardened permeable : Bool}
    (h : bareGroundTreatment suitable planted stabilized hardened permeable = true)
    (unsuitable : suitable = false) : stabilized || hardened || permeable = true := by
  simpa [bareGroundTreatment, unsuitable] using h

example : bareGroundTreatment false false false false true = true := by decide
example : bareGroundTreatment true false true true true = false := by decide

/- 原文
第二十五条　市、县（市、区）人民政府应当划定并公布禁煤区，禁煤区范围内除煤电、集中供热和原料用煤企业外，禁止向禁煤区运输或者在禁煤区内储存、销售、燃用散煤或者煤制品。
-/

/- 禁煤区内散煤或煤制品交易及使用相关禁令。向禁煤区运输或在区内储存、销售、燃用散煤或煤制品，煤电、集中供热和原料用煤企业除外。 -/
def coalRestriction (listedFuel listedZoneActivity coalPower centralHeating feedstock : Bool) : Bool :=
  listedFuel && listedZoneActivity && !(coalPower || centralHeating || feedstock)

theorem heatingEnterpriseException (listedFuel listedZoneActivity coalPower feedstock : Bool) :
    coalRestriction listedFuel listedZoneActivity coalPower true feedstock = false := by
  simp [coalRestriction]

example : coalRestriction true true false false false = true := by decide
example : coalRestriction true true false false true = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市大气污染防治条例»

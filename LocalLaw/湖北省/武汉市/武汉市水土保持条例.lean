import Std

/- 《武汉市水土保持条例》
武汉市人民代表大会常务委员会 · 索引公布日 2022-06-23，施行日 2022-06-23
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市水土保持条例»

/- 原文
第一条　根据《中华人民共和国水土保持法》、《中华人民共和国水土保持法实施条例》、《湖北省实施〈中华人民共和国水土保持法〉办法》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法依据。国法、实施条例和湖北省实施办法均为明列依据。 -/
def listedBases (law regulation measure : Bool) : Bool :=
  law && regulation && measure
theorem listedBases_criterion (law regulation measure : Bool) :
    listedBases law regulation measure = (law && regulation && measure) := rfl
example : listedBases true true true = true := by decide
example : listedBases true false true = false := by decide

/- 原文
第九条　江河、湖泊、水库、港渠、塘堰等滨水地带的水土保持，应当符合防洪安全要求，除必须的硬化措施外，应当采取生态方法，建设滨水绿化带。
-/

/- 滨水水土保持。应符合防洪安全要求，非必须硬化处采取生态方法建绿化带。 -/
def waterfront (safe essentialHardening ecological greenBelt : Bool) : Bool :=
  safe && (essentialHardening || (ecological && greenBelt))
theorem waterfront_criterion (safe essentialHardening ecological greenBelt : Bool) :
    waterfront safe essentialHardening ecological greenBelt = (safe && (essentialHardening || (ecological && greenBelt))) := rfl
example : waterfront true false true true = true := by decide
example : waterfront false true true true = false := by decide

/- 原文
第十六条　建设公园、广场、人行道、露天停车场等市政设施，除必须的硬化措施外，应当种植林草，使用透水、蓄水新技术、新材料代替硬覆盖，通过雨水入渗增加土壤涵水量，预防裸露地面的水土流失，改善生态环境。
-/

/- 市政设施覆盖。非必须硬化处种植林草并采用透水蓄水技术和材料。 -/
def municipalSurface (essential planted permeable retainsWater : Bool) : Bool :=
  essential || (planted && permeable && retainsWater)
theorem municipalSurface_criterion (essential planted permeable retainsWater : Bool) :
    municipalSurface essential planted permeable retainsWater = (essential || (planted && permeable && retainsWater)) := rfl
example : municipalSurface false true true true = true := by decide
example : municipalSurface false true false true = false := by decide

/- 原文
第十七条　因开发建设活动造成水土流失的，应当按照谁造成水土流失谁负责治理的原则，由责任人按照国家规定的标准进行治理。
-/

/- 流失治理责任。开发建设造成水土流失时由责任人按国家标准治理。 -/
def remediation (caused byResponsibleParty meetsStandard : Bool) : Bool :=
  !caused || (byResponsibleParty && meetsStandard)
theorem remediation_criterion (caused byResponsibleParty meetsStandard : Bool) :
    remediation caused byResponsibleParty meetsStandard = (!caused || (byResponsibleParty && meetsStandard)) := rfl
example : remediation true true true = true := by decide
example : remediation true false true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市水土保持条例»

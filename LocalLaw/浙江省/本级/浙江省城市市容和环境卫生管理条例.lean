import Std

/- 《浙江省城市市容和环境卫生管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
-/

namespace LocalLaw.«浙江省».«本级».«浙江省城市市容和环境卫生管理条例»

/- 原文
第二条　本条例适用于本省行政区域内城市建成区的市容和环境卫生的管理。
县人民政府所在地镇（中心城区）、其他镇的建成区和开发区（园区）等实行城市化管理的区域以及县级以上人民政府划定并公布的其他区域的市容和环境卫生管理，除本条例有特别规定的外，按照本条例关于城市建成区的规定执行。
-/

/- 适用城市建成区规定的地域范围。省内城市建成区直接适用。实行城市化管理的区域和县级以上政府划定并公布的其他区域，除条例有特别规定外，适用城市建成区规定。 -/
def followsBuiltUpAreaRules
    (inProvince cityBuiltUp urbanManaged designated published specialRule : Bool) : Bool :=
  inProvince && (cityBuiltUp || (!specialRule && (urbanManaged || (designated && published))))

theorem designationAloneInsufficient (inProvince specialRule : Bool) :
    followsBuiltUpAreaRules inProvince false false true false specialRule = false := by
  cases inProvince <;> cases specialRule <;> decide

example : followsBuiltUpAreaRules true false false true true false = true := by decide
example : followsBuiltUpAreaRules true false true false false true = false := by decide

/- 原文
第二十六条　从事城市建筑垃圾处置的单位，应当按照国家有关规定取得核准文件。
从事城市生活垃圾经营性清扫、收集、运输、处理服务的单位，应当按照国家有关规定取得服务许可证。
-/

/- 两类垃圾处置或服务主体的证件要求。从事城市建筑垃圾处置的单位应取得核准文件，从事城市生活垃圾经营性服务的单位应取得服务许可证。 -/
def wasteDocumentsComply
    (constructionDisposal commercialHouseholdService approval serviceLicense : Bool) : Bool :=
  (!constructionDisposal || approval) && (!commercialHouseholdService || serviceLicense)

theorem bothWasteActivitiesRequireBothDocuments (approval license : Bool) :
    wasteDocumentsComply true true approval license = true ↔
      approval = true ∧ license = true := by
  cases approval <;> cases license <;> decide

example : wasteDocumentsComply true true true true = true := by decide
example : wasteDocumentsComply true true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省城市市容和环境卫生管理条例»

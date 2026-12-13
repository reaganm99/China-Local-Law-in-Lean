import Std

/- 《镇江市河道管理条例》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市河道管理条例»

/- 原文
第四条　除由流域管理机构和省水行政主管部门直接管理的流域性河道外，本市河道划分为市级河道、县级河道和镇级河道。
区域性骨干河道、跨县重要河道为市级河道，由市水行政主管部门实施管理，也可以根据统一规划和管理技术要求，由县级市（区）水行政主管部门实施管理。
县域重要河道为县级河道，其他河道为镇级河道。县级河道和镇级河道由县级市（区）人民政府明确河道管理单位。
-/

/- 市级河道的识别。以本市非流域管理机构和省水行政主管部门直接管理的流域性河道为范围，以区域性骨干或跨县重要河道识别市级河道。 -/
def municipalClassification (directBasinManagement backbone crossCountyImportant : Bool) : Bool :=
  !directBasinManagement && (backbone || crossCountyImportant)

theorem directManagementExcludesMunicipalClassification (backbone crossCountyImportant : Bool) :
    municipalClassification true backbone crossCountyImportant = false := by
  rfl

example : municipalClassification false false true = true := by decide
example : municipalClassification true true true = false := by decide
example : municipalClassification false false false = false := by decide

/- 原文
第六条　市、县级市（区）人民政府应当按照《江苏省水利工程管理条例》的规定划定河道管理范围。与河道具有水力联系，共同发挥水利功能的沟叉、贮水湖塘洼淀等，为河道不可分割部分，应当划定为河道管理范围。
-/

/- 相连沟叉、湖塘和洼淀的纳入条件。对条文列举的沟叉、贮水湖塘洼淀等，检查水力联系和共同发挥水利功能两项条件。 -/
def includeConnectedFeature (hydraulicConnection sharedWaterFunction : Bool) : Bool :=
  hydraulicConnection && sharedWaterFunction

theorem connectedFeatureIncluded (connection shared : Bool)
    (hc : connection = true) (hs : shared = true) :
    includeConnectedFeature connection shared = true := by
  rw [hc, hs]
  rfl

example : includeConnectedFeature true true = true := by decide
example : includeConnectedFeature true false = false := by decide
example : includeConnectedFeature false true = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市河道管理条例»


/- 《镇江市河道管理条例》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市河道管理条例».Extra22

/- 原文
第二十二条　禁止在河道管理范围内养殖、投放、丢弃外来物种或者其他非本地物种种质资源。
违反前款规定，由农业农村主管部门依照《中华人民共和国生物安全法》、《中华人民共和国长江保护法》等有关规定处理。
-/

/- 范围与行政处理主体。在河道管理范围内的法定外来物种违法事项由农业农村主管部门依照相关规定处理。 -/
def riverAdministrationEnforcement22 (managedRiverArea nonlocalSpeciesOrResource coveredConduct agricultureAuthority : Bool) : Bool := managedRiverArea && nonlocalSpeciesOrResource && coveredConduct && agricultureAuthority
theorem riverAdministrationEnforcement22Positive : riverAdministrationEnforcement22 true true true true = true := rfl
example : riverAdministrationEnforcement22 true true true true = true := rfl
example : riverAdministrationEnforcement22 true false true true = false := rfl

end LocalLaw.«江苏省».«镇江市».«镇江市河道管理条例».Extra22

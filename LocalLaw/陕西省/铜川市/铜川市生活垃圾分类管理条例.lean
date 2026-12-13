import Std

/- 《铜川市生活垃圾分类管理条例》
铜川市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
-/

namespace LocalLaw.«陕西省».«铜川市».«铜川市生活垃圾分类管理条例»

/- 原文
第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律法规规定视为生活垃圾的固体废物。
-/

/- 生活垃圾的认定。固体废物由日常生活或其服务活动产生，或者依法视为生活垃圾，即可归入生活垃圾。 -/
def statutoryDesignationSufficesForSolidWasteRule (solid daily service designated : Bool) : Bool :=
  solid && (daily || service || designated)

theorem statutoryDesignationSufficesForSolidWaste  : statutoryDesignationSufficesForSolidWasteRule true false false true = true := by rfl

example : statutoryDesignationSufficesForSolidWasteRule true false true false = true := by decide
example : statutoryDesignationSufficesForSolidWasteRule false true true true = false := by decide

/- 原文
第四条　生活垃圾分为以下四类：
（一）可回收物，指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
（二）有害垃圾，指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废电池、消毒剂、过期药品、废荧光灯管、水银体温计等；
（三）厨余垃圾，指易腐烂的、含有机质的生活垃圾，分为家庭厨余垃圾、餐厨垃圾和其他厨余垃圾，包括剩菜剩饭、菜帮菜叶、瓜皮果核、食物残渣等；
（四）其他垃圾，指除可回收物、有害垃圾、厨余垃圾外的生活垃圾。
-/

/- 其他垃圾的排除条件。属于生活垃圾且可回收、有害和厨余三类均不适用时，归入其他垃圾。 -/
def recyclableWasteExcludedFromOtherRule (domestic recyclable harmful kitchen : Bool) : Bool :=
  domestic && !(recyclable || harmful || kitchen)

theorem recyclableWasteExcludedFromOther (a b c : Bool) : recyclableWasteExcludedFromOtherRule a true b c = false := by
  simp [recyclableWasteExcludedFromOtherRule]

example : recyclableWasteExcludedFromOtherRule true false false false = true := by decide
example : recyclableWasteExcludedFromOtherRule true true false false = false := by decide

/- 原文
第四十六条　政府鼓励、支持生活垃圾分类新技术、新工艺、新材料、新装备的研发利用，推进运用信息网络等科技手段提高生活垃圾分类管理智能化水平。
-/

/- 政府鼓励支持的研发和利用。符合生活垃圾分类用途且属于列举的新技术、新工艺、新材料或新装备的研发利用属于鼓励支持范围。 -/
def newEquipmentDevelopmentInSupportScopeRule (forClassification newTechnology newProcess newMaterial newEquipment developmentOrUse : Bool) : Bool :=
  forClassification && (newTechnology || newProcess || newMaterial || newEquipment) && developmentOrUse

theorem newEquipmentDevelopmentInSupportScope  : newEquipmentDevelopmentInSupportScopeRule true false false false true true = true := by rfl

example : newEquipmentDevelopmentInSupportScopeRule true false true false false true = true := by decide
example : newEquipmentDevelopmentInSupportScopeRule false false true false false true = false := by decide

/- 原文
第五十六条　经国务院或者省级人民政府批准设立的各类开发区依照市人民政府授权，在本区域内履行生活垃圾分类管理职责。
-/

/- 开发区履职权限。国务院或省级人民政府批准设立的开发区，经市人民政府授权在本区域履职。 -/
def zoneDutiesRequireCityAuthorizationRule (stateCouncil provincial cityAuthorization inZone : Bool) : Bool :=
  (stateCouncil || provincial) && cityAuthorization && inZone

theorem zoneDutiesRequireCityAuthorization (a b c : Bool) : zoneDutiesRequireCityAuthorizationRule a b false c = false := by
  simp [zoneDutiesRequireCityAuthorizationRule]

example : zoneDutiesRequireCityAuthorizationRule false true true true = true := by decide
example : zoneDutiesRequireCityAuthorizationRule true false true false = false := by decide

end LocalLaw.«陕西省».«铜川市».«铜川市生活垃圾分类管理条例»

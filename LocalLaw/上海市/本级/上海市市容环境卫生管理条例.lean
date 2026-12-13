import Std

/- 《上海市市容环境卫生管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-09-22，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
-/

namespace LocalLaw.«上海市».«本级».«上海市市容环境卫生管理条例»

/- 原文
第一条　为了践行"人民城市人民建，人民城市为人民"重要理念，加强市容和环境卫生管理，保障城市整洁、有序、温馨、安全、美观，实现高效能治理，创造高品质生活，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等有关法律、行政法规规定，结合本市实际，制定本条例。
-/

/- 立法目的与依据。条例依据固体废物污染环境防治法、城市市容和环境卫生管理条例等法律、行政法规。 -/
inductive SanitationBasis where
  | solidWasteLaw | nationalAppearanceRegulation
  | localCircumstances

def isNamedSanitationBasis : SanitationBasis → Bool
  | .localCircumstances => false
  | _ => true

theorem SanitationNamed : isNamedSanitationBasis .solidWasteLaw = true := by decide

example : isNamedSanitationBasis .solidWasteLaw = true := by decide
example : isNamedSanitationBasis .localCircumstances = false := by decide

/- 原文
第九条　本市推动市容环境卫生管理数字化转型，依托"一网通办""一网统管"平台，与公安、住房城乡建设管理、交通、水务、房屋管理、城管执法等部门共享市容环境卫生领域相关行政许可、行政处罚等信息，利用智能技术和网格化管理等方式，实现集感知、分析、处置、执法、服务为一体的智慧管理。
-/

/- 数字化管理信息共享。市容环境卫生领域行政许可、行政处罚信息纳入跨部门共享。 -/
def sanitationInformationShared (inSanitationField administrativeLicense administrativePenalty : Bool) : Bool :=
  inSanitationField && (administrativeLicense || administrativePenalty)

theorem sanitationInformationSharedApplies : sanitationInformationShared true false true = true := by decide

example : sanitationInformationShared true false true = true := by decide
example : sanitationInformationShared false false true = false := by decide

/- 原文
第十六条　本市通过提高城乡容貌标准，规范影响城乡容貌的行为，完善建（构）筑物外立面、景观照明、户外设施管理，塑造城乡特色风貌，优化公共空间品质，打造美好人居环境。
-/

/- 城乡容貌管理对象。完善建构筑物外立面、景观照明、户外设施管理。 -/
def appearanceManagementObject (buildingExterior landscapeLighting outdoorFacility : Bool) : Bool :=
  buildingExterior || landscapeLighting || outdoorFacility

theorem appearanceManagementObjectApplies : appearanceManagementObject false true false = true := by decide

example : appearanceManagementObject false true false = true := by decide
example : appearanceManagementObject false false false = false := by decide

/- 原文
第三十五条　本市通过制定环境卫生设施专项规划、建设配套环境卫生设施、优化环卫作业服务规范、完善垃圾综合治理，提升环境卫生品质，营造整洁有序的城乡环境。
-/

/- 环境卫生治理措施。制定专项规划、建设配套设施、优化作业规范及完善垃圾综合治理为规定的提升路径。 -/
def sanitationImprovementMeasure (facilityPlan supportingFacilities serviceStandards wasteGovernance : Bool) : Bool :=
  facilityPlan || supportingFacilities || serviceStandards || wasteGovernance

theorem sanitationImprovementMeasureApplies : sanitationImprovementMeasure false false true false = true := by decide

example : sanitationImprovementMeasure false false true false = true := by decide
example : sanitationImprovementMeasure false false false false = false := by decide

/- 原文
第五十三条　传染病等重大公共卫生事件发生后，公园绿地、公共厕所、垃圾收集设施、垃圾堆放场所的经营、管理单位应当按照有关规定开展消毒等工作。
-/

/- 事件后的场所管理责任。重大公共卫生事件发生后，公园绿地、公共厕所、垃圾收集设施、垃圾堆放场所经营管理单位承担条文规定的处置责任。 -/
def listedSiteResponse (majorEvent hasOccurred operatorOfListedSite : Bool) : Bool :=
  majorEvent && hasOccurred && operatorOfListedSite

theorem listedSiteResponseApplies : listedSiteResponse true true true = true := by decide

example : listedSiteResponse true true true = true := by decide
example : listedSiteResponse true false true = false := by decide

end LocalLaw.«上海市».«本级».«上海市市容环境卫生管理条例»

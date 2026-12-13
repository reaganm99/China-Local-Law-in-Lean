import Std

/- 《益阳市畜禽水产养殖污染防治条例》
益阳市人民代表大会常务委员会 · 索引公布日 2019-12-02，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市畜禽水产养殖污染防治条例»

/- 原文
第四条　市、县（市、区）人民政府组织领导本行政区域内畜禽、水产养殖污染防治工作，采取有效措施，加大畜禽、水产养殖污染防治资金投入和政策引导，扶持畜禽、水产养殖污染防治以及养殖废弃物综合利用。
乡镇人民政府、街道办事处负责组织实施本辖区内畜禽、水产养殖污染防治以及畜禽、水产养殖废弃物综合利用工作，加强畜禽、水产养殖污染防治的日常监督管理，协助有关部门做好其他相关工作。
益阳高新技术产业开发区管理委员会、大通湖区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会在职权范围内履行畜禽、水产养殖污染防治职责。
-/

/- 乡镇人民政府和街道办事处职责。乡镇人民政府、街道办事处组织实施污染防治和废弃物综合利用，加强日常监督管理并协助有关部门。 -/
def localPollutionDuties (organizesPrevention organizesWasteUtilization strengthensDailyOversight assistsDepartments : Bool) : Bool :=
  organizesPrevention && organizesWasteUtilization && strengthensDailyOversight && assistsDepartments

theorem localPollutionDutiesRequiresStrengthensDailyOversight (organizesPrevention organizesWasteUtilization strengthensDailyOversight assistsDepartments : Bool)
    (h : localPollutionDuties organizesPrevention organizesWasteUtilization strengthensDailyOversight assistsDepartments = true) : strengthensDailyOversight = true := by
  cases strengthensDailyOversight <;> simp_all [localPollutionDuties]

example : localPollutionDuties true true true true = true := by decide
example : localPollutionDuties true true false true = false := by decide

/- 原文
第十六条　水产养殖者应当建有与养殖规模相匹配的养殖设施，
配备与养殖生物总量相适应的电力、增氧设施，在集中连片的池塘养殖区还要建设与养殖尾水排放总量相适应的尾水处理设施，并确保设施正常运行。
-/

/- 集中连片池塘养殖区尾水设施。集中连片池塘养殖区须建设与尾水排放总量相适应的处理设施并确保正常运行。 -/
def pondTreatmentRequirement (contiguous suitableTreatment normalOperation : Bool) : Bool :=
  !contiguous || (suitableTreatment && normalOperation)

theorem contiguousPondsRequireOperatingTreatment (suitableTreatment normalOperation : Bool)
    (h : pondTreatmentRequirement true suitableTreatment normalOperation = true) :
    normalOperation = true := by
  cases suitableTreatment <;> cases normalOperation <;> simp_all [pondTreatmentRequirement]

example : pondTreatmentRequirement true true true = true := by decide
example : pondTreatmentRequirement true true false = false := by decide

/- 原文
第十八条　禁止向环境直接排放未经处理的畜禽、水产养殖废弃物。
禁止通过私设暗管、渗井、渗坑、裂隙、溶洞，或者不正常运行污染防治配套设施等方式排放畜禽、水产养殖废弃物。
-/

/- 禁止未经处理直接排放。禁止向环境直接排放未经处理的养殖废弃物。 -/
def untreatedReleaseProhibited (directIntoEnvironment treated : Bool) : Bool :=
  directIntoEnvironment && !treated

theorem treatedReleaseOutsideFirstParagraphBan (directIntoEnvironment : Bool) :
    untreatedReleaseProhibited directIntoEnvironment true = false := by
  cases directIntoEnvironment <;> rfl

example : untreatedReleaseProhibited true false = true := by decide
example : untreatedReleaseProhibited true true = false := by decide

/- 原文
第十九条　经营、使用饲料和饲料添加剂、兽药、渔药应当符合国家、省有关规定。禁止经营、使用假冒伪劣的饲料和饲料添加剂、兽药、渔药以及国家规定禁止的药品、其他化合物和生物制剂。
-/

/- 饲料经营、使用的规范要求。饲料经营、使用应符合国家和省有关规定，禁止经营和使用假冒伪劣饲料。 -/
def feedRequirements (compliesWithNationalRules compliesWithProvincialRules excludesCounterfeitAndSubstandardFeed : Bool) : Bool :=
  compliesWithNationalRules && compliesWithProvincialRules && excludesCounterfeitAndSubstandardFeed

theorem feedRequirementsRequiresExcludesCounterfeitAndSubstandardFeed (compliesWithNationalRules compliesWithProvincialRules excludesCounterfeitAndSubstandardFeed : Bool)
    (h : feedRequirements compliesWithNationalRules compliesWithProvincialRules excludesCounterfeitAndSubstandardFeed = true) : excludesCounterfeitAndSubstandardFeed = true := by
  cases excludesCounterfeitAndSubstandardFeed <;> simp_all [feedRequirements]

example : feedRequirements true true true = true := by decide
example : feedRequirements true true false = false := by decide

/- 原文
第二十三条　水产养殖者应当做好水产养殖生产记录，真实载明养殖种类、密度、苗种来源及生长情况；饲料、鱼药来源及使用情况；水产养殖尾水处理设施运行情况；水质变化；病死的鱼及其他水生生物废弃物无害化处理情况等内容。
-/

/- 水产养殖生产记录的尾水设施运行及水质变化事项。记录应真实载明尾水处理设施运行情况和水质变化。 -/
def aquacultureRecordEntries (accurateTreatmentOperation accurateWaterQualityChanges : Bool) : Bool :=
  accurateTreatmentOperation && accurateWaterQualityChanges

theorem aquacultureRecordEntriesRequiresAccurateWaterQualityChanges (accurateTreatmentOperation accurateWaterQualityChanges : Bool)
    (h : aquacultureRecordEntries accurateTreatmentOperation accurateWaterQualityChanges = true) : accurateWaterQualityChanges = true := by
  cases accurateWaterQualityChanges <;> simp_all [aquacultureRecordEntries]

example : aquacultureRecordEntries true true = true := by decide
example : aquacultureRecordEntries true false = false := by decide

/- 原文
第二十五条　染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体、鱼和其他水生生物等，应当按照有关法律法规和国务院相关主管部门的规定，进行无害化处理，严禁随意处置。
兽药、渔药包装及其他废弃物应当按照法律、法规和城乡环境综合治理的有关要求收集处理，严禁随意丢弃，造成环境污染。
-/

/- 兽药、渔药包装废弃物收集处理。兽药、渔药包装应按法规和城乡环境综合治理要求收集处理。 -/
def packagingWasteHandled (collectedAsRequired processedAsRequired : Bool) : Bool :=
  collectedAsRequired && processedAsRequired

theorem packagingWasteHandledRequiresProcessedAsRequired (collectedAsRequired processedAsRequired : Bool)
    (h : packagingWasteHandled collectedAsRequired processedAsRequired = true) : processedAsRequired = true := by
  cases processedAsRequired <;> simp_all [packagingWasteHandled]

example : packagingWasteHandled true true = true := by decide
example : packagingWasteHandled true false = false := by decide

/- 原文
第二十七条　市、县（市、区）人民政府应当在水产养殖禁养区、限养区水域开展水生生物资源的增殖放流活动，促进水产养殖禁养区、限养区的水环境持续修复和改善。
-/

/- 水环境修复行政职责适用水域。市、县（市、区）人民政府的本条水环境修复职责覆盖水产养殖禁养区和限养区水域。 -/
inductive RestorationWater
  | prohibitedAquaculture
  | restrictedAquaculture
  | other
  deriving DecidableEq

def restorationDutyApplies (water : RestorationWater) : Bool :=
  decide (water = .prohibitedAquaculture ∨ water = .restrictedAquaculture)

theorem restrictedAquacultureWatersCovered :
    restorationDutyApplies .restrictedAquaculture = true := by decide

example : restorationDutyApplies .prohibitedAquaculture = true := by decide
example : restorationDutyApplies .other = false := by decide

/- 原文
第四十二条　畜禽养殖规模年出栏生猪不足十头或者折算为同等养殖量的其他畜禽的养殖户，应当根据污染防治规定，通过自行处理或者委托他人处理等方式，采取有效的污染防治措施，防止造成环境污染。
-/

/- 小规模养殖户污染防治措施。年出栏生猪不足十头或其他畜禽折算为同等养殖量的养殖户，应采取符合法规的有效污染防治措施。计数采用年出栏生猪折算量。 -/
def smallFarmMeasures (annualEquivalentHogs : Nat) (effectiveLawfulMeasures : Bool) : Bool :=
  !decide (annualEquivalentHogs < 10) || effectiveLawfulMeasures

theorem nineEquivalentHogsRequireEffectiveMeasures (effectiveLawfulMeasures : Bool)
    (h : smallFarmMeasures 9 effectiveLawfulMeasures = true) :
    effectiveLawfulMeasures = true := by
  cases effectiveLawfulMeasures <;> simp_all [smallFarmMeasures]

example : smallFarmMeasures 9 true = true := by decide
example : smallFarmMeasures 9 false = false := by decide
example : smallFarmMeasures 10 false = true := by decide

end LocalLaw.«湖南省».«益阳市».«益阳市畜禽水产养殖污染防治条例»

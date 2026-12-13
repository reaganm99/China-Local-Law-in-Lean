import Std

/- 《柳州市柳江流域生态环境保护条例》
柳州市人民代表大会 · 索引公布日 2021-08-11，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市柳江流域生态环境保护条例»

/- 原文
第二条　在柳江流域生态环境保护范围内从事水资源、植被景观、生物多样性保护以及开发建设、旅游观光、科学研究、生产生活等活动，适用本条例。
柳江流域生态环境保护范围是指在本市行政区域内柳江干流以及向柳江干流汇水的支流、湖泊、水库、渠道等的集水区域。具体保护范围见附件。
-/

/- 保护范围与活动适用。抽象保护范围及列举活动的认定。 -/
def basinScope (inCity catchment listedActivity : Bool) : Bool := inCity && catchment && listedActivity
theorem basinScopeRule (inCity catchment listedActivity : Bool) (h₁ : inCity = true) (h₂ : catchment = true) (h₃ : listedActivity = true) :
    basinScope inCity catchment listedActivity = true := by simp [basinScope, *]
example : basinScope true true true = true := by decide
example : basinScope false true true = false := by decide

/- 原文
第二十一条　在柳江干流和主要支流岸线外侧五百米范围内，禁止新建下列设施、项目：
（一）剧毒物质、危险化学品的贮存、输送设施；固体废物转运、集中处置等设施、项目；
（二）造纸、制革、印染、染料、含磷洗涤用品、炼焦、炼硫、炼砷、炼汞、炼铅锌、炼油、电镀、酿造、农药、石棉、水泥、玻璃、钢铁、火电等生产项目；
（三）其他严重污染水环境的设施、项目。
在现有工业园区内新建符合产业规划和环境控制要求的前款规定的生产项目除外。
改建、扩建本条例实施前已合法建成、符合国家产业政策的第一款规定的设施、项目的，不得增加排污量。
-/

/- 岸线新建生产项目限制。刻画严重污染水环境生产项目的岸线限制与现有园区例外。 -/
def otherPollutingProductionBan (within500m seriousPollution existingPark industryPlan environmentalControls : Bool) : Bool := within500m && seriousPollution && !(existingPark && industryPlan && environmentalControls)
theorem otherPollutingProductionBanRule (within500m seriousPollution existingPark industryPlan environmentalControls : Bool) (h₁ : within500m = true) (h₂ : seriousPollution = true) (h₃ : existingPark = false) :
    otherPollutingProductionBan within500m seriousPollution existingPark industryPlan environmentalControls = true := by simp [otherPollutingProductionBan, *]
example : otherPollutingProductionBan true true true true false = true := by decide
example : otherPollutingProductionBan true true true true true = false := by decide

/- 原文
第二十六条　农业农村、林业和园林等主管部门应当在柳江流域生态环境保护范围推广使用高效、低毒、低残留农药和有机肥以及可降解、无污染农用薄膜，指导农业、林业生产经营者科学合理使用农药、肥料等农业投入品，推行废弃农业投入品及其包装回收利用和无害化处理。
县（区）农业农村主管部门应当指导乡镇人民政府建立或者指定农药、肥料等农业投入品的包装废弃物和废弃农用薄膜的回收站点，乡镇人民政府应当配合开展工作。农业投入品生产者、经营者和使用者应当将废弃农业投入品及其包装送回收站点回收、处理，不得随意丢弃。
县（区）人民政府负责对乡镇人民政府收集的废弃农业投入品及其包装进行无害化处理，可以对具体回收者给予适当补助。
-/

/- 农业投入品废弃物回收。刻画流域内生产者、经营者和使用者送回回收站点及不得随意丢弃的要求。 -/
def agriculturalReturnCompliance (returnedToStation discardedAtWill : Bool) : Bool := returnedToStation && !discardedAtWill
theorem agriculturalReturnComplianceRule (returnedToStation discardedAtWill : Bool) (h₁ : returnedToStation = true) (h₂ : discardedAtWill = false) :
    agriculturalReturnCompliance returnedToStation discardedAtWill = true := by simp [agriculturalReturnCompliance, *]
example : agriculturalReturnCompliance true false = true := by decide
example : agriculturalReturnCompliance false false = false := by decide

/- 原文
第三十二条　市、县（区）、乡镇人民政府应当在柳江流域生态环境保护范围内采取天然林和护堤护岸林保护、封山育林、退耕还林、植树种草以及预防火灾、防治病虫害等措施，提高森林覆盖率，优化林种结构，涵养水源，改善柳江流域生态环境。
-/

/- 流域森林保护措施。刻画流域内市、县区、乡镇人民政府的天然林和护堤护岸林保护任务。 -/
def forestProtectionDuty (coveredGovernment inBasin : Bool) : Bool := coveredGovernment && inBasin
theorem forestProtectionDutyRule (coveredGovernment inBasin : Bool) (h₁ : coveredGovernment = true) (h₂ : inBasin = true) :
    forestProtectionDuty coveredGovernment inBasin = true := by simp [forestProtectionDuty, *]
example : forestProtectionDuty true true = true := by decide
example : forestProtectionDuty true false = false := by decide

/- 原文
第三十三条　严格保护柳江干流河道两岸自治区级以上重点公益林，对于符合自治区级以上公益林区划要求的森林资源，可作为公益林后备资源，逐步纳入公益林管理，严格控制使用林
地限额。
-/

/- 公益林后备资源。将达到自治区级以上公益林区划要求的森林资源作为后备资源的资格。 -/
def reservePublicForest (forest meetsDesignation : Bool) : Bool := forest && meetsDesignation
theorem reservePublicForestRule (forest meetsDesignation : Bool) (h₁ : forest = true) (h₂ : meetsDesignation = true) :
    reservePublicForest forest meetsDesignation = true := by simp [reservePublicForest, *]
example : reservePublicForest true true = true := by decide
example : reservePublicForest true false = false := by decide

/- 原文
第五十七条　本条例规定的行政处罚，属于经国务院决定或者自治区人民政府批准的相对集中行政处罚权范围的，由市人民政府确定的行政机关实施。
-/

/- 集中处罚权实施机关。刻画国务院决定或自治区政府批准的集中处罚范围及市政府确定的实施机关。 -/
def concentratedPenaltyAuthority (stateCouncilScope regionalScope selectedByCity : Bool) : Bool := (stateCouncilScope || regionalScope) && selectedByCity
theorem concentratedPenaltyAuthorityRule (stateCouncilScope regionalScope selectedByCity : Bool) (h₁ : regionalScope = true) (h₂ : selectedByCity = true) :
    concentratedPenaltyAuthority stateCouncilScope regionalScope selectedByCity = true := by simp [concentratedPenaltyAuthority, *]
example : concentratedPenaltyAuthority false true true = true := by decide
example : concentratedPenaltyAuthority true false false = false := by decide

/- 原文
第五十八条　本条例所称柳江干流包括经贵州自三江县梅林乡石碑屯入境至老堡乡与浔江汇合的都柳江段、自老堡乡至柳城县凤山镇与龙江汇合的融江段、自凤山镇至鱼峰区白沙乡水山村出境的柳江段。
柳江主要支流包括古宜河、西坡河、泗维河、保江河、浪溪河、贝江、阴江、中回河、沙埔河、东泉河、龙江、凤山河、新圩河、浪江、大桥河、洛清江、石榴河、洛江。
-/

/- 柳江干流与主要支流。使用封闭的干流河段和主要支流枚举保留条文列举。 -/
inductive LiuRiverSegment where
  | duliu | rong | liu
  | guyi | xipo | siwei | bao | langxi | bei | yin | zhonghui | shapu
  | dongquan | long | fengshan | xinxu | lang | daqiao | luoqing | shiliu | luo
  | other
def isMainStem : LiuRiverSegment → Bool
  | .duliu | .rong | .liu => true
  | _ => false
def isMajorTributary : LiuRiverSegment → Bool
  | .guyi | .xipo | .siwei | .bao | .langxi | .bei | .yin | .zhonghui | .shapu
  | .dongquan | .long | .fengshan | .xinxu | .lang | .daqiao | .luoqing | .shiliu | .luo => true
  | _ => false
theorem designatedRiverSegments : isMainStem .duliu = true ∧ isMajorTributary .long = true := by decide
example : isMajorTributary .luoqing = true := by decide
example : isMainStem .long = false := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市柳江流域生态环境保护条例»

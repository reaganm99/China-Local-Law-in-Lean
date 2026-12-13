import Std

/- 《新余市城乡供水一体化管理条例》
新余市人民代表大会常务委员会 · 索引公布日 2023-10-23，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
-/

namespace LocalLaw.«江西省».«新余市».«新余市城乡供水一体化管理条例»

/- 原文
第二条　本市行政区域内的城乡供水、用水及其监督管理活动，适用本条例。
本条例所称城乡供水，是指城市公共供水和农村集中式供水，农业、渔业、畜牧业、林业的生产用水除外。
-/

/- 供水类型与排除项。公共供水或农村集中供水属于规定类型，生产用水排除。 -/
def waterSupplyCovered (urbanPublic ruralCentralized excludedProductionUse : Bool) : Bool :=
  (urbanPublic || ruralCentralized) && !excludedProductionUse
theorem ruralCentralizedIncluded : waterSupplyCovered false true false = true := rfl
example : waterSupplyCovered true false false = true := rfl
example : waterSupplyCovered true false true = false := rfl

/- 原文
第十三条　在城乡供水设施的安全保护范围内禁止从事下列活动：
（一）修建建筑物、构筑物；
（二）开沟挖渠、挖砂、取土；
（三）堆放易燃、易爆、有毒、有害物质；
（四）打桩、顶进或者爆破作业；
（五）其他危害城乡供水设施安全的活动。
-/

/- 第一项建设行为。保护范围内修建建筑物、构筑物属于禁止行为。 -/
def constructionProhibited (withinProtectedArea constructsBuildingOrStructure : Bool) : Bool := withinProtectedArea && constructsBuildingOrStructure
theorem constructionProhibitedBoth : constructionProhibited true true = true := rfl
example : constructionProhibited false true = false := rfl
example : constructionProhibited true false = false := rfl

/- 原文
第二十条　任何单位和个人有权对供水服务或者其他危害城乡供水安全的行为向有关部门投诉、举报，有关部门接到投诉、举报后应当予以登记、及时处理，将处理结果告知投诉、举报人。
-/

/- 投诉举报处理。有关部门收到投诉、举报后须登记、及时处理并告知结果。 -/
def completesComplaintDuties (registered timelyHandled resultNotified : Bool) : Bool :=
  registered && timelyHandled && resultNotified
theorem missingNoticeIncomplete : completesComplaintDuties true true false = false := rfl
example : completesComplaintDuties true true true = true := rfl
example : completesComplaintDuties true false true = false := rfl

/- 原文
第二十二条　盗用城乡供水的，由市、县（区）人民政府水行政主管部门分别依照《城市供水条例》《江西省农村供水条例》的有关规定进行处罚。
-/

/- 处罚依据分流。水行政主管部门依供水类型分别适用城市或农村供水条例。 -/
inductive SupplyKind where
  | urban | rural
  deriving DecidableEq
inductive PenaltyReference where
  | urbanSupplyRegulation | jiangxiRuralSupplyRegulation
  deriving DecidableEq
def penaltyReference : SupplyKind → PenaltyReference
  | .urban => .urbanSupplyRegulation
  | .rural => .jiangxiRuralSupplyRegulation
theorem ruralReference : penaltyReference .rural = .jiangxiRuralSupplyRegulation := rfl
example : penaltyReference .urban = .urbanSupplyRegulation := rfl
example : penaltyReference .urban ≠ .jiangxiRuralSupplyRegulation := by decide

end LocalLaw.«江西省».«新余市».«新余市城乡供水一体化管理条例»

import Std

/- 《凉山彝族自治州安宁河流域保护条例》
凉山彝族自治州人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州安宁河流域保护条例»

/- 原文
第十九条　河道采砂应当依法取得安宁河流域县级以上地方人民政府水行政主管部门的许可。
安宁河流域县级以上地方人民政府依法划定禁止采砂区和禁止采砂期并由同级人民政府水行政主管部门定期公告，禁止在安宁河流域禁止采砂区和禁止采砂期从事采砂活动。
-/

/- 安宁河流域河道采砂。抽象许可、禁采区和禁采期三项限制。 -/
def satisfiesExtractionRestrictions
    (licensed inClosedArea inClosedSeason : Bool) : Bool :=
  licensed && !inClosedArea && !inClosedSeason

theorem closedSeasonBarsLicensedExtraction (inClosedArea : Bool) :
    satisfiesExtractionRestrictions true inClosedArea true = false := by
  cases inClosedArea <;> rfl

example : satisfiesExtractionRestrictions true false false = true := rfl
example : satisfiesExtractionRestrictions true true false = false := rfl
example : satisfiesExtractionRestrictions false false false = false := rfl

/- 原文
第三十七条　安宁河流域县级以上地方人民政府应当将地质灾害防治工作纳入国民经济和社会发展规划，保障地质灾害防治经费。
在安宁河流域地质灾害易发区内进行工程建设，应当在可行性研究阶段进行地质灾害危险性评估，并将评估结果作为可行性研究报告的组成部分；可行性研究报告未包含地质灾害危险性评估结果的，不得批准其可行性研究报告。
-/

/- 安宁河流域地质灾害易发区的工程建设可行性研究报告。报告审批受易发区内工程报告是否包含地质灾害危险性评估结果的限制。 -/
def approvalBarredByMissingAssessment
    (inHazardProneArea includesAssessmentResults : Bool) : Bool :=
  inHazardProneArea && !includesAssessmentResults

theorem missingAssessmentBarsApproval (includesAssessmentResults : Bool) :
    approvalBarredByMissingAssessment true includesAssessmentResults =
      !includesAssessmentResults := by
  cases includesAssessmentResults <;> rfl

example : approvalBarredByMissingAssessment true false = true := rfl
example : approvalBarredByMissingAssessment true true = false := rfl
example : approvalBarredByMissingAssessment false false = false := rfl

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州安宁河流域保护条例»


/- 《凉山彝族自治州安宁河流域保护条例》
凉山彝族自治州人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州安宁河流域保护条例».Extra21

/- 原文
第二十一条　安宁河流域禁止下列行为：
（一）在河道管理范围内修建围堤、阻水渠道、阻水道路；建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；种植高杆农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）；设置拦河渔具；堆放、倾倒、掩埋、弃置、处理固体废物、畜禽污染物或者其他污染物；
（二）在堤防和护堤地，建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（三）向水体排放油类、酸液、碱液、剧毒废液或者排放、倾倒工业废渣、垃圾等废弃物；
（四）向河道内丢弃农药、农药包装物、秸秆、农膜等农业废弃物；
（五）在河道内清洗装贮过油类或者有毒污染物的车辆、容器、包装物；
（六）使用禁用的农药；
（七）在养殖业中使用禁用的药品和其他化合物，或者将人用药品用于动物；
（八）法律、法规禁止的其他行为。
-/

/- 流域内河道及水体的部分禁止行为。安宁河流域内禁止在河道管理范围内倾倒固体废物、在堤防和护堤地建房、向水体排放油类、向河道弃置农业废弃物以及使用禁用农药 -/
inductive RiverActivity where
  | solidWasteDisposal | houseBuilding | oilDischarge | agriculturalWasteDisposal | bannedPesticideUse

inductive RiverLocation where
  | managedChannel | channel | leveeOrProtectedLand | waterBody | otherBasinLand

def bannedRiverActivity (insideBasin : Bool) (location : RiverLocation) (activity : RiverActivity) : Bool :=
  insideBasin && match location, activity with
  | .managedChannel, .solidWasteDisposal | .channel, .solidWasteDisposal => true
  | .leveeOrProtectedLand, .houseBuilding => true
  | .waterBody, .oilDischarge => true
  | .channel, .agriculturalWasteDisposal => true
  | _, .bannedPesticideUse => true
  | _, _ => false

theorem bannedRiverActivityBoundary : bannedRiverActivity true .leveeOrProtectedLand .houseBuilding = true ∧ bannedRiverActivity true .otherBasinLand .houseBuilding = false := by decide

example : bannedRiverActivity true .waterBody .oilDischarge = true := by decide
example : bannedRiverActivity false .managedChannel .solidWasteDisposal = false := by decide

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州安宁河流域保护条例».Extra21

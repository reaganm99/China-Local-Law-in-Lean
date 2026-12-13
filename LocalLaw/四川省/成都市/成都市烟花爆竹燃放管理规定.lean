import Std

/- 《成都市烟花爆竹燃放管理规定》
成都市人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2018-10-11
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
-/

namespace LocalLaw.«四川省».«成都市».«成都市烟花爆竹燃放管理规定»

/- 原文
第一条　为了加强烟花爆竹燃放管理，减少空气污染，改善环境质量，维护公共安全，保障城乡居民的人身财产安全，移风易俗，营造良好的生产生活环境，根据国务院《烟花爆竹安全管理条例》和相关法律、法规，结合成都市实际，制定本规定。
-/

/- 环境目标。空气污染减少和环境质量改善均属条文所列立法目的 -/
def fireworksEnvironmentalPurposes (reduceAirPollution improveEnvironmentalQuality : Bool) : Bool :=
  reduceAirPollution && improveEnvironmentalQuality

theorem fireworksEnvironmentalPurposesOfAllConditions (reduceAirPollution improveEnvironmentalQuality : Bool) :
    fireworksEnvironmentalPurposes reduceAirPollution improveEnvironmentalQuality = true ↔ reduceAirPollution = true ∧ improveEnvironmentalQuality = true := by
  cases reduceAirPollution <;> cases improveEnvironmentalQuality <;> decide

example : fireworksEnvironmentalPurposes true true = true := rfl
example : fireworksEnvironmentalPurposes true false = false := rfl

/- 原文
第二条　本市行政区域内烟花爆竹燃放管理工作适用本规定。
-/

/- 适用范围。规定适用于本市行政区域内的烟花爆竹燃放管理工作 -/
def fireworksRegulationApplies (withinMunicipality regulatesFireworksDischarge : Bool) : Bool :=
  withinMunicipality && regulatesFireworksDischarge

theorem fireworksRegulationAppliesOfAllConditions (withinMunicipality regulatesFireworksDischarge : Bool) :
    fireworksRegulationApplies withinMunicipality regulatesFireworksDischarge = true ↔ withinMunicipality = true ∧ regulatesFireworksDischarge = true := by
  cases withinMunicipality <;> cases regulatesFireworksDischarge <;> decide

example : fireworksRegulationApplies true true = true := rfl
example : fireworksRegulationApplies true false = false := rfl

/- 原文
第三条　本市锦江区、青羊区、金牛区、武侯区、成华区行政区域内，以及其他区伸入G4201绕城高速路段外侧五百米生态保护带以内的地区禁止燃放烟花爆竹。其他区域禁止燃放烟花爆竹的范围，由市或者区（市）县人民政府划定。
重污染天气应急预警期间，全市行政区域内禁止燃放烟花爆竹。
因举行重大庆典，需要在本条第一款规定的禁止燃放区域内举办焰火晚会或者其他大型焰火燃放活动的，应当报经市人民政府批准，由市人民政府决定并予以公告。
-/

/- 重大庆典审批。重大庆典需在首款禁放区域内举行大型燃放活动时，应报市人民政府批准 -/
def municipalApprovalRequired (forMajorCelebration withinFirstParagraphProhibitionArea largeDisplayNeeded : Bool) : Bool :=
  forMajorCelebration && withinFirstParagraphProhibitionArea && largeDisplayNeeded

theorem municipalApprovalRequiredOfAllConditions (forMajorCelebration withinFirstParagraphProhibitionArea largeDisplayNeeded : Bool) :
    municipalApprovalRequired forMajorCelebration withinFirstParagraphProhibitionArea largeDisplayNeeded = true ↔ forMajorCelebration = true ∧ withinFirstParagraphProhibitionArea = true ∧ largeDisplayNeeded = true := by
  cases forMajorCelebration <;> cases withinFirstParagraphProhibitionArea <;> cases largeDisplayNeeded <;> decide

example : municipalApprovalRequired true true true = true := rfl
example : municipalApprovalRequired true true false = false := rfl

/- 原文
第四条　本规定第三条第一款规定以外地区的下列场所，禁止任何单位或者个人燃放烟花爆竹：
（一）国家机关、人民团体和教学科研等单位；
（二）车站、码头、机场、轨道交通、过街天桥、立交桥、隧道、铁路线路安全保护区等场所；
（三）文物保护单位、历史建筑、历史文化街区、饮用水水源一级保护区、山林等重点防火区、军事设施保护区、企业生产经营场所、物资储存仓库、机动车停车场；
（四）加（配）油（气）站等生产、储存易燃易爆物品的场所和输油（气）管线、输变电设施安全保护区以及周边二百米范围内；
（五）医疗机构、养老机构、教育机构、儿童福利院、商场、市场、文化娱乐体育场馆等；
（六）法律、法规规定禁止燃放烟花爆竹的其他场所。
-/

/- 教学科研单位场所。第三条第一款所列地区以外的教学科研单位场所仍禁止燃放 -/
def researchAndTeachingVenueProhibition (outsideArticle3Paragraph1Areas teachingOrResearchVenue : Bool) : Bool :=
  outsideArticle3Paragraph1Areas && teachingOrResearchVenue

theorem researchAndTeachingVenueProhibitionOfAllConditions (outsideArticle3Paragraph1Areas teachingOrResearchVenue : Bool) :
    researchAndTeachingVenueProhibition outsideArticle3Paragraph1Areas teachingOrResearchVenue = true ↔ outsideArticle3Paragraph1Areas = true ∧ teachingOrResearchVenue = true := by
  cases outsideArticle3Paragraph1Areas <;> cases teachingOrResearchVenue <;> decide

example : researchAndTeachingVenueProhibition true true = true := rfl
example : researchAndTeachingVenueProhibition true false = false := rfl

/- 原文
第六条　禁止任何单位或者个人非法生产、销售、储存、运输烟花爆竹。在禁止燃放烟花爆竹的区域内，任何单位或者个人不得生产、销售、储存烟花爆竹。
禁止携带烟花爆竹搭乘公共交通工具。禁止在托运行李、包裹、邮件中夹带烟花爆竹。
允许销售的个人燃放类烟花爆竹的品种和规格应当符合相关国家标准。禁止向个人销售专业燃放类的烟花爆竹产品。
-/

/- 个人燃放类产品标准。允许销售的个人燃放类产品的品种及规格均应符合有关国家标准 -/
def personalProductMeetsStandards (typeMeetsNationalStandards specificationMeetsNationalStandards : Bool) : Bool :=
  typeMeetsNationalStandards && specificationMeetsNationalStandards

theorem personalProductMeetsStandardsOfAllConditions (typeMeetsNationalStandards specificationMeetsNationalStandards : Bool) :
    personalProductMeetsStandards typeMeetsNationalStandards specificationMeetsNationalStandards = true ↔ typeMeetsNationalStandards = true ∧ specificationMeetsNationalStandards = true := by
  cases typeMeetsNationalStandards <;> cases specificationMeetsNationalStandards <;> decide

example : personalProductMeetsStandards true true = true := rfl
example : personalProductMeetsStandards true false = false := rfl

end LocalLaw.«四川省».«成都市».«成都市烟花爆竹燃放管理规定»

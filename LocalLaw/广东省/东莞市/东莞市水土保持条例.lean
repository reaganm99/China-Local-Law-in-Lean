import Std

/- 《东莞市水土保持条例》
东莞市人民代表大会常务委员会 · 索引公布日 2020-05-01，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市水土保持条例»

/- 原文
第十条　城市建设应当遵循对城市生态影响最低的开发建设原则，在建设公园、广场、人行道等公共项目时，除必需的硬化措施外，应当种植林草，使用透水铺装、植被缓冲带、蓄水新技术等形式代替硬覆盖，增加雨水蓄渗和利用，拦截泥沙，减少水土流失，改善生态环境。
-/

/- 公园、广场、人行道等城市公共建设项目。核对适用项目是否落实林草种植，并区分必要硬化与其余面积的透水等替代措施。 -/
def publicProjectGroundTreatment
    (isUrbanPublicProject hasPlanting necessaryHardening usesAlternative : Bool) : Bool :=
  !isUrbanPublicProject || (hasPlanting && (necessaryHardening || usesAlternative))

theorem requiredHardeningStillNeedsPlanting :
    publicProjectGroundTreatment true false true true = false := by decide

example : publicProjectGroundTreatment true true false true = true := by decide
example : publicProjectGroundTreatment true true false false = false := by decide

/- 原文
第三十三条　按照规定设立的松山湖高新技术产业开发区和滨海湾新区管理委员会比照镇人民政府（街道办事处）职责监督和管理辖区范围内水土保持活动。
-/

/- 按规定设立的松山湖高新技术产业开发区和滨海湾新区管理委员会。两类指定管理委员会对本辖区水土保持活动比照镇街职责监管。 -/
def committeeSupervisionRule (songshan binhai inJurisdiction : Bool) : Bool :=
  (songshan || binhai) && inJurisdiction

theorem committeeSupervision : committeeSupervisionRule false true true = true := by decide

example : committeeSupervisionRule true false true = true := by decide
example : committeeSupervisionRule false true false = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市水土保持条例»

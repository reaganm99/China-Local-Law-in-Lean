import Std

/- 《泸州市文化旅游发展促进条例》
泸州市人民代表大会常务委员会 · 索引公布日 2024-10-12，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市文化旅游发展促进条例»

/- 原文
第十八条　鼓励和支持发展旅游新业态、新模式：
（一）依托红军长征四渡赤水博物馆、况场朱德旧居陈列馆、泸顺起义陈列馆等爱国主义教育基地，分水油纸伞、雨坛彩龙等非遗保护传习基地，美术馆、展览馆、科技馆等文化旅游场所开展研学活动；
（二）利用三线建设工业遗产、白酒产业园区等资源，打造集展示、体验、休闲、娱乐等功能于一体的工业旅游消费新场景；
（三）利用城市夜间景观、夜间消费场景等优势要素，合理布局夜间文化和旅游消费集聚区，发展夜间文化旅游经济；
（四）培育体育旅游产业，开展山地运动、森林穿越等项目，打造具有影响力的体旅融合品牌、赛事和基地；
（五）开展自驾游主题展览、比赛、节庆等活动，推广精品自驾车线路；
（六）其他旅游新业态。
-/

/- 依托文化旅游场所开展研学。第一项鼓励支持依托爱国主义教育基地、非遗保护传习基地或美术馆等文化旅游场所开展研学。 -/
def studyTourSupport (studyActivity patrioticBase heritageBase culturalVenue : Bool) : Bool :=
  studyActivity && (patrioticBase || heritageBase || culturalVenue)

theorem heritageBaseSufficesForStudyTourSupport (patrioticBase culturalVenue : Bool) :
    studyTourSupport true patrioticBase true culturalVenue = true := by
  simp [studyTourSupport]

example : studyTourSupport true false true false = true := rfl
example : studyTourSupport false true true true = false := rfl

end LocalLaw.«四川省».«泸州市».«泸州市文化旅游发展促进条例»

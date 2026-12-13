import Std

/- 《青岛市海洋牧场管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市海洋牧场管理条例»

/- 原文
第二十七条　在海洋牧场海域内实施增殖放流活动，应当对放流苗种进行检验检疫，严格执行水生生物增殖放流相关规定，严防外来物种入侵。
-/

/- 行政准入。海洋牧场实施增殖活动须执行检验检疫和相关规定。 -/
def marineRanchReleaseInspection27 (withinMarineRanch enhancementActivity inspectionAndQuarantine legalCompliance : Bool) : Bool := withinMarineRanch && enhancementActivity && inspectionAndQuarantine && legalCompliance
theorem marineRanchReleaseInspection27Positive : marineRanchReleaseInspection27 true true true true = true := rfl
example : marineRanchReleaseInspection27 true true true true = true := rfl
example : marineRanchReleaseInspection27 true true false true = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市海洋牧场管理条例»

import Std

/- 《本溪市生活垃圾分类管理条例》
本溪市人民代表大会常务委员会 · 索引公布日 2022-05-13，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市生活垃圾分类管理条例»

/- 原文
第四条　生活垃圾分类管理遵循政府推动、全民参与、全程分类、属地负责、城乡统筹、因地制宜、简便易行的原则。
-/

/- 分类管理原则。分类管理遵循属地负责、城乡统筹和全程分类等原则，此处合取三项。 -/
def sortingPrinciples (territorial urbanRural fullProcess : Bool) : Bool :=
  territorial && urbanRural && fullProcess
theorem fullProcessSortingRequired (t u : Bool) : sortingPrinciples t u false = false := by
  simp [sortingPrinciples]
example : sortingPrinciples true true true = true := by decide
example : sortingPrinciples true true false = false := by decide

/- 原文
第十一条　生活垃圾分为以下四类:
（一）可回收物，是指未污染的适宜回收和资源利用的生活垃圾，主要包括纸类、塑料、玻璃、木材、金属和布料等;
（二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害的生活垃圾，包括废电池、废灯管、废油漆、废日用化学品和过期药品等；
（三）厨余垃圾，是指易腐烂、含有有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等。主要包括食材废料、剩菜剩饭、骨头、菜根菜叶、果皮、废弃食用油脂等;
（四）其他垃圾，是指除可回收物、有害垃圾和厨余垃圾外的生活垃圾。
-/

/- 其他垃圾认定。其他垃圾排除可回收物、有害垃圾与厨余垃圾三类。 -/
def otherWaste (recyclable hazardous foodWaste : Bool) : Bool :=
  !(recyclable || hazardous || foodWaste)
theorem foodWasteExcludedFromOther (r h : Bool) : otherWaste r h true = false := by
  simp [otherWaste]
example : otherWaste false false false = true := by decide
example : otherWaste false true false = false := by decide

/- 原文
第三十五条　任何单位和个人有权将违反生活垃圾分类管理规定的行为通过市民热线或者直接向相关部门投诉和举报，有关部门应当按照规定处理。
-/

/- 投诉举报渠道及处理。单位或个人可通过市民热线或直接向相关部门投诉举报分类管理违规行为，有关部门应依规处理。 -/
def qualifyingReport (organization individual violation hotline directToDepartment : Bool) : Bool :=
  (organization || individual) && violation && (hotline || directToDepartment)
theorem individualHotlineReportQualifies (o d : Bool) : qualifyingReport o true true true d = true := by
  simp [qualifyingReport]
example : qualifyingReport true false true false true = true := by decide
example : qualifyingReport false true true false false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市生活垃圾分类管理条例»

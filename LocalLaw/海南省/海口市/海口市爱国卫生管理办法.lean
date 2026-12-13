import Std

/- 《海口市爱国卫生管理办法》
海口市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fd35d13e3d
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
-/

namespace LocalLaw.«海南省».«海口市».«海口市爱国卫生管理办法»

/- 原文
第四十条　 报刊、广播、电视、网站等媒体通过设立媒体曝光栏、开展主题宣传报道等形式，对爱国卫生工作进行舆论监督。
-/

/- 媒体舆论监督。媒体通过曝光栏、主题报道等形式监督爱国卫生工作。 -/
def mediaSanitationOversight (coveredMedia exposureColumn thematicCoverage similarOversight : Bool) : Bool :=
  coveredMedia && (exposureColumn || thematicCoverage || similarOversight)
theorem thematicReportingForOversight (coveredMedia exposureColumn similarOversight : Bool) :
    mediaSanitationOversight coveredMedia exposureColumn true similarOversight = true ↔
    coveredMedia = true := by simp [mediaSanitationOversight]
example : mediaSanitationOversight true false true false = true := by decide
example : mediaSanitationOversight true false false false = false := by decide

end LocalLaw.«海南省».«海口市».«海口市爱国卫生管理办法»

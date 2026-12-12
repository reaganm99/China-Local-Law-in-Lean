import Std

/- 《江苏省水污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省水污染防治条例»

/- 原文
第十五条　新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行生态环境影响评价，并符合国家和省有关生态保护红线、生态环境准入清单、生态环境质量和资源利用的要求。
-/

/- 建设项目和其他水上设施生态环境影响评价。新建、改建或扩建，且直接或间接向水体排污的建设项目和其他水上设施须依法进行生态环境影响评价。 -/
def article15AssessmentRequired (newBuild alteration expansion directDischarge indirectDischarge : Bool) : Bool :=
  (newBuild || alteration || expansion) && (directDischarge || indirectDischarge)

theorem indirectDischargeRequiresAssessment (newBuild alteration expansion directDischarge : Bool)
    (h : (newBuild || alteration || expansion) = true) :
    article15AssessmentRequired newBuild alteration expansion directDischarge true = true := by
  simp [article15AssessmentRequired, h]

example : article15AssessmentRequired false true false false true = true := by decide
example : article15AssessmentRequired false true false false false = false := by decide

/- 原文
第六十八条　实行地表水行政区界上下游水体断面水质交接责任制度。设区的市、县（市、区）人民政府应当保证河流交接断面水质达到控制目标要求。水质未达到控制目标要求的，责任方应当采取有效措施，限期达标。
以河流中心线为行政区划界限的共有河段，由相邻设区的市、县（市、区）人民政府共同承担保护责任并采取有效措施，确保水质达到目标要求。
-/

/- 河流交接断面水质责任。河流交接断面水质未达到控制目标的，由责任方采取有效措施并限期达标。 -/
def article68MeasuresRequired (isResponsible isTransferSection meetsTarget : Bool) : Bool :=
  isResponsible && isTransferSection && !meetsTarget

theorem missedSectionTargetRequiresMeasures :
    article68MeasuresRequired true true false = true := by decide

example : article68MeasuresRequired true true false = true := by decide
example : article68MeasuresRequired true true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省水污染防治条例»

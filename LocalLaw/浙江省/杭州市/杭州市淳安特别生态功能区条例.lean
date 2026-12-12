import Std

/- 《杭州市淳安特别生态功能区条例》
杭州市人民代表大会常务委员会 · 索引公布日 2021-08-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市淳安特别生态功能区条例»

/- 原文
第十二条　淳安县人民政府应当会同市生态环境、规划和自然资源、农业农村、林业水利等部门，根据法律、法规的规定，主要按照下列要求编制淳安特别生态功能区的水质、大气、土壤、生物多样性、水资源、水生态、森林资源、碳排放、资源环境承载能力等生态环境指标体系，保持生态系统生产总值持续增长：
（一）生态环境状况指数稳定在优；
（二）保持千岛湖总体水质稳定，并逐步提高；
（三）当年度森林覆盖率稳定在前一年度水平之上。
淳安县人民政府应当会同市有关部门定期对生态环境各项指标的落实情况进行评估；除法律、法规另有规定外，评估结果应当向社会公布。
-/

/- 第二款评估结果公开。原则上应向社会公布生态环境指标落实情况的评估结果，法律或法规另有规定时适用例外 -/
def publishAssessmentRequired (lawProvidesOtherwise regulationProvidesOtherwise : Bool) : Bool :=
  !(lawProvidesOtherwise || regulationProvidesOtherwise)

theorem publish_absent_statutory_exception (lawException regulationException : Bool)
    (lawDefault : lawException = false) (regulationDefault : regulationException = false) :
    publishAssessmentRequired lawException regulationException = true := by
  subst lawException
  subst regulationException
  rfl

example : publishAssessmentRequired false false = true := rfl
example : publishAssessmentRequired false true = false := rfl
example : publishAssessmentRequired true false = false := rfl

/- 原文
第四十一条　行政机关及其工作人员在淳安特别生态功能区保护与发展工作中有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关依法进行调查处理。
-/

/- 行政机关及其工作人员的责任。在功能区保护与发展工作中有玩忽职守、滥用职权或徇私舞弊行为的，由有权机关依法调查处理 -/
def investigationRequired (inRelevantWork neglect abuse favoritism : Bool) : Bool :=
  inRelevantWork && (neglect || abuse || favoritism)

theorem any_listed_misconduct_triggers_investigation (neglect abuse favoritism : Bool)
    (misconduct : neglect = true ∨ abuse = true ∨ favoritism = true) :
    investigationRequired true neglect abuse favoritism = true := by
  rcases misconduct with h | h | h
  · simp [investigationRequired, h]
  · simp [investigationRequired, h]
  · simp [investigationRequired, h]

example : investigationRequired true false true false = true := rfl
example : investigationRequired true false false false = false := rfl
example : investigationRequired false true false false = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市淳安特别生态功能区条例»

import Std

/- 《辽宁省防震减灾条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2011-03-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省防震减灾条例»

/- 原文
第三十条　政府鼓励企业、事业单位、社会团体组建民间地震灾害救援志愿者队伍，参与应急救援。地震工作主管部门应当对志愿者队伍的应急救援培训和演练提供技术指导。
-/

/- 志愿者队伍培训和演练。在民间地震灾害救援志愿者队伍培训和演练两方面检验主管部门是否提供技术指导。 -/
def hasRequiredVolunteerGuidance (trainingGuidance drillGuidance : Bool) : Bool :=
  trainingGuidance && drillGuidance

theorem guidanceRequiresBothActivities (trainingGuidance drillGuidance : Bool) :
    hasRequiredVolunteerGuidance trainingGuidance drillGuidance = true ↔
      trainingGuidance = true ∧ drillGuidance = true := by
  cases trainingGuidance <;> cases drillGuidance <;> decide

example : hasRequiredVolunteerGuidance true true = true := by decide
example : hasRequiredVolunteerGuidance true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省防震减灾条例»

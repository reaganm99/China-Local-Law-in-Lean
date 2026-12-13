import Std

/- 《贵阳市社区戒毒康复条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市社区戒毒康复条例»

/- 原文
第三条　社区戒毒康复工作遵循人文关怀、科学戒管、综合矫治和帮扶救助的原则，实行统一领导、政府负责、部门协同和社会参与的工作机制，构建脱毒治疗、心理矫治、体能康复、教育培训、社会保障、就业支持和创业扶持相衔接的工作模式。
-/

/- 工作机制。工作机制须同时具备统一领导、政府负责、部门协同和社会参与 -/
def mechanismMeetsRequirements (unifiedLeadership governmentResponsibility departmentalCoordination socialParticipation : Bool) : Bool :=
  unifiedLeadership && governmentResponsibility && departmentalCoordination && socialParticipation

theorem mechanism_requires_participation (leadership responsibility coordination : Bool) :
    mechanismMeetsRequirements leadership responsibility coordination false = false := by
  simp [mechanismMeetsRequirements]

example : mechanismMeetsRequirements true true true true = true := rfl
example : mechanismMeetsRequirements true true false true = false := rfl

/- 原文
第十七条　医疗保障主管部门按照规定为社区戒毒康复人员提供基本医疗保险服务，将符合条件的社区戒毒康复人员纳入医疗救助范围。
-/

/- 医疗救助的行政纳入条件。医疗保障主管部门将符合条件的社区戒毒康复人员纳入医疗救助范围 -/
def assistanceInclusionRequired (inCommunityProgram meetsAssistanceConditions : Bool) : Bool :=
  inCommunityProgram && meetsAssistanceConditions

theorem assistance_requires_program_status (eligible : Bool) :
    assistanceInclusionRequired false eligible = false := rfl

example : assistanceInclusionRequired true true = true := rfl
example : assistanceInclusionRequired true false = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市社区戒毒康复条例»

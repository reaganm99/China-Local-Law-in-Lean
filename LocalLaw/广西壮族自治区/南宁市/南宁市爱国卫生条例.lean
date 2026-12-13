import Std

/- 《南宁市爱国卫生条例》
南宁市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市爱国卫生条例»

/- 原文
第三十七条　爱卫会应当根据当地蚊、蝇、蟑螂、鼠等病媒生物的密度水平、危害程度以及活动规律等，采取日常防制和集中防制、专业防制和常规防制相结合的方式，开展以环境治理为主、药物防制为辅的病媒生物预防控制工作。
-/

/- 机关、评估、原则。爱卫会结合当地三项评估，按日常与集中、专业与常规结合及环境治理为主的原则组织防控。 -/
def municipalHygieneGovernance37 (patrioticHealthCommittee assessedDensity assessedImpact assessedActivity routineAndFocused professionalAndOrdinary environmentalFirst : Bool) : Bool := patrioticHealthCommittee && assessedDensity && assessedImpact && assessedActivity && routineAndFocused && professionalAndOrdinary && environmentalFirst
theorem municipalHygieneGovernance37Positive : municipalHygieneGovernance37 true true true true true true true = true := rfl
example : municipalHygieneGovernance37 true true true true true true true = true := rfl
example : municipalHygieneGovernance37 true true false true true true true = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市爱国卫生条例»

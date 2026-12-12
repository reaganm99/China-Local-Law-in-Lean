import Std

/- 《江苏省生物多样性保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
-/

namespace LocalLaw.«江苏省».«本级».«江苏省生物多样性保护条例»

/- 原文
第十条　县级以上地方人民政府应当优先保护本行政区域内具有高自然价值、功能价值、经济价值、文化价值的典型生态系统，包括长江、太湖、淮河、京杭大运河、里下河湖荡、沿海滩涂等流域区域典型湿地生态系统，老山山脉、宁镇山脉、茅山山脉、宜溧山脉、云台山脉等低山丘陵区域典型森林生态系统，入海河口、海湾、海岛、牡蛎礁等典型海洋生态系统。
-/

/- 典型生态系统优先保护的行政责任。按行政层级、本行政区域和具备条文所指价值的典型生态系统判定本条行政责任。 -/
def owesPriorityProtection
    (countyOrAbove withinJurisdiction qualifiesAsTypicalEcosystem : Bool) : Bool :=
  countyOrAbove && withinJurisdiction && qualifiesAsTypicalEcosystem

theorem priorityProtectionRequiresLocalJurisdiction (level ecosystem : Bool) :
    owesPriorityProtection level false ecosystem = false := by
  simp [owesPriorityProtection]

example : owesPriorityProtection true true true = true := by decide
example : owesPriorityProtection false true true = false := by decide

/- 原文
第四十二条　县级以上地方人民政府每五年开展一次生物多样性本底调查，掌握本行政区域生物多样性现状，完善更新生物多样性本底数据。
省人民政府应当组织生态环境、农业农村、林业、自然资源、住房城乡建设（园林）等部门对生物多样性保护重点区域和重点保护野生动植物、外来入侵物种、生态环境质量指示物种等持续开展专项调查，定期发布调查报告。
-/

/- 第一款本底调查职责与周期。以距上次调查经过的整年数表示五年周期，县级以上地方人民政府达到该周期时应当开展本底调查。 -/
def baselineSurveyDue (countyOrAbove : Bool) (wholeYearsSinceSurvey : Nat) : Bool :=
  countyOrAbove && decide (5 ≤ wholeYearsSinceSurvey)

theorem baselineSurveyDueAtFiveYears :
    baselineSurveyDue true 5 = true := by decide

example : baselineSurveyDue true 4 = false := by decide
example : baselineSurveyDue false 7 = false := by decide
example : baselineSurveyDue true 7 = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省生物多样性保护条例»

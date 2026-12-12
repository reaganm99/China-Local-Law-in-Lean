import Std

/- 《常州市优化营商环境条例》
常州市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
-/

namespace LocalLaw.«江苏省».«常州市».«常州市优化营商环境条例»

/- 原文
第二十一条　市、县级市（区）人民政府应当建立健全经营主体纾困救助机制，对因自然灾害、事故灾难、公共卫生事件等突发事件或者国际经贸环境重大变化造成经营主体普遍性经营困难的，应当及时制定推动经济循环畅通和稳定持续发展的扶持政策，依法采取救助、补偿、减免等帮扶措施。
-/

/- 经营主体普遍性经营困难的扶持政策和帮扶措施。突发事件或国际经贸环境重大变化造成经营主体普遍性经营困难时，市、县级市（区）人民政府应及时制定扶持政策并依法采取帮扶措施 -/
def supportDutyTriggered
    (causesWidespreadDifficulty emergency majorTradeEnvironmentChange : Bool) : Bool :=
  causesWidespreadDifficulty && (emergency || majorTradeEnvironmentChange)

theorem supportDutyRequiresQualifyingCause
    (causesWidespreadDifficulty emergency majorTradeEnvironmentChange : Bool) :
    supportDutyTriggered causesWidespreadDifficulty emergency majorTradeEnvironmentChange = true ↔
      causesWidespreadDifficulty = true ∧
        (emergency = true ∨ majorTradeEnvironmentChange = true) := by
  simp [supportDutyTriggered]

example : supportDutyTriggered true false true = true := by decide
example : supportDutyTriggered true true false = true := by decide
example : supportDutyTriggered false true false = false := by decide

/- 原文
第六十条　本市建立营商环境监测评估制度。市发展改革部门应当会同有关部门，以经营主体和社会公众满意度为导向，对营商环境开展监测评估。探索以数字化手段进行无感监测。
市发展改革部门应当至少每三年向社会发布一次营商环境发展报告。
-/

/- 营商环境发展报告公开发布频率。市发展改革部门至少每三年向社会发布一次营商环境发展报告 -/
def minimumReportFrequencyMet (publicReportsInThreeYearPeriod : Nat) : Bool :=
  decide (1 ≤ publicReportsInThreeYearPeriod)

theorem noPublicReportsFailsMinimumFrequency (publicReportsInThreeYearPeriod : Nat) :
    minimumReportFrequencyMet publicReportsInThreeYearPeriod = false ↔
      publicReportsInThreeYearPeriod = 0 := by
  cases publicReportsInThreeYearPeriod <;> simp [minimumReportFrequencyMet]

example : minimumReportFrequencyMet 1 = true := by decide
example : minimumReportFrequencyMet 2 = true := by decide
example : minimumReportFrequencyMet 0 = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市优化营商环境条例»

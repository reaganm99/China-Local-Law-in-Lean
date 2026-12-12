import Std

/- 《宁夏回族自治区生态环境保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区生态环境保护条例»

/- 原文
第十五条　建设项目的生态环境影响报告书、生态环境影响报告表未依法经审批部门审查或者审查后未予批准的，或者未经原审批部门重新审核同意的，建设单位不得开工建设。
-/

/- 建设项目环境影响文件与开工。依法审查、批准以及需要时取得原审批部门重新审核同意，均是该条涉及的开工条件。 -/
def startBarred (reviewed approved needsRecheck recheckAgreed : Bool) : Prop :=
  reviewed = false ∨ approved = false ∨
    (needsRecheck = true ∧ recheckAgreed = false)

theorem startBarred_iff (reviewed approved needsRecheck recheckAgreed : Bool) :
    startBarred reviewed approved needsRecheck recheckAgreed ↔
      ¬ (reviewed = true ∧ approved = true ∧
        (needsRecheck = false ∨ recheckAgreed = true)) := by
  cases reviewed <;> cases approved <;> cases needsRecheck <;>
    cases recheckAgreed <;> simp [startBarred]

example : startBarred true true true false := by unfold startBarred; decide
example : ¬ startBarred true true false false := by unfold startBarred; decide

/- 原文
第十六条　对超过重点污染物排放总量控制指标或者未完成生态环境质量目标的地区，自治区人民政府生态环境主管部门应当暂停审批该地区新增重点污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。
-/

/- 新增重点污染物排放总量建设项目的环评审批。地区超过排放总量控制指标或者未完成环境质量目标时，自治区生态环境主管部门应暂停审批该地区新增重点污染物排放总量项目的相应环评文件。 -/
def pauseApproval (addsKeyEmissions exceedsCap missesQualityTarget : Bool) : Prop :=
  addsKeyEmissions = true ∧ (exceedsCap = true ∨ missesQualityTarget = true)

theorem pauseApproval_iff (addsKeyEmissions exceedsCap missesQualityTarget : Bool) :
    pauseApproval addsKeyEmissions exceedsCap missesQualityTarget ↔
      (addsKeyEmissions = true ∧ exceedsCap = true) ∨
        (addsKeyEmissions = true ∧ missesQualityTarget = true) := by
  unfold pauseApproval
  exact and_or_left

example : pauseApproval true false true := by unfold pauseApproval; decide
example : ¬ pauseApproval false true true := by unfold pauseApproval; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区生态环境保护条例»

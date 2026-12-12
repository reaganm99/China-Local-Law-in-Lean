import Std

/- 《衢州市碳账户建设和应用条例》
衢州市人民代表大会常务委员会 · 索引公布日 2025-12-31，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市碳账户建设和应用条例»

/- 原文
第十四条　下列数据应当依法向工业企业碳账户归集：
（一）年综合能源消费总量一千吨标准煤以上的工业企业依法按月提供的能源利用状况；
（二）供电、供气、供热等供能单位依法按月提供的通过隐私保护计算的前项规定企业的能源消费数据。
工业企业碳账户建设部门应当对前款用能单位和供能单位提供的数据，运用数据质量校核算法模型进行比对校验。
-/

/- 第一款第一项。按工业企业年综合能源消费总量一千吨标准煤的边界判断按月提供能源利用状况的情形 -/
def monthlyEnergyReporting (industrialEnterprise : Bool) (annualStandardCoalTonnes : Nat) : Prop :=
  industrialEnterprise = true ∧ 1000 ≤ annualStandardCoalTonnes

theorem monthlyEnergyReportingMonotone {industrialEnterprise : Bool} {a b : Nat}
    (h : monthlyEnergyReporting industrialEnterprise a) (growth : a ≤ b) :
    monthlyEnergyReporting industrialEnterprise b :=
  ⟨h.1, Nat.le_trans h.2 growth⟩

example : monthlyEnergyReporting true 1000 := ⟨rfl, by decide⟩
example : ¬ monthlyEnergyReporting true 999 := fun h => (by decide : ¬ 1000 ≤ 999) h.2

/- 原文
第二十二条　市发展改革部门会同生态环境部门为年设计综合能源消费总量一千吨标准煤以上或者年设计煤炭消费量一千吨以上的新增固定资产投资项目设立项目碳账户，监测和核算项目试生产、生产、运行的碳排放总量和强度。
项目碳账户在项目建成投用并实施碳排放监测满一年，经发展改革部门认定符合节能审查和碳排放评价意见后，予以销户，该项目碳排放纳入单位碳账户管理。
-/

/- 项目碳账户设立与销户条件。新增固定资产投资项目达到任一能源设计门槛应设立账户，已有账户在满足投用、监测时长和发展改革部门认定条件后予以销户 -/
def projectAccountRequired (newFixedAssetProject : Bool) (standardCoalTonnes coalTonnes : Nat) : Prop :=
  newFixedAssetProject = true ∧ (1000 ≤ standardCoalTonnes ∨ 1000 ≤ coalTonnes)

def projectAccountClosureDue (inUseAfterCompletion : Bool) (fullMonitoringMonths : Nat)
    (complianceRecognizedByDevelopmentReformOffice : Bool) : Prop :=
  inUseAfterCompletion = true ∧ 12 ≤ fullMonitoringMonths ∧
    complianceRecognizedByDevelopmentReformOffice = true

theorem coalThresholdSuffices (standardCoalTonnes coalTonnes : Nat)
    (coalThreshold : 1000 ≤ coalTonnes) :
    projectAccountRequired true standardCoalTonnes coalTonnes :=
  ⟨rfl, Or.inr coalThreshold⟩

example : projectAccountRequired true 999 1000 := coalThresholdSuffices 999 1000 (by decide)
example : ¬ projectAccountRequired true 999 999 := by unfold projectAccountRequired; decide
example : projectAccountClosureDue true 12 true := by unfold projectAccountClosureDue; decide
example : ¬ projectAccountClosureDue true 12 false := by unfold projectAccountClosureDue; decide

end LocalLaw.«浙江省».«衢州市».«衢州市碳账户建设和应用条例»

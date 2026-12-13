import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第四十六条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定由其他执法主体实施的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_16c8fa65eeb1_46 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_16c8fa65eeb1_46 (e : Evidence) :
    applyRule check_16c8fa65eeb1_46 e = result check_16c8fa65eeb1_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16c8fa65eeb1_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16c8fa65eeb1_46.response = .yes :=
  triggered_iff check_16c8fa65eeb1_46 e
example : tests check_16c8fa65eeb1_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第三十五条（节选）　使用虚假证明文件骗取无偿献血奖励和优待的，由原批准机关撤销相关荣誉、收回证书，追回其所获奖励以及相关经济利益，并依法依规处理。
分句明示条件·完整前件与指定办理分支
-/
def check_2a7c3c549887_35 : Rule :=
  ⟨"使用虚假证明文件骗取无偿献血奖励和优待的", "由原批准机关撤销相关荣誉、收回证书，追回其所获奖励以及相关经济利益，并依法依规处理", .assignment⟩
theorem rule_2a7c3c549887_35 (e : Evidence) :
    applyRule check_2a7c3c549887_35 e = result check_2a7c3c549887_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a7c3c549887_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a7c3c549887_35.response = .yes :=
  triggered_iff check_2a7c3c549887_35 e
example : tests check_2a7c3c549887_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第二十六条（节选）　生活垃圾收集容器集置场所、接驳转运场所位于城市道路两侧的，公安机关应当根据收集、运输的需要，划定禁止其他车辆停放的区域；
分句明示条件·完整前件与应办分支
-/
def check_27144837d422_26 : Rule :=
  ⟨"生活垃圾收集容器集置场所、接驳转运场所位于城市道路两侧的", "公安机关应当根据收集、运输的需要，划定禁止其他车辆停放的区域", .duty⟩
theorem rule_27144837d422_26 (e : Evidence) :
    applyRule check_27144837d422_26 e = result check_27144837d422_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27144837d422_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27144837d422_26.response = .yes :=
  triggered_iff check_27144837d422_26 e
example : tests check_27144837d422_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

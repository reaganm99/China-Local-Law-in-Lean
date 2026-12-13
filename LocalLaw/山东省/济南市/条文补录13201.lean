import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第五十二条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_bf198918c95b_52 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_bf198918c95b_52 (e : Evidence) :
    applyRule check_bf198918c95b_52 e = result check_bf198918c95b_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf198918c95b_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf198918c95b_52.response = .yes :=
  triggered_iff check_bf198918c95b_52 e
example : tests check_bf198918c95b_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第九十五条（节选）　违反本条例规定的行为，本条例未规定法律责任的，按照有关法律、法规规定执行。
完整前件与适用依据分支
-/
def check_e171b07aa5df_95 : Rule :=
  ⟨"违反本条例规定的行为，本条例未规定法律责任的", "按照有关法律、法规规定执行", .referral⟩
theorem rule_e171b07aa5df_95 (e : Evidence) :
    applyRule check_e171b07aa5df_95 e = result check_e171b07aa5df_95.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e171b07aa5df_95.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e171b07aa5df_95.response = .yes :=
  triggered_iff check_e171b07aa5df_95 e
example : tests check_e171b07aa5df_95 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已明确规定法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_43b306a64e48_57 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已明确规定法律责任的", "从其规定", .referral⟩
theorem rule_43b306a64e48_57 (e : Evidence) :
    applyRule check_43b306a64e48_57 e = result check_43b306a64e48_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43b306a64e48_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43b306a64e48_57.response = .yes :=
  triggered_iff check_43b306a64e48_57 e
example : tests check_43b306a64e48_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第十七条（节选）　在重点保护名录的山体范围内，属于自然保护区、风景名胜区等有相关法律法规作出更为严格的保护规定的，从其规定。
完整前件与适用依据分支
-/
def check_f1add642c296_17 : Rule :=
  ⟨"在重点保护名录的山体范围内，属于自然保护区、风景名胜区等有相关法律法规作出更为严格的保护规定的", "从其规定", .referral⟩
theorem rule_f1add642c296_17 (e : Evidence) :
    applyRule check_f1add642c296_17 e = result check_f1add642c296_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1add642c296_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1add642c296_17.response = .yes :=
  triggered_iff check_f1add642c296_17 e
example : tests check_f1add642c296_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第二十二条（节选）　无法确定的，由所在地县、区人民政府负责组织修复治理。
完整前件与指定办理分支
-/
def check_f1add642c296_22 : Rule :=
  ⟨"无法确定的", "由所在地县、区人民政府负责组织修复治理", .assignment⟩
theorem rule_f1add642c296_22 (e : Evidence) :
    applyRule check_f1add642c296_22 e = result check_f1add642c296_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1add642c296_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1add642c296_22.response = .yes :=
  triggered_iff check_f1add642c296_22 e
example : tests check_f1add642c296_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第七十三条（节选）　未经预告登记权利人书面同意，对预告登记的房屋进行处分申请房屋登记的，房屋登记机构不予办理。
完整前件与排除分支
-/
def check_94a182d77e32_73 : Rule :=
  ⟨"未经预告登记权利人书面同意，对预告登记的房屋进行处分申请房屋登记的", "房屋登记机构不予办理", .exclusion⟩
theorem rule_94a182d77e32_73 (e : Evidence) :
    applyRule check_94a182d77e32_73 e = result check_94a182d77e32_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94a182d77e32_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94a182d77e32_73.response = .yes :=
  triggered_iff check_94a182d77e32_73 e
example : tests check_94a182d77e32_73 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第八十二条（节选）　异议登记失效后，原申请人以同一理由就同一事项再次提出异议登记的，房屋登记机构不予受理。
完整前件与排除分支
-/
def check_94a182d77e32_82 : Rule :=
  ⟨"异议登记失效后，原申请人以同一理由就同一事项再次提出异议登记的", "房屋登记机构不予受理", .exclusion⟩
theorem rule_94a182d77e32_82 (e : Evidence) :
    applyRule check_94a182d77e32_82 e = result check_94a182d77e32_82.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94a182d77e32_82.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94a182d77e32_82.response = .yes :=
  triggered_iff check_94a182d77e32_82 e
example : tests check_94a182d77e32_82 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第十二条（节选）　市规划行政主管部门根据城乡规划要求审查增设电梯初步方案，经审查符合条件的，按照法定程序出具规划审查意见。
完整前件与适用依据分支
-/
def check_42993a6cb260_12 : Rule :=
  ⟨"市规划行政主管部门根据城乡规划要求审查增设电梯初步方案，经审查符合条件的", "按照法定程序出具规划审查意见", .referral⟩
theorem rule_42993a6cb260_12 (e : Evidence) :
    applyRule check_42993a6cb260_12 e = result check_42993a6cb260_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42993a6cb260_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42993a6cb260_12.response = .yes :=
  triggered_iff check_42993a6cb260_12 e
example : tests check_42993a6cb260_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

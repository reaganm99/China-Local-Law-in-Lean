import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第二十八条（节选）　市人民代表大会及其常务委员会制定的法规，需要修改或者废止的，由市人民代表大会及其常务委员会决定，其程序与制定法规的程序相同。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_008ac7551bd8_28 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，需要修改或者废止的", "由市人民代表大会及其常务委员会决定，其程序与制定法规的程序相同", .assignment⟩
theorem rule_008ac7551bd8_28 (e : Evidence) :
    applyRule check_008ac7551bd8_28 e = result check_008ac7551bd8_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_008ac7551bd8_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_008ac7551bd8_28.response = .yes :=
  triggered_iff check_008ac7551bd8_28 e
example : tests check_008ac7551bd8_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第十三条（节选）　尚未确认土地使用权的，由所在县（市）区人民政府依法确定；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_dee6175aa738_13 : Rule :=
  ⟨"尚未确认土地使用权的", "由所在县（市）区人民政府依法确定", .assignment⟩
theorem rule_dee6175aa738_13 (e : Evidence) :
    applyRule check_dee6175aa738_13 e = result check_dee6175aa738_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dee6175aa738_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dee6175aa738_13.response = .yes :=
  triggered_iff check_dee6175aa738_13 e
example : tests check_dee6175aa738_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第十七条（节选）　逾期仍不完成的，自然资源主管部门可以处未完成植树任务所需费用二倍以下的罚款；
条件或办理时点对应的完整前件与可选分支
-/
def check_dee6175aa738_17 : Rule :=
  ⟨"逾期仍不完成的", "自然资源主管部门可以处未完成植树任务所需费用二倍以下的罚款", .option⟩
theorem rule_dee6175aa738_17 (e : Evidence) :
    applyRule check_dee6175aa738_17 e = result check_dee6175aa738_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dee6175aa738_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dee6175aa738_17.response = .yes :=
  triggered_iff check_dee6175aa738_17 e
example : tests check_dee6175aa738_17 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第三十三条（节选）　市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门发现户外广告设施存在安全隐患时，有权责令户外广告设置者限期采取有效措施排除安全隐患。
条件或办理时点对应的完整前件与行权分支
-/
def check_eb1a1ed4a351_33 : Rule :=
  ⟨"市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门发现户外广告设施存在安全隐患时", "有权责令户外广告设置者限期采取有效措施排除安全隐患", .right⟩
theorem rule_eb1a1ed4a351_33 (e : Evidence) :
    applyRule check_eb1a1ed4a351_33 e = result check_eb1a1ed4a351_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb1a1ed4a351_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb1a1ed4a351_33.response = .yes :=
  triggered_iff check_eb1a1ed4a351_33 e
example : tests check_eb1a1ed4a351_33 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第三十五条（节选）　违法行为人参加并完成相应的社会服务，经相关行政主管部门认定的，可以依法从轻、减轻处罚。
条件或办理时点对应的完整前件与可选分支
-/
def check_c8cd96b0ebe2_35 : Rule :=
  ⟨"违法行为人参加并完成相应的社会服务，经相关行政主管部门认定的", "可以依法从轻、减轻处罚", .option⟩
theorem rule_c8cd96b0ebe2_35 (e : Evidence) :
    applyRule check_c8cd96b0ebe2_35 e = result check_c8cd96b0ebe2_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8cd96b0ebe2_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8cd96b0ebe2_35.response = .yes :=
  triggered_iff check_c8cd96b0ebe2_35 e
example : tests check_c8cd96b0ebe2_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第二十八条（节选）　管道燃气经营企业与单位燃气用户对燃气设施、燃气燃烧器具的维护、更新、管理另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_874ad26f884a_28 : Rule :=
  ⟨"管道燃气经营企业与单位燃气用户对燃气设施、燃气燃烧器具的维护、更新、管理另有约定的", "从其约定", .referral⟩
theorem rule_874ad26f884a_28 (e : Evidence) :
    applyRule check_874ad26f884a_28 e = result check_874ad26f884a_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_874ad26f884a_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_874ad26f884a_28.response = .yes :=
  triggered_iff check_874ad26f884a_28 e
example : tests check_874ad26f884a_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

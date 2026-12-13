import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四十九条（节选）　全市国民经济和社会发展计划、市级财政预算经市人民代表大会批准后，在年度执行过程中必须作部分调整的，市人民政府应当按规定将调整方案提请市人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_2a43a59234a9_49 : Rule :=
  ⟨"全市国民经济和社会发展计划、市级财政预算经市人民代表大会批准后，在年度执行过程中必须作部分调整的", "市人民政府应当按规定将调整方案提请市人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_2a43a59234a9_49 (e : Evidence) :
    applyRule check_2a43a59234a9_49 e = result check_2a43a59234a9_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a43a59234a9_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a43a59234a9_49.response = .yes :=
  triggered_iff check_2a43a59234a9_49 e
example : tests check_2a43a59234a9_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第二十六条（节选）　再生资源回收经营者发现前款规定的禁止回收的物品时，应当立即向公安机关报告。
按条内指引核对完整前件与应办分支
-/
def check_95439ec4bd5f_26 : Rule :=
  ⟨"再生资源回收经营者发现前款规定的禁止回收的物品时", "应当立即向公安机关报告", .duty⟩
theorem rule_95439ec4bd5f_26 (e : Evidence) :
    applyRule check_95439ec4bd5f_26 e = result check_95439ec4bd5f_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95439ec4bd5f_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95439ec4bd5f_26.response = .yes :=
  triggered_iff check_95439ec4bd5f_26 e
example : tests check_95439ec4bd5f_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第十二条（节选）　国家机关、企事业单位、社会团体、民办非企业等用人单位，应当按照不低于本单位在职职工总数的1.5%比例安置残疾人就业，达不到规定比例的，应当缴纳残疾人就业保障金。
按条内指引核对完整前件与应办分支
-/
def check_dce70bc5af7f_12 : Rule :=
  ⟨"国家机关、企事业单位、社会团体、民办非企业等用人单位，应当按照不低于本单位在职职工总数的1.5%比例安置残疾人就业，达不到规定比例的", "应当缴纳残疾人就业保障金", .duty⟩
theorem rule_dce70bc5af7f_12 (e : Evidence) :
    applyRule check_dce70bc5af7f_12 e = result check_dce70bc5af7f_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dce70bc5af7f_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dce70bc5af7f_12.response = .yes :=
  triggered_iff check_dce70bc5af7f_12 e
example : tests check_dce70bc5af7f_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第五十七条（节选）　违反本条例规定，有下列情形之一的，由其主管部门责令改正。
按条内指引核对完整前件与指定办理分支
-/
def check_5e3c948f57b0_57 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的", "由其主管部门责令改正", .assignment⟩
theorem rule_5e3c948f57b0_57 (e : Evidence) :
    applyRule check_5e3c948f57b0_57 e = result check_5e3c948f57b0_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5e3c948f57b0_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5e3c948f57b0_57.response = .yes :=
  triggered_iff check_5e3c948f57b0_57 e
example : tests check_5e3c948f57b0_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

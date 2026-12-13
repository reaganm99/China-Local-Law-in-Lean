import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第六十一条（节选）　企业违反本条例第三十九条第三款规定与职工解除劳动合同，职工要求继续履行劳动合同的，企业应当继续履行；
分句明示条件·完整前件与应办分支
-/
def check_450c1c9ee4cc_61 : Rule :=
  ⟨"企业违反本条例第三十九条第三款规定与职工解除劳动合同，职工要求继续履行劳动合同的", "企业应当继续履行", .duty⟩
theorem rule_450c1c9ee4cc_61 (e : Evidence) :
    applyRule check_450c1c9ee4cc_61 e = result check_450c1c9ee4cc_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_450c1c9ee4cc_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_450c1c9ee4cc_61.response = .yes :=
  triggered_iff check_450c1c9ee4cc_61 e
example : tests check_450c1c9ee4cc_61 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文节选
第十一条（节选）　当事人对行政处罚不服的，可以根据《行政复议条例》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_42b3b55a88c7_11 : Rule :=
  ⟨"当事人对行政处罚不服的", "可以根据《行政复议条例》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼", .option⟩
theorem rule_42b3b55a88c7_11 (e : Evidence) :
    applyRule check_42b3b55a88c7_11 e = result check_42b3b55a88c7_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42b3b55a88c7_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42b3b55a88c7_11.response = .yes :=
  triggered_iff check_42b3b55a88c7_11 e
example : tests check_42b3b55a88c7_11 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第五十二条（节选）　养犬人在一年内违反本条例规定受到第三次行政处罚的，同时由公安机关吊销养犬登记证，五年内不予办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_6b7c0005acd7_52 : Rule :=
  ⟨"养犬人在一年内违反本条例规定受到第三次行政处罚的", "同时由公安机关吊销养犬登记证，五年内不予办理养犬登记", .exclusion⟩
theorem rule_6b7c0005acd7_52 (e : Evidence) :
    applyRule check_6b7c0005acd7_52 e = result check_6b7c0005acd7_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b7c0005acd7_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b7c0005acd7_52.response = .yes :=
  triggered_iff check_6b7c0005acd7_52 e
example : tests check_6b7c0005acd7_52 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第十八条（节选）　本条例第十五条第一项、第十六条第一项规定禁止的建设项目，已经建成的，由市、区人民政府依法责令拆除或者关闭。
分句明示条件·完整前件与指定办理分支
-/
def check_9e3a5f471a41_18 : Rule :=
  ⟨"本条例第十五条第一项、第十六条第一项规定禁止的建设项目，已经建成的", "由市、区人民政府依法责令拆除或者关闭", .assignment⟩
theorem rule_9e3a5f471a41_18 (e : Evidence) :
    applyRule check_9e3a5f471a41_18 e = result check_9e3a5f471a41_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e3a5f471a41_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e3a5f471a41_18.response = .yes :=
  triggered_iff check_9e3a5f471a41_18 e
example : tests check_9e3a5f471a41_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第三十条（节选）　违反本条例规定，利用或者变相利用志愿服务组织、志愿者或者以志愿服务组织、志愿者、志愿服务活动的名义进行非法活动或者营利性活动的，由民政、工商行政管理、劳动和社会保障、公安等部门按照各自职责依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_f9c9473f78d8_30 : Rule :=
  ⟨"违反本条例规定，利用或者变相利用志愿服务组织、志愿者或者以志愿服务组织、志愿者、志愿服务活动的名义进行非法活动或者营利性活动的", "由民政、工商行政管理、劳动和社会保障、公安等部门按照各自职责依法处理", .assignment⟩
theorem rule_f9c9473f78d8_30 (e : Evidence) :
    applyRule check_f9c9473f78d8_30 e = result check_f9c9473f78d8_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9c9473f78d8_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9c9473f78d8_30.response = .yes :=
  triggered_iff check_f9c9473f78d8_30 e
example : tests check_f9c9473f78d8_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第六十三条（节选）　公安机关消防机构依照《中华人民共和国消防法》的规定作出强制执行决定，需要其他行政部门配合的，公安机关消防机构应当提出意见，并由所在公安机关报请本级人民政府组织有关部门协助执行。
分句明示条件·完整前件与应办分支
-/
def check_7e20130375a1_63 : Rule :=
  ⟨"公安机关消防机构依照《中华人民共和国消防法》的规定作出强制执行决定，需要其他行政部门配合的", "公安机关消防机构应当提出意见，并由所在公安机关报请本级人民政府组织有关部门协助执行", .duty⟩
theorem rule_7e20130375a1_63 (e : Evidence) :
    applyRule check_7e20130375a1_63 e = result check_7e20130375a1_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7e20130375a1_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7e20130375a1_63.response = .yes :=
  triggered_iff check_7e20130375a1_63 e
example : tests check_7e20130375a1_63 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

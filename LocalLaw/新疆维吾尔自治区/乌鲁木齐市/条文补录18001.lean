import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文节选
第十二条（节选）　当事人对行政处罚不服的，可依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_217877640919_12 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》申请行政复议或提起行政诉讼", .option⟩
theorem rule_217877640919_12 (e : Evidence) :
    applyRule check_217877640919_12 e = result check_217877640919_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_217877640919_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_217877640919_12.response = .yes :=
  triggered_iff check_217877640919_12 e
example : tests check_217877640919_12 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第十条（节选）　市节水办根据年度用水计划会同行业主管部门核定行业综合用水定额和单项用水定额，并向用水单位下达用水计划指标，单位自建供水设施用水的，由市节水办核定年度用水计划指标。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e2be91c522d3_10 : Rule :=
  ⟨"市节水办根据年度用水计划会同行业主管部门核定行业综合用水定额和单项用水定额，并向用水单位下达用水计划指标，单位自建供水设施用水的", "由市节水办核定年度用水计划指标", .assignment⟩
theorem rule_e2be91c522d3_10 (e : Evidence) :
    applyRule check_e2be91c522d3_10 e = result check_e2be91c522d3_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2be91c522d3_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2be91c522d3_10.response = .yes :=
  triggered_iff check_e2be91c522d3_10 e
example : tests check_e2be91c522d3_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_e2be91c522d3_26 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_e2be91c522d3_26 (e : Evidence) :
    applyRule check_e2be91c522d3_26 e = result check_e2be91c522d3_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2be91c522d3_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2be91c522d3_26.response = .yes :=
  triggered_iff check_e2be91c522d3_26 e
example : tests check_e2be91c522d3_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十五条（节选）　因特殊原因确需接用城市照明电源的，应当报经供电公司、城市路灯管理单位同意后，方可使用，并缴纳电费。
经准许或通过后的事项时序
-/
def check_626236e74fa5_35 : Rule :=
  ⟨"因特殊原因确需接用城市照明电源的，应当报经供电公司、城市路灯管理单位同意后", .positive, "，方可使用，并缴纳电费"⟩
theorem rule_626236e74fa5_35 (e : Evidence) :
    review check_626236e74fa5_35 e = .inOrder ↔ e.scope check_626236e74fa5_35.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_626236e74fa5_35.before = .yes ∧ requiredOutcome check_626236e74fa5_35 e = .yes ∧
      e.secondRecorded check_626236e74fa5_35.next = .yes ∧ ∃ i j, e.position check_626236e74fa5_35.before = some i ∧
        e.position check_626236e74fa5_35.next = some j ∧ i < j :=
  order_iff check_626236e74fa5_35 e
example : tests check_626236e74fa5_35 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第四条（节选）　市、县散装水泥主管部门负责编制本行政区域内散装水泥、预拌混凝土、预拌砂浆发展规划和年度计划，报经本级人民政府批准后，纳入国民经济和社会发展计划，并负责组织实施。
经准许或通过后的事项时序
-/
def check_1f655f44a267_4 : Rule :=
  ⟨"市、县散装水泥主管部门负责编制本行政区域内散装水泥、预拌混凝土、预拌砂浆发展规划和年度计划，报经本级人民政府批准后", .positive, "，纳入国民经济和社会发展计划，并负责组织实施"⟩
theorem rule_1f655f44a267_4 (e : Evidence) :
    review check_1f655f44a267_4 e = .inOrder ↔ e.scope check_1f655f44a267_4.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1f655f44a267_4.before = .yes ∧ requiredOutcome check_1f655f44a267_4 e = .yes ∧
      e.secondRecorded check_1f655f44a267_4.next = .yes ∧ ∃ i j, e.position check_1f655f44a267_4.before = some i ∧
        e.position check_1f655f44a267_4.next = some j ∧ i < j :=
  order_iff check_1f655f44a267_4 e
example : tests check_1f655f44a267_4 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第七条（节选）　市和县（新建区）燃气主管部门应当会同有关部门，根据国民经济和社会发展规划、土地利用总体规划、城乡规划、能源规划以及上一级燃气发展规划，组织编制本行政区域内的燃气发展规划，经本级人民政府批准后实施，并报上一级燃气主管部门备案。
经准许或通过后的事项时序
-/
def check_dfc427545f59_7 : Rule :=
  ⟨"市和县（新建区）燃气主管部门应当会同有关部门，根据国民经济和社会发展规划、土地利用总体规划、城乡规划、能源规划以及上一级燃气发展规划，组织编制本行政区域内的燃气发展规划，经本级人民政府批准后", .positive, "实施，并报上一级燃气主管部门备案"⟩
theorem rule_dfc427545f59_7 (e : Evidence) :
    review check_dfc427545f59_7 e = .inOrder ↔ e.scope check_dfc427545f59_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_dfc427545f59_7.before = .yes ∧ requiredOutcome check_dfc427545f59_7 e = .yes ∧
      e.secondRecorded check_dfc427545f59_7.next = .yes ∧ ∃ i j, e.position check_dfc427545f59_7.before = some i ∧
        e.position check_dfc427545f59_7.next = some j ∧ i < j :=
  order_iff check_dfc427545f59_7 e
set_option maxRecDepth 4096 in
example : tests check_dfc427545f59_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第四十一条（节选）　因其他特殊情况需要调整轨道交通安全保护区范围的，由轨道交通经营单位提出，经市规划部门审核后，报市人民政府批准。
前一环节结束后的事项时序
-/
def check_28c96519ed73_41 : Rule :=
  ⟨"因其他特殊情况需要调整轨道交通安全保护区范围的，由轨道交通经营单位提出，经市规划部门审核后", .done, "，报市人民政府批准"⟩
theorem rule_28c96519ed73_41 (e : Evidence) :
    review check_28c96519ed73_41 e = .inOrder ↔ e.scope check_28c96519ed73_41.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_28c96519ed73_41.before = .yes ∧ requiredOutcome check_28c96519ed73_41 e = .yes ∧
      e.secondRecorded check_28c96519ed73_41.next = .yes ∧ ∃ i j, e.position check_28c96519ed73_41.before = some i ∧
        e.position check_28c96519ed73_41.next = some j ∧ i < j :=
  order_iff check_28c96519ed73_41 e
example : tests check_28c96519ed73_41 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

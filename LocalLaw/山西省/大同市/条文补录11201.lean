import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十五条（节选）　执法检查前要制定执法检查的方案，经主任会议研究决定后，下发有关部门和单位。
前一环节结束后的事项时序
-/
def check_d204bd00ac2f_35 : Rule :=
  ⟨"执法检查前要制定执法检查的方案，经主任会议研究决定后", .done, "，下发有关部门和单位"⟩
theorem rule_d204bd00ac2f_35 (e : Evidence) :
    review check_d204bd00ac2f_35 e = .inOrder ↔ e.scope check_d204bd00ac2f_35.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d204bd00ac2f_35.before = .yes ∧ requiredOutcome check_d204bd00ac2f_35 e = .yes ∧
      e.secondRecorded check_d204bd00ac2f_35.next = .yes ∧ ∃ i j, e.position check_d204bd00ac2f_35.before = some i ∧
        e.position check_d204bd00ac2f_35.next = some j ∧ i < j :=
  order_iff check_d204bd00ac2f_35 e
example : tests check_d204bd00ac2f_35 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三十九条（节选）　代表大会会议的选举办法，由主席团提交各代表团审议后，提请代表大会全体会议通过。
前一环节结束后的事项时序
-/
def check_c1021ec9d121_39 : Rule :=
  ⟨"代表大会会议的选举办法，由主席团提交各代表团审议后", .done, "，提请代表大会全体会议通过"⟩
theorem rule_c1021ec9d121_39 (e : Evidence) :
    review check_c1021ec9d121_39 e = .inOrder ↔ e.scope check_c1021ec9d121_39.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c1021ec9d121_39.before = .yes ∧ requiredOutcome check_c1021ec9d121_39 e = .yes ∧
      e.secondRecorded check_c1021ec9d121_39.next = .yes ∧ ∃ i j, e.position check_c1021ec9d121_39.before = some i ∧
        e.position check_c1021ec9d121_39.next = some j ∧ i < j :=
  order_iff check_c1021ec9d121_39 e
example : tests check_c1021ec9d121_39 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第十条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章有关规定审议后，决定提请市人民代表大会审议。
前一环节结束后的事项时序
-/
def check_96651660d287_10 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章有关规定审议后", .done, "，决定提请市人民代表大会审议"⟩
theorem rule_96651660d287_10 (e : Evidence) :
    review check_96651660d287_10 e = .inOrder ↔ e.scope check_96651660d287_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_96651660d287_10.before = .yes ∧ requiredOutcome check_96651660d287_10 e = .yes ∧
      e.secondRecorded check_96651660d287_10.next = .yes ∧ ∃ i j, e.position check_96651660d287_10.before = some i ∧
        e.position check_96651660d287_10.next = some j ∧ i < j :=
  order_iff check_96651660d287_10 e
example : tests check_96651660d287_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第四十四条（节选）　地方性法规解释草案经市人民代表大会常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
前一环节结束后的事项时序
-/
def check_96651660d287_44 : Rule :=
  ⟨"地方性法规解释草案经市人民代表大会常务委员会会议审议后", .done, "，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_96651660d287_44 (e : Evidence) :
    review check_96651660d287_44 e = .inOrder ↔ e.scope check_96651660d287_44.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_96651660d287_44.before = .yes ∧ requiredOutcome check_96651660d287_44 e = .yes ∧
      e.secondRecorded check_96651660d287_44.next = .yes ∧ ∃ i j, e.position check_96651660d287_44.before = some i ∧
        e.position check_96651660d287_44.next = some j ∧ i < j :=
  order_iff check_96651660d287_44 e
example : tests check_96651660d287_44 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十二条（节选）　历史文化名村规划由县（区）人民政府组织编制后报市人民政府审批。
前一环节结束后的事项时序
-/
def check_f61218c63b89_12 : Rule :=
  ⟨"历史文化名村规划由县（区）人民政府组织编制后", .done, "报市人民政府审批"⟩
theorem rule_f61218c63b89_12 (e : Evidence) :
    review check_f61218c63b89_12 e = .inOrder ↔ e.scope check_f61218c63b89_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f61218c63b89_12.before = .yes ∧ requiredOutcome check_f61218c63b89_12 e = .yes ∧
      e.secondRecorded check_f61218c63b89_12.next = .yes ∧ ∃ i j, e.position check_f61218c63b89_12.before = some i ∧
        e.position check_f61218c63b89_12.next = some j ∧ i < j :=
  order_iff check_f61218c63b89_12 e
example : tests check_f61218c63b89_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第十五条（节选）　开采配焦煤、优质动力煤的，在采矿权审批划定矿区范围时，应当经市人民政府审核后，按照规定程序报批。
前一环节结束后的事项时序
-/
def check_a58592d3c24a_15 : Rule :=
  ⟨"开采配焦煤、优质动力煤的，在采矿权审批划定矿区范围时，应当经市人民政府审核后", .done, "，按照规定程序报批"⟩
theorem rule_a58592d3c24a_15 (e : Evidence) :
    review check_a58592d3c24a_15 e = .inOrder ↔ e.scope check_a58592d3c24a_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a58592d3c24a_15.before = .yes ∧ requiredOutcome check_a58592d3c24a_15 e = .yes ∧
      e.secondRecorded check_a58592d3c24a_15.next = .yes ∧ ∃ i j, e.position check_a58592d3c24a_15.before = some i ∧
        e.position check_a58592d3c24a_15.next = some j ∧ i < j :=
  order_iff check_a58592d3c24a_15 e
example : tests check_a58592d3c24a_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

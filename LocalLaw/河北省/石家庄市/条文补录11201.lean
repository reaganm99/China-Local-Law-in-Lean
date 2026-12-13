import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第十七条（节选）　变更出租汽车客运经营许可事项的，应向道路运输管理机构提交申请，经审核批准后按规定办理相关手续。
经准许或通过后的事项时序
-/
def check_4f130a964b2d_17 : Rule :=
  ⟨"变更出租汽车客运经营许可事项的，应向道路运输管理机构提交申请，经审核批准后", .positive, "按规定办理相关手续"⟩
theorem rule_4f130a964b2d_17 (e : Evidence) :
    review check_4f130a964b2d_17 e = .inOrder ↔ e.scope check_4f130a964b2d_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4f130a964b2d_17.before = .yes ∧ requiredOutcome check_4f130a964b2d_17 e = .yes ∧
      e.secondRecorded check_4f130a964b2d_17.next = .yes ∧ ∃ i j, e.position check_4f130a964b2d_17.before = some i ∧
        e.position check_4f130a964b2d_17.next = some j ∧ i < j :=
  order_iff check_4f130a964b2d_17 e
example : tests check_4f130a964b2d_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第二十九条（节选）　向市人民代表大会提出法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_9c707c404940_29 : Rule :=
  ⟨"向市人民代表大会提出法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_9c707c404940_29 (e : Evidence) :
    review check_9c707c404940_29 e = .inOrder ↔ e.scope check_9c707c404940_29.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_9c707c404940_29.before = .yes ∧ requiredOutcome check_9c707c404940_29 e = .yes ∧
      e.secondRecorded check_9c707c404940_29.next = .yes ∧ ∃ i j, e.position check_9c707c404940_29.before = some i ∧
        e.position check_9c707c404940_29.next = some j ∧ i < j :=
  order_iff check_9c707c404940_29 e
example : tests check_9c707c404940_29 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第四十九条（节选）　严格控制临时建设工程，确需进行临时建设的，应经市、县（市）人民政府同意后，到城乡规划主管部门办理审批手续。
经准许或通过后的事项时序
-/
def check_c9f8eb2faa87_49 : Rule :=
  ⟨"严格控制临时建设工程，确需进行临时建设的，应经市、县（市）人民政府同意后", .positive, "，到城乡规划主管部门办理审批手续"⟩
theorem rule_c9f8eb2faa87_49 (e : Evidence) :
    review check_c9f8eb2faa87_49 e = .inOrder ↔ e.scope check_c9f8eb2faa87_49.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c9f8eb2faa87_49.before = .yes ∧ requiredOutcome check_c9f8eb2faa87_49 e = .yes ∧
      e.secondRecorded check_c9f8eb2faa87_49.next = .yes ∧ ∃ i j, e.position check_c9f8eb2faa87_49.before = some i ∧
        e.position check_c9f8eb2faa87_49.next = some j ∧ i < j :=
  order_iff check_c9f8eb2faa87_49 e
example : tests check_c9f8eb2faa87_49 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第十二条（节选）　县级以上水行政主管部门按照职责权限，会同同级有关部门依据上一级水中长期供求规划和本地区实际情况，制订本地水中长期供求规划，经依法批准后执行。
经准许或通过后的事项时序
-/
def check_c434f227a4e4_12 : Rule :=
  ⟨"县级以上水行政主管部门按照职责权限，会同同级有关部门依据上一级水中长期供求规划和本地区实际情况，制订本地水中长期供求规划，经依法批准后", .positive, "执行"⟩
theorem rule_c434f227a4e4_12 (e : Evidence) :
    review check_c434f227a4e4_12 e = .inOrder ↔ e.scope check_c434f227a4e4_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c434f227a4e4_12.before = .yes ∧ requiredOutcome check_c434f227a4e4_12 e = .yes ∧
      e.secondRecorded check_c434f227a4e4_12.next = .yes ∧ ∃ i j, e.position check_c434f227a4e4_12.before = some i ∧
        e.position check_c434f227a4e4_12.next = some j ∧ i < j :=
  order_iff check_c434f227a4e4_12 e
example : tests check_c434f227a4e4_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

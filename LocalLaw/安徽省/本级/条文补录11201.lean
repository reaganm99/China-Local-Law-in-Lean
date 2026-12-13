import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十条（节选）　风景区内寺庙的新建、重建、改建、扩建等，应当经省人民政府宗教事务管理部门审查同意，由管委会组织编制规划设计，经池州市人民政府审查后，依法报省人民政府建设行政主管部门批准。
前一环节结束后的事项时序
-/
def check_e398a73395eb_20 : Rule :=
  ⟨"风景区内寺庙的新建、重建、改建、扩建等，应当经省人民政府宗教事务管理部门审查同意，由管委会组织编制规划设计，经池州市人民政府审查后", .done, "，依法报省人民政府建设行政主管部门批准"⟩
theorem rule_e398a73395eb_20 (e : Evidence) :
    review check_e398a73395eb_20 e = .inOrder ↔ e.scope check_e398a73395eb_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e398a73395eb_20.before = .yes ∧ requiredOutcome check_e398a73395eb_20 e = .yes ∧
      e.secondRecorded check_e398a73395eb_20.next = .yes ∧ ∃ i j, e.position check_e398a73395eb_20.before = some i ∧
        e.position check_e398a73395eb_20.next = some j ∧ i < j :=
  order_iff check_e398a73395eb_20 e
example : tests check_e398a73395eb_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第九条（节选）　向省人民代表大会提出的法规案，在省人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会审议后，决定提请省人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_f6f074ff7291_9 : Rule :=
  ⟨"向省人民代表大会提出的法规案，在省人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会审议后", .done, "，决定提请省人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_f6f074ff7291_9 (e : Evidence) :
    review check_f6f074ff7291_9 e = .inOrder ↔ e.scope check_f6f074ff7291_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f6f074ff7291_9.before = .yes ∧ requiredOutcome check_f6f074ff7291_9 e = .yes ∧
      e.secondRecorded check_f6f074ff7291_9.next = .yes ∧ ∃ i j, e.position check_f6f074ff7291_9.before = some i ∧
        e.position check_f6f074ff7291_9.next = some j ∧ i < j :=
  order_iff check_f6f074ff7291_9 e
example : tests check_f6f074ff7291_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二十三条（节选）　基本农田保护工作所需经费，由土地管理部门和同级农业行政主管部门提出计划，报同级人民政府批准后由同级财政核拨。
经准许或通过后的事项时序
-/
def check_65c0a827f5db_23 : Rule :=
  ⟨"基本农田保护工作所需经费，由土地管理部门和同级农业行政主管部门提出计划，报同级人民政府批准后", .positive, "由同级财政核拨"⟩
theorem rule_65c0a827f5db_23 (e : Evidence) :
    review check_65c0a827f5db_23 e = .inOrder ↔ e.scope check_65c0a827f5db_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_65c0a827f5db_23.before = .yes ∧ requiredOutcome check_65c0a827f5db_23 e = .yes ∧
      e.secondRecorded check_65c0a827f5db_23.next = .yes ∧ ∃ i j, e.position check_65c0a827f5db_23.before = some i ∧
        e.position check_65c0a827f5db_23.next = some j ∧ i < j :=
  order_iff check_65c0a827f5db_23 e
example : tests check_65c0a827f5db_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第四十三条（节选）　验收报告经审查同意后，方可恢复生产经营或者使用相应设施、设备。
经准许或通过后的事项时序
-/
def check_685a58746ce8_43 : Rule :=
  ⟨"验收报告经审查同意后", .positive, "，方可恢复生产经营或者使用相应设施、设备"⟩
theorem rule_685a58746ce8_43 (e : Evidence) :
    review check_685a58746ce8_43 e = .inOrder ↔ e.scope check_685a58746ce8_43.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_685a58746ce8_43.before = .yes ∧ requiredOutcome check_685a58746ce8_43 e = .yes ∧
      e.secondRecorded check_685a58746ce8_43.next = .yes ∧ ∃ i j, e.position check_685a58746ce8_43.before = some i ∧
        e.position check_685a58746ce8_43.next = some j ∧ i < j :=
  order_iff check_685a58746ce8_43 e
example : tests check_685a58746ce8_43 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

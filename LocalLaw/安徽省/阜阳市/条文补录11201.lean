import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第十条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_e41234da860d_10 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明"⟩
theorem rule_e41234da860d_10 (e : Evidence) :
    review check_e41234da860d_10 e = .inOrder ↔ e.scope check_e41234da860d_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e41234da860d_10.before = .yes ∧ requiredOutcome check_e41234da860d_10 e = .yes ∧
      e.secondRecorded check_e41234da860d_10.next = .yes ∧ ∃ i j, e.position check_e41234da860d_10.before = some i ∧
        e.position check_e41234da860d_10.next = some j ∧ i < j :=
  order_iff check_e41234da860d_10 e
example : tests check_e41234da860d_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第九条（节选）　市排水主管部门负责制定市人民政府投资的排水与污水处理设施建设改造计划，经市人民政府批准后组织实施。
经准许或通过后的事项时序
-/
def check_7cad9ed62e72_9 : Rule :=
  ⟨"市排水主管部门负责制定市人民政府投资的排水与污水处理设施建设改造计划，经市人民政府批准后", .positive, "组织实施"⟩
theorem rule_7cad9ed62e72_9 (e : Evidence) :
    review check_7cad9ed62e72_9 e = .inOrder ↔ e.scope check_7cad9ed62e72_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_7cad9ed62e72_9.before = .yes ∧ requiredOutcome check_7cad9ed62e72_9 e = .yes ∧
      e.secondRecorded check_7cad9ed62e72_9.next = .yes ∧ ∃ i j, e.position check_7cad9ed62e72_9.before = some i ∧
        e.position check_7cad9ed62e72_9.next = some j ∧ i < j :=
  order_iff check_7cad9ed62e72_9 e
example : tests check_7cad9ed62e72_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

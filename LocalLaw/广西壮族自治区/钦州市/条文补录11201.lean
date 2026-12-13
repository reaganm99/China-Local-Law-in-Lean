import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第十一条（节选）　永久性绿地名录由市绿化主管部门组织编制，报市人民政府批准后向社会公布。
经准许或通过后的事项时序
-/
def check_e36e2f459f74_11 : Rule :=
  ⟨"永久性绿地名录由市绿化主管部门组织编制，报市人民政府批准后", .positive, "向社会公布"⟩
theorem rule_e36e2f459f74_11 (e : Evidence) :
    review check_e36e2f459f74_11 e = .inOrder ↔ e.scope check_e36e2f459f74_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e36e2f459f74_11.before = .yes ∧ requiredOutcome check_e36e2f459f74_11 e = .yes ∧
      e.secondRecorded check_e36e2f459f74_11.next = .yes ∧ ∃ i j, e.position check_e36e2f459f74_11.before = some i ∧
        e.position check_e36e2f459f74_11.next = some j ∧ i < j :=
  order_iff check_e36e2f459f74_11 e
example : tests check_e36e2f459f74_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第二十三条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_43791976b6d3_23 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_43791976b6d3_23 (e : Evidence) :
    review check_43791976b6d3_23 e = .inOrder ↔ e.scope check_43791976b6d3_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_43791976b6d3_23.before = .yes ∧ requiredOutcome check_43791976b6d3_23 e = .yes ∧
      e.secondRecorded check_43791976b6d3_23.next = .yes ∧ ∃ i j, e.position check_43791976b6d3_23.before = some i ∧
        e.position check_43791976b6d3_23.next = some j ∧ i < j :=
  order_iff check_43791976b6d3_23 e
example : tests check_43791976b6d3_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

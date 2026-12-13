import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第二十三条（节选）　向市人民代表大会提出的地方性法规案，在大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章第三节规定的有关程序审议后，决定提请大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_2171a2ca3155_23 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章第三节规定的有关程序审议后", .done, "，决定提请大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_2171a2ca3155_23 (e : Evidence) :
    review check_2171a2ca3155_23 e = .inOrder ↔ e.scope check_2171a2ca3155_23.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2171a2ca3155_23.before = .yes ∧ requiredOutcome check_2171a2ca3155_23 e = .yes ∧
      e.secondRecorded check_2171a2ca3155_23.next = .yes ∧ ∃ i j, e.position check_2171a2ca3155_23.before = some i ∧
        e.position check_2171a2ca3155_23.next = some j ∧ i < j :=
  order_iff check_2171a2ca3155_23 e
example : tests check_2171a2ca3155_23 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第十三条（节选）　城市主要道路和重点区域的范围、建（构）筑物的容貌标准，由市、县（市）市容环境卫生行政主管部门会同自然资源和规划、住房城乡建设等部门确定，经同级人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_207f9aafe634_13 : Rule :=
  ⟨"城市主要道路和重点区域的范围、建（构）筑物的容貌标准，由市、县（市）市容环境卫生行政主管部门会同自然资源和规划、住房城乡建设等部门确定，经同级人民政府批准后", .positive, "公布实施"⟩
theorem rule_207f9aafe634_13 (e : Evidence) :
    review check_207f9aafe634_13 e = .inOrder ↔ e.scope check_207f9aafe634_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_207f9aafe634_13.before = .yes ∧ requiredOutcome check_207f9aafe634_13 e = .yes ∧
      e.secondRecorded check_207f9aafe634_13.next = .yes ∧ ∃ i j, e.position check_207f9aafe634_13.before = some i ∧
        e.position check_207f9aafe634_13.next = some j ∧ i < j :=
  order_iff check_207f9aafe634_13 e
example : tests check_207f9aafe634_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

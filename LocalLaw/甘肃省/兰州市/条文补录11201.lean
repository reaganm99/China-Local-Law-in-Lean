import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第二十四条（节选）　非承包者占用两山林地进行开发建设的，应当严格按照本条例规定，经县（区）南北两山绿化主管部门审核，市南北两山绿化主管部门同意后，由规划、国土、林业、建设、环保等有关部门依法办理相关审批手续。
经准许或通过后的事项时序
-/
def check_c7b9dc5af577_24 : Rule :=
  ⟨"非承包者占用两山林地进行开发建设的，应当严格按照本条例规定，经县（区）南北两山绿化主管部门审核，市南北两山绿化主管部门同意后", .positive, "，由规划、国土、林业、建设、环保等有关部门依法办理相关审批手续"⟩
theorem rule_c7b9dc5af577_24 (e : Evidence) :
    review check_c7b9dc5af577_24 e = .inOrder ↔ e.scope check_c7b9dc5af577_24.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c7b9dc5af577_24.before = .yes ∧ requiredOutcome check_c7b9dc5af577_24 e = .yes ∧
      e.secondRecorded check_c7b9dc5af577_24.next = .yes ∧ ∃ i j, e.position check_c7b9dc5af577_24.before = some i ∧
        e.position check_c7b9dc5af577_24.next = some j ∧ i < j :=
  order_iff check_c7b9dc5af577_24 e
example : tests check_c7b9dc5af577_24 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第二十五条（节选）　市人民代表大会闭会期间，向代表大会提出的法规案可以先向常务委员会提出，经常务委员会依照本条例第六章规定的有关程序审议后，提请市人民代表大会会议审议。
前一环节结束后的事项时序
-/
def check_e40e3e9871ba_25 : Rule :=
  ⟨"市人民代表大会闭会期间，向代表大会提出的法规案可以先向常务委员会提出，经常务委员会依照本条例第六章规定的有关程序审议后", .done, "，提请市人民代表大会会议审议"⟩
theorem rule_e40e3e9871ba_25 (e : Evidence) :
    review check_e40e3e9871ba_25 e = .inOrder ↔ e.scope check_e40e3e9871ba_25.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e40e3e9871ba_25.before = .yes ∧ requiredOutcome check_e40e3e9871ba_25 e = .yes ∧
      e.secondRecorded check_e40e3e9871ba_25.next = .yes ∧ ∃ i j, e.position check_e40e3e9871ba_25.before = some i ∧
        e.position check_e40e3e9871ba_25.next = some j ∧ i < j :=
  order_iff check_e40e3e9871ba_25 e
example : tests check_e40e3e9871ba_25 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

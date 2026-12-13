import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第十条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_a743fc9b5b9e_10 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明"⟩
theorem rule_a743fc9b5b9e_10 (e : Evidence) :
    review check_a743fc9b5b9e_10 e = .inOrder ↔ e.scope check_a743fc9b5b9e_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a743fc9b5b9e_10.before = .yes ∧ requiredOutcome check_a743fc9b5b9e_10 e = .yes ∧
      e.secondRecorded check_a743fc9b5b9e_10.next = .yes ∧ ∃ i j, e.position check_a743fc9b5b9e_10.before = some i ∧
        e.position check_a743fc9b5b9e_10.next = some j ∧ i < j :=
  order_iff check_a743fc9b5b9e_10 e
example : tests check_a743fc9b5b9e_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第十条（节选）　各级人民政府、有关部门、开发区管理机构与市场主体订立招商引资、政府采购等合同，应当经本单位法制（规）机构、法律顾问对合同内容的合法性、权利义务的均衡性、违约责任的对等性等进行审查后，方可签订。
前一环节结束后的事项时序
-/
def check_6504949c0f4e_10 : Rule :=
  ⟨"各级人民政府、有关部门、开发区管理机构与市场主体订立招商引资、政府采购等合同，应当经本单位法制（规）机构、法律顾问对合同内容的合法性、权利义务的均衡性、违约责任的对等性等进行审查后", .done, "，方可签订"⟩
theorem rule_6504949c0f4e_10 (e : Evidence) :
    review check_6504949c0f4e_10 e = .inOrder ↔ e.scope check_6504949c0f4e_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6504949c0f4e_10.before = .yes ∧ requiredOutcome check_6504949c0f4e_10 e = .yes ∧
      e.secondRecorded check_6504949c0f4e_10.next = .yes ∧ ∃ i j, e.position check_6504949c0f4e_10.before = some i ∧
        e.position check_6504949c0f4e_10.next = some j ∧ i < j :=
  order_iff check_6504949c0f4e_10 e
set_option maxRecDepth 4096 in
example : tests check_6504949c0f4e_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

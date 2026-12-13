import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第十九条（节选）　市级传统村落保护与利用规划经县级人民政府审查同意后，报送市人民政府批准。
经准许或通过后的事项时序
-/
def check_d2db3588535e_19 : Rule :=
  ⟨"市级传统村落保护与利用规划经县级人民政府审查同意后", .positive, "，报送市人民政府批准"⟩
theorem rule_d2db3588535e_19 (e : Evidence) :
    review check_d2db3588535e_19 e = .inOrder ↔ e.scope check_d2db3588535e_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d2db3588535e_19.before = .yes ∧ requiredOutcome check_d2db3588535e_19 e = .yes ∧
      e.secondRecorded check_d2db3588535e_19.next = .yes ∧ ∃ i j, e.position check_d2db3588535e_19.before = some i ∧
        e.position check_d2db3588535e_19.next = some j ∧ i < j :=
  order_iff check_d2db3588535e_19 e
example : tests check_d2db3588535e_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第二十八条（节选）　对非传统村落内尚存可移动的零星传统建（构）筑物构件、石刻等，经县级以上文物主管部门认定具有较大历史、艺术、科学价值的，在征得所有权人同意后可以迁移到传统村落中实施保护。
经准许或通过后的事项时序
-/
def check_d2db3588535e_28 : Rule :=
  ⟨"对非传统村落内尚存可移动的零星传统建（构）筑物构件、石刻等，经县级以上文物主管部门认定具有较大历史、艺术、科学价值的，在征得所有权人同意后", .positive, "可以迁移到传统村落中实施保护"⟩
theorem rule_d2db3588535e_28 (e : Evidence) :
    review check_d2db3588535e_28 e = .inOrder ↔ e.scope check_d2db3588535e_28.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d2db3588535e_28.before = .yes ∧ requiredOutcome check_d2db3588535e_28 e = .yes ∧
      e.secondRecorded check_d2db3588535e_28.next = .yes ∧ ∃ i j, e.position check_d2db3588535e_28.before = some i ∧
        e.position check_d2db3588535e_28.next = some j ∧ i < j :=
  order_iff check_d2db3588535e_28 e
example : tests check_d2db3588535e_28 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第二十条（节选）　临时占用道路进行装修施工的，应当经批准后，按照市容环境卫生主管部门的要求规范设置围挡，并采取防尘降尘措施，及时清除有关构筑物及废弃物。
经准许或通过后的事项时序
-/
def check_efa1d446a626_20 : Rule :=
  ⟨"临时占用道路进行装修施工的，应当经批准后", .positive, "，按照市容环境卫生主管部门的要求规范设置围挡，并采取防尘降尘措施，及时清除有关构筑物及废弃物"⟩
theorem rule_efa1d446a626_20 (e : Evidence) :
    review check_efa1d446a626_20 e = .inOrder ↔ e.scope check_efa1d446a626_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_efa1d446a626_20.before = .yes ∧ requiredOutcome check_efa1d446a626_20 e = .yes ∧
      e.secondRecorded check_efa1d446a626_20.next = .yes ∧ ∃ i j, e.position check_efa1d446a626_20.before = some i ∧
        e.position check_efa1d446a626_20.next = some j ∧ i < j :=
  order_iff check_efa1d446a626_20 e
example : tests check_efa1d446a626_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第四条（节选）　莲花湖湿地保护范围由达州市人民政府批准后公布，分为核心保护区和周边保护区。
经准许或通过后的事项时序
-/
def check_720f7a871de1_4 : Rule :=
  ⟨"莲花湖湿地保护范围由达州市人民政府批准后", .positive, "公布，分为核心保护区和周边保护区"⟩
theorem rule_720f7a871de1_4 (e : Evidence) :
    review check_720f7a871de1_4 e = .inOrder ↔ e.scope check_720f7a871de1_4.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_720f7a871de1_4.before = .yes ∧ requiredOutcome check_720f7a871de1_4 e = .yes ∧
      e.secondRecorded check_720f7a871de1_4.next = .yes ∧ ∃ i j, e.position check_720f7a871de1_4.before = some i ∧
        e.position check_720f7a871de1_4.next = some j ∧ i < j :=
  order_iff check_720f7a871de1_4 e
example : tests check_720f7a871de1_4 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

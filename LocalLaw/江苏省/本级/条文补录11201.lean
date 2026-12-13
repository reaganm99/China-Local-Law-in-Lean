import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第十七条（节选）　对于国家实施工业产品认证制度的农业机械产品，生产企业应当在产品经过认证后，方可进行生产、销售。
前一环节结束后的事项时序
-/
def check_6b293e4f4efd_17 : Rule :=
  ⟨"对于国家实施工业产品认证制度的农业机械产品，生产企业应当在产品经过认证后", .done, "，方可进行生产、销售"⟩
theorem rule_6b293e4f4efd_17 (e : Evidence) :
    review check_6b293e4f4efd_17 e = .inOrder ↔ e.scope check_6b293e4f4efd_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6b293e4f4efd_17.before = .yes ∧ requiredOutcome check_6b293e4f4efd_17 e = .yes ∧
      e.secondRecorded check_6b293e4f4efd_17.next = .yes ∧ ∃ i j, e.position check_6b293e4f4efd_17.before = some i ∧
        e.position check_6b293e4f4efd_17.next = some j ∧ i < j :=
  order_iff check_6b293e4f4efd_17 e
example : tests check_6b293e4f4efd_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第二十条（节选）　在太湖风景名胜区内设置、张贴商业广告、举办大型游乐等活动，应当经市、县管理机构审核后，依照有关法律、法规报有关部门批准。
前一环节结束后的事项时序
-/
def check_7cb34833cf75_20 : Rule :=
  ⟨"在太湖风景名胜区内设置、张贴商业广告、举办大型游乐等活动，应当经市、县管理机构审核后", .done, "，依照有关法律、法规报有关部门批准"⟩
theorem rule_7cb34833cf75_20 (e : Evidence) :
    review check_7cb34833cf75_20 e = .inOrder ↔ e.scope check_7cb34833cf75_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_7cb34833cf75_20.before = .yes ∧ requiredOutcome check_7cb34833cf75_20 e = .yes ∧
      e.secondRecorded check_7cb34833cf75_20.next = .yes ∧ ∃ i j, e.position check_7cb34833cf75_20.before = some i ∧
        e.position check_7cb34833cf75_20.next = some j ∧ i < j :=
  order_iff check_7cb34833cf75_20 e
example : tests check_7cb34833cf75_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第十条（节选）　缴费单位应当根据本单位职工工资总额、职工工资收入和费率按月向社会保险经办机构申报应当缴纳的社会保险费数额，经社会保险经办机构核定后，在规定的期限内按月缴纳社会保险费，并依法履行代扣代缴社会保险费的义务。
前一环节结束后的事项时序
-/
def check_5503d16dbad6_10 : Rule :=
  ⟨"缴费单位应当根据本单位职工工资总额、职工工资收入和费率按月向社会保险经办机构申报应当缴纳的社会保险费数额，经社会保险经办机构核定后", .done, "，在规定的期限内按月缴纳社会保险费，并依法履行代扣代缴社会保险费的义务"⟩
theorem rule_5503d16dbad6_10 (e : Evidence) :
    review check_5503d16dbad6_10 e = .inOrder ↔ e.scope check_5503d16dbad6_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5503d16dbad6_10.before = .yes ∧ requiredOutcome check_5503d16dbad6_10 e = .yes ∧
      e.secondRecorded check_5503d16dbad6_10.next = .yes ∧ ∃ i j, e.position check_5503d16dbad6_10.before = some i ∧
        e.position check_5503d16dbad6_10.next = some j ∧ i < j :=
  order_iff check_5503d16dbad6_10 e
example : tests check_5503d16dbad6_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第十三条（节选）　对食品小作坊生产加工的食品实行目录管理，具体生产加工的食品品种目录由县级市场监督管理部门结合本地实际制定，经同级人民政府批准后向社会公布，并报上一级市场监督管理部门备案。
经准许或通过后的事项时序
-/
def check_2a254412145f_13 : Rule :=
  ⟨"对食品小作坊生产加工的食品实行目录管理，具体生产加工的食品品种目录由县级市场监督管理部门结合本地实际制定，经同级人民政府批准后", .positive, "向社会公布，并报上一级市场监督管理部门备案"⟩
theorem rule_2a254412145f_13 (e : Evidence) :
    review check_2a254412145f_13 e = .inOrder ↔ e.scope check_2a254412145f_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2a254412145f_13.before = .yes ∧ requiredOutcome check_2a254412145f_13 e = .yes ∧
      e.secondRecorded check_2a254412145f_13.next = .yes ∧ ∃ i j, e.position check_2a254412145f_13.before = some i ∧
        e.position check_2a254412145f_13.next = some j ∧ i < j :=
  order_iff check_2a254412145f_13 e
example : tests check_2a254412145f_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

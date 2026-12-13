import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第五十七条（节选）　省人民代表大会常务委员会批准地方性法规并附修改意见的，常务委员会按照所附修改意见修改后公布地方性法规。
前一环节结束后的事项时序
-/
def check_f9df89fcc933_57 : Rule :=
  ⟨"省人民代表大会常务委员会批准地方性法规并附修改意见的，常务委员会按照所附修改意见修改后", .done, "公布地方性法规"⟩
theorem rule_f9df89fcc933_57 (e : Evidence) :
    review check_f9df89fcc933_57 e = .inOrder ↔ e.scope check_f9df89fcc933_57.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f9df89fcc933_57.before = .yes ∧ requiredOutcome check_f9df89fcc933_57 e = .yes ∧
      e.secondRecorded check_f9df89fcc933_57.next = .yes ∧ ∃ i j, e.position check_f9df89fcc933_57.before = some i ∧
        e.position check_f9df89fcc933_57.next = some j ∧ i < j :=
  order_iff check_f9df89fcc933_57 e
example : tests check_f9df89fcc933_57 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第十七条（节选）　全市住房公积金的缴存比例，由市管委会根据本市经济与社会发展状况拟订，经市人民政府审核后报省人民政府批准。
前一环节结束后的事项时序
-/
def check_ed219cc9e0fa_17 : Rule :=
  ⟨"全市住房公积金的缴存比例，由市管委会根据本市经济与社会发展状况拟订，经市人民政府审核后", .done, "报省人民政府批准"⟩
theorem rule_ed219cc9e0fa_17 (e : Evidence) :
    review check_ed219cc9e0fa_17 e = .inOrder ↔ e.scope check_ed219cc9e0fa_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ed219cc9e0fa_17.before = .yes ∧ requiredOutcome check_ed219cc9e0fa_17 e = .yes ∧
      e.secondRecorded check_ed219cc9e0fa_17.next = .yes ∧ ∃ i j, e.position check_ed219cc9e0fa_17.before = some i ∧
        e.position check_ed219cc9e0fa_17.next = some j ∧ i < j :=
  order_iff check_ed219cc9e0fa_17 e
example : tests check_ed219cc9e0fa_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第十九条（节选）　市、县环卫设施（垃圾收集容器、转运站、排放处理场及公厕等）的专业规划，由市、县人民政府市容和环境卫生行政主管部门编制，经同级人民政府批准后，纳入城市总体规划。
经准许或通过后的事项时序
-/
def check_04c0d6be4552_19 : Rule :=
  ⟨"市、县环卫设施（垃圾收集容器、转运站、排放处理场及公厕等）的专业规划，由市、县人民政府市容和环境卫生行政主管部门编制，经同级人民政府批准后", .positive, "，纳入城市总体规划"⟩
theorem rule_04c0d6be4552_19 (e : Evidence) :
    review check_04c0d6be4552_19 e = .inOrder ↔ e.scope check_04c0d6be4552_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_04c0d6be4552_19.before = .yes ∧ requiredOutcome check_04c0d6be4552_19 e = .yes ∧
      e.secondRecorded check_04c0d6be4552_19.next = .yes ∧ ∃ i j, e.position check_04c0d6be4552_19.before = some i ∧
        e.position check_04c0d6be4552_19.next = some j ∧ i < j :=
  order_iff check_04c0d6be4552_19 e
example : tests check_04c0d6be4552_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第十二条（节选）　市、县（市）环境卫生主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间总体规划等，组织编制本市生活垃圾分类专项规划，经批准后实施。
经准许或通过后的事项时序
-/
def check_6b4fdfd03549_12 : Rule :=
  ⟨"市、县（市）环境卫生主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间总体规划等，组织编制本市生活垃圾分类专项规划，经批准后", .positive, "实施"⟩
theorem rule_6b4fdfd03549_12 (e : Evidence) :
    review check_6b4fdfd03549_12 e = .inOrder ↔ e.scope check_6b4fdfd03549_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6b4fdfd03549_12.before = .yes ∧ requiredOutcome check_6b4fdfd03549_12 e = .yes ∧
      e.secondRecorded check_6b4fdfd03549_12.next = .yes ∧ ∃ i j, e.position check_6b4fdfd03549_12.before = some i ∧
        e.position check_6b4fdfd03549_12.next = some j ∧ i < j :=
  order_iff check_6b4fdfd03549_12 e
example : tests check_6b4fdfd03549_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

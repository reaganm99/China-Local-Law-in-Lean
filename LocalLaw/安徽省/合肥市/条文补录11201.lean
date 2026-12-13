import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第八条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_85032ca7f8cb_8 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议审议后", .done, "，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_85032ca7f8cb_8 (e : Evidence) :
    review check_85032ca7f8cb_8 e = .inOrder ↔ e.scope check_85032ca7f8cb_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_85032ca7f8cb_8.before = .yes ∧ requiredOutcome check_85032ca7f8cb_8 e = .yes ∧
      e.secondRecorded check_85032ca7f8cb_8.next = .yes ∧ ∃ i j, e.position check_85032ca7f8cb_8.before = some i ∧
        e.position check_85032ca7f8cb_8.next = some j ∧ i < j :=
  order_iff check_85032ca7f8cb_8 e
example : tests check_85032ca7f8cb_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第十二条（节选）　公共资源交易目录由市公共资源交易行政主管部门会同有关部门拟定，报经市人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_8d9ba4f5e1fb_12 : Rule :=
  ⟨"公共资源交易目录由市公共资源交易行政主管部门会同有关部门拟定，报经市人民政府批准后", .positive, "公布实施"⟩
theorem rule_8d9ba4f5e1fb_12 (e : Evidence) :
    review check_8d9ba4f5e1fb_12 e = .inOrder ↔ e.scope check_8d9ba4f5e1fb_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8d9ba4f5e1fb_12.before = .yes ∧ requiredOutcome check_8d9ba4f5e1fb_12 e = .yes ∧
      e.secondRecorded check_8d9ba4f5e1fb_12.next = .yes ∧ ∃ i j, e.position check_8d9ba4f5e1fb_12.before = some i ∧
        e.position check_8d9ba4f5e1fb_12.next = some j ∧ i < j :=
  order_iff check_8d9ba4f5e1fb_12 e
example : tests check_8d9ba4f5e1fb_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第五条（节选）　市教育行政主管部门会同市规划部门，根据城市总体规划和教育事业发展规划，编制学校布局规划，经市人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_86919fe9a9e0_5 : Rule :=
  ⟨"市教育行政主管部门会同市规划部门，根据城市总体规划和教育事业发展规划，编制学校布局规划，经市人民政府批准后", .positive, "公布实施"⟩
theorem rule_86919fe9a9e0_5 (e : Evidence) :
    review check_86919fe9a9e0_5 e = .inOrder ↔ e.scope check_86919fe9a9e0_5.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_86919fe9a9e0_5.before = .yes ∧ requiredOutcome check_86919fe9a9e0_5 e = .yes ∧
      e.secondRecorded check_86919fe9a9e0_5.next = .yes ∧ ∃ i j, e.position check_86919fe9a9e0_5.before = some i ∧
        e.position check_86919fe9a9e0_5.next = some j ∧ i < j :=
  order_iff check_86919fe9a9e0_5 e
example : tests check_86919fe9a9e0_5 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第九条（节选）　需采伐的，应当经市、县（区）水行政主管部门同意后，依法向林业行政主管部门办理采伐许可手续，并完成规定的更新补植任务。
经准许或通过后的事项时序
-/
def check_5f508ca6ec35_9 : Rule :=
  ⟨"需采伐的，应当经市、县（区）水行政主管部门同意后", .positive, "，依法向林业行政主管部门办理采伐许可手续，并完成规定的更新补植任务"⟩
theorem rule_5f508ca6ec35_9 (e : Evidence) :
    review check_5f508ca6ec35_9 e = .inOrder ↔ e.scope check_5f508ca6ec35_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5f508ca6ec35_9.before = .yes ∧ requiredOutcome check_5f508ca6ec35_9 e = .yes ∧
      e.secondRecorded check_5f508ca6ec35_9.next = .yes ∧ ∃ i j, e.position check_5f508ca6ec35_9.before = some i ∧
        e.position check_5f508ca6ec35_9.next = some j ∧ i < j :=
  order_iff check_5f508ca6ec35_9 e
example : tests check_5f508ca6ec35_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第十三条（节选）　全市和跨县（市）的水中长期供求规划，由市水行政主管部门会同有关部门依据省水中长期供求规划和本市实际情况制订，经市发展计划主管部门审查批准后执行。
经准许或通过后的事项时序
-/
def check_c6737056e579_13 : Rule :=
  ⟨"全市和跨县（市）的水中长期供求规划，由市水行政主管部门会同有关部门依据省水中长期供求规划和本市实际情况制订，经市发展计划主管部门审查批准后", .positive, "执行"⟩
theorem rule_c6737056e579_13 (e : Evidence) :
    review check_c6737056e579_13 e = .inOrder ↔ e.scope check_c6737056e579_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_c6737056e579_13.before = .yes ∧ requiredOutcome check_c6737056e579_13 e = .yes ∧
      e.secondRecorded check_c6737056e579_13.next = .yes ∧ ∃ i j, e.position check_c6737056e579_13.before = some i ∧
        e.position check_c6737056e579_13.next = some j ∧ i < j :=
  order_iff check_c6737056e579_13 e
example : tests check_c6737056e579_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

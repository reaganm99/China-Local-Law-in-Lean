import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第十三条（节选）　代表提出建议、批评和意见应当使用代表建议、批评和意见专用纸，由本人书面提出后，由代表团或者人事代表工作委员会通过代表议案建议网络平台提交。
前一环节结束后的事项时序
-/
def check_3cdd77cc9c63_13 : Rule :=
  ⟨"代表提出建议、批评和意见应当使用代表建议、批评和意见专用纸，由本人书面提出后", .done, "，由代表团或者人事代表工作委员会通过代表议案建议网络平台提交"⟩
theorem rule_3cdd77cc9c63_13 (e : Evidence) :
    review check_3cdd77cc9c63_13 e = .inOrder ↔ e.scope check_3cdd77cc9c63_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3cdd77cc9c63_13.before = .yes ∧ requiredOutcome check_3cdd77cc9c63_13 e = .yes ∧
      e.secondRecorded check_3cdd77cc9c63_13.next = .yes ∧ ∃ i j, e.position check_3cdd77cc9c63_13.before = some i ∧
        e.position check_3cdd77cc9c63_13.next = some j ∧ i < j :=
  order_iff check_3cdd77cc9c63_13 e
example : tests check_3cdd77cc9c63_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第十条（节选）　代表议案应当一事一案，使用统一印制的代表议案专用纸书面提出后，由各代表团或者人事代表工作委员会通过代表议案建议网络平台提出。
前一环节结束后的事项时序
-/
def check_fdab52b8d9b8_10 : Rule :=
  ⟨"代表议案应当一事一案，使用统一印制的代表议案专用纸书面提出后", .done, "，由各代表团或者人事代表工作委员会通过代表议案建议网络平台提出"⟩
theorem rule_fdab52b8d9b8_10 (e : Evidence) :
    review check_fdab52b8d9b8_10 e = .inOrder ↔ e.scope check_fdab52b8d9b8_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_fdab52b8d9b8_10.before = .yes ∧ requiredOutcome check_fdab52b8d9b8_10 e = .yes ∧
      e.secondRecorded check_fdab52b8d9b8_10.next = .yes ∧ ∃ i j, e.position check_fdab52b8d9b8_10.before = some i ∧
        e.position check_fdab52b8d9b8_10.next = some j ∧ i < j :=
  order_iff check_fdab52b8d9b8_10 e
example : tests check_fdab52b8d9b8_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十九条（节选）　代表大会会议的选举办法，由主席团提交各代表团审议后，提请大会全体会议通过。
前一环节结束后的事项时序
-/
def check_0e2a86c0d302_39 : Rule :=
  ⟨"代表大会会议的选举办法，由主席团提交各代表团审议后", .done, "，提请大会全体会议通过"⟩
theorem rule_0e2a86c0d302_39 (e : Evidence) :
    review check_0e2a86c0d302_39 e = .inOrder ↔ e.scope check_0e2a86c0d302_39.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0e2a86c0d302_39.before = .yes ∧ requiredOutcome check_0e2a86c0d302_39 e = .yes ∧
      e.secondRecorded check_0e2a86c0d302_39.next = .yes ∧ ∃ i j, e.position check_0e2a86c0d302_39.before = some i ∧
        e.position check_0e2a86c0d302_39.next = some j ∧ i < j :=
  order_iff check_0e2a86c0d302_39 e
example : tests check_0e2a86c0d302_39 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第八十五条（节选）　设区的市的人民代表大会及其常务委员会制定的法规经批准后，在该市行政区域内与批准机关制定的法规具有同等的法律效力。
经准许或通过后的事项时序
-/
def check_5801dd930fe3_85 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定的法规经批准后", .positive, "，在该市行政区域内与批准机关制定的法规具有同等的法律效力"⟩
theorem rule_5801dd930fe3_85 (e : Evidence) :
    review check_5801dd930fe3_85 e = .inOrder ↔ e.scope check_5801dd930fe3_85.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5801dd930fe3_85.before = .yes ∧ requiredOutcome check_5801dd930fe3_85 e = .yes ∧
      e.secondRecorded check_5801dd930fe3_85.next = .yes ∧ ∃ i j, e.position check_5801dd930fe3_85.before = some i ∧
        e.position check_5801dd930fe3_85.next = some j ∧ i < j :=
  order_iff check_5801dd930fe3_85 e
example : tests check_5801dd930fe3_85 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第二十九条（节选）　风景名胜区内建设工程项目的选址方案经过批准后，由批准机关向建设单位或者个人核发建设工程选址意见书。
经准许或通过后的事项时序
-/
def check_3b799e172a21_29 : Rule :=
  ⟨"风景名胜区内建设工程项目的选址方案经过批准后", .positive, "，由批准机关向建设单位或者个人核发建设工程选址意见书"⟩
theorem rule_3b799e172a21_29 (e : Evidence) :
    review check_3b799e172a21_29 e = .inOrder ↔ e.scope check_3b799e172a21_29.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3b799e172a21_29.before = .yes ∧ requiredOutcome check_3b799e172a21_29 e = .yes ∧
      e.secondRecorded check_3b799e172a21_29.next = .yes ∧ ∃ i j, e.position check_3b799e172a21_29.before = some i ∧
        e.position check_3b799e172a21_29.next = some j ∧ i < j :=
  order_iff check_3b799e172a21_29 e
example : tests check_3b799e172a21_29 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第三十一条（节选）　省人民政府水行政主管部门根据国家黄河水量分配方案和跨省支流水量分配方案，统筹考虑水资源条件、生态环境状况、节水水平、城乡发展等，制定和调整本省水量分配方案，经省人民政府批准后，依法报送备案。
经准许或通过后的事项时序
-/
def check_e0ce3311300c_31 : Rule :=
  ⟨"省人民政府水行政主管部门根据国家黄河水量分配方案和跨省支流水量分配方案，统筹考虑水资源条件、生态环境状况、节水水平、城乡发展等，制定和调整本省水量分配方案，经省人民政府批准后", .positive, "，依法报送备案"⟩
theorem rule_e0ce3311300c_31 (e : Evidence) :
    review check_e0ce3311300c_31 e = .inOrder ↔ e.scope check_e0ce3311300c_31.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e0ce3311300c_31.before = .yes ∧ requiredOutcome check_e0ce3311300c_31 e = .yes ∧
      e.secondRecorded check_e0ce3311300c_31.next = .yes ∧ ∃ i j, e.position check_e0ce3311300c_31.before = some i ∧
        e.position check_e0ce3311300c_31.next = some j ∧ i < j :=
  order_iff check_e0ce3311300c_31 e
example : tests check_e0ce3311300c_31 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

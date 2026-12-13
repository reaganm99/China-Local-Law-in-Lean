import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三十四条（节选）　地方性法规草案修改稿经各代表团审议后，由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决。
前一环节结束后的事项时序
-/
def check_d46332588422_34 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议后", .done, "，由市人民代表大会法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决"⟩
theorem rule_d46332588422_34 (e : Evidence) :
    review check_d46332588422_34 e = .inOrder ↔ e.scope check_d46332588422_34.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d46332588422_34.before = .yes ∧ requiredOutcome check_d46332588422_34 e = .yes ∧
      e.secondRecorded check_d46332588422_34.next = .yes ∧ ∃ i j, e.position check_d46332588422_34.before = some i ∧
        e.position check_d46332588422_34.next = some j ∧ i < j :=
  order_iff check_d46332588422_34 e
example : tests check_d46332588422_34 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第十七条（节选）　市城乡规划主管部门根据城市总体规划的要求，组织编制城市的控制性详细规划，经市人民政府批准后，报市人民代表大会常务委员会和自治区人民政府备案。
经准许或通过后的事项时序
-/
def check_4bcc27febdad_17 : Rule :=
  ⟨"市城乡规划主管部门根据城市总体规划的要求，组织编制城市的控制性详细规划，经市人民政府批准后", .positive, "，报市人民代表大会常务委员会和自治区人民政府备案"⟩
theorem rule_4bcc27febdad_17 (e : Evidence) :
    review check_4bcc27febdad_17 e = .inOrder ↔ e.scope check_4bcc27febdad_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4bcc27febdad_17.before = .yes ∧ requiredOutcome check_4bcc27febdad_17 e = .yes ∧
      e.secondRecorded check_4bcc27febdad_17.next = .yes ∧ ∃ i j, e.position check_4bcc27febdad_17.before = some i ∧
        e.position check_4bcc27febdad_17.next = some j ∧ i < j :=
  order_iff check_4bcc27febdad_17 e
example : tests check_4bcc27febdad_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第十一条（节选）　昆都仑区、青山区、东河区、九原区、稀土高新技术产业开发区、白云鄂博矿区、石拐区喜桂图新区、土默特右旗萨拉齐镇、达尔罕茂明安联合旗百灵庙镇、固阳县金山镇，以及经依法批准设立的各类独立开发区（工业园区）的开发边界，由市人民政府自然资源主管部门组织划定，由市人民政府审定、提请市人大常委会审议后，依法纳入国土空间总体规划。
前一环节结束后的事项时序
-/
def check_6b6085fcc2d8_11 : Rule :=
  ⟨"昆都仑区、青山区、东河区、九原区、稀土高新技术产业开发区、白云鄂博矿区、石拐区喜桂图新区、土默特右旗萨拉齐镇、达尔罕茂明安联合旗百灵庙镇、固阳县金山镇，以及经依法批准设立的各类独立开发区（工业园区）的开发边界，由市人民政府自然资源主管部门组织划定，由市人民政府审定、提请市人大常委会审议后", .done, "，依法纳入国土空间总体规划"⟩
theorem rule_6b6085fcc2d8_11 (e : Evidence) :
    review check_6b6085fcc2d8_11 e = .inOrder ↔ e.scope check_6b6085fcc2d8_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6b6085fcc2d8_11.before = .yes ∧ requiredOutcome check_6b6085fcc2d8_11 e = .yes ∧
      e.secondRecorded check_6b6085fcc2d8_11.next = .yes ∧ ∃ i j, e.position check_6b6085fcc2d8_11.before = some i ∧
        e.position check_6b6085fcc2d8_11.next = some j ∧ i < j :=
  order_iff check_6b6085fcc2d8_11 e
set_option maxRecDepth 4096 in
example : tests check_6b6085fcc2d8_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

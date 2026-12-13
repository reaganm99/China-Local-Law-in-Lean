import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第六条（节选）　省人大专门委员会、常务委员会工作机构提出举行听证会的，由主任会议同意后组织实施。
经准许或通过后的事项时序
-/
def check_a407cbedce81_6 : Rule :=
  ⟨"省人大专门委员会、常务委员会工作机构提出举行听证会的，由主任会议同意后", .positive, "组织实施"⟩
theorem rule_a407cbedce81_6 (e : Evidence) :
    review check_a407cbedce81_6 e = .inOrder ↔ e.scope check_a407cbedce81_6.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a407cbedce81_6.before = .yes ∧ requiredOutcome check_a407cbedce81_6 e = .yes ∧
      e.secondRecorded check_a407cbedce81_6.next = .yes ∧ ∃ i j, e.position check_a407cbedce81_6.before = some i ∧
        e.position check_a407cbedce81_6.next = some j ∧ i < j :=
  order_iff check_a407cbedce81_6 e
example : tests check_a407cbedce81_6 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第十一条（节选）　房地产开发项目竣工，依照国务院《建设工程质量管理条例》等法律法规的规定验收合格后，方可交付使用。
经准许或通过后的事项时序
-/
def check_bd49e22160c2_11 : Rule :=
  ⟨"房地产开发项目竣工，依照国务院《建设工程质量管理条例》等法律法规的规定验收合格后", .positive, "，方可交付使用"⟩
theorem rule_bd49e22160c2_11 (e : Evidence) :
    review check_bd49e22160c2_11 e = .inOrder ↔ e.scope check_bd49e22160c2_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_bd49e22160c2_11.before = .yes ∧ requiredOutcome check_bd49e22160c2_11 e = .yes ∧
      e.secondRecorded check_bd49e22160c2_11.next = .yes ∧ ∃ i j, e.position check_bd49e22160c2_11.before = some i ∧
        e.position check_bd49e22160c2_11.next = some j ∧ i < j :=
  order_iff check_bd49e22160c2_11 e
example : tests check_bd49e22160c2_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第八条（节选）　乡镇设立广播电视站，应当经县级以上广播电视行政部门审核同意后，报省广播电视行政部门审批。
经准许或通过后的事项时序
-/
def check_f2d1f22e0c42_8 : Rule :=
  ⟨"乡镇设立广播电视站，应当经县级以上广播电视行政部门审核同意后", .positive, "，报省广播电视行政部门审批"⟩
theorem rule_f2d1f22e0c42_8 (e : Evidence) :
    review check_f2d1f22e0c42_8 e = .inOrder ↔ e.scope check_f2d1f22e0c42_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f2d1f22e0c42_8.before = .yes ∧ requiredOutcome check_f2d1f22e0c42_8 e = .yes ∧
      e.secondRecorded check_f2d1f22e0c42_8.next = .yes ∧ ∃ i j, e.position check_f2d1f22e0c42_8.before = some i ∧
        e.position check_f2d1f22e0c42_8.next = some j ∧ i < j :=
  order_iff check_f2d1f22e0c42_8 e
example : tests check_f2d1f22e0c42_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十七条（节选）　市（州）、县（市、区）人民政府可以对本行政区域内地下埋藏、水下遗存的文物分布较为集中，需要整体保护的区域进行勘查，提出地下文物埋藏区、水下文物保护区划定方案，经省人民政府文物行政部门审核后，报省人民政府确定公布实施，并实行动态调整。
前一环节结束后的事项时序
-/
def check_a7cee6142817_17 : Rule :=
  ⟨"市（州）、县（市、区）人民政府可以对本行政区域内地下埋藏、水下遗存的文物分布较为集中，需要整体保护的区域进行勘查，提出地下文物埋藏区、水下文物保护区划定方案，经省人民政府文物行政部门审核后", .done, "，报省人民政府确定公布实施，并实行动态调整"⟩
theorem rule_a7cee6142817_17 (e : Evidence) :
    review check_a7cee6142817_17 e = .inOrder ↔ e.scope check_a7cee6142817_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a7cee6142817_17.before = .yes ∧ requiredOutcome check_a7cee6142817_17 e = .yes ∧
      e.secondRecorded check_a7cee6142817_17.next = .yes ∧ ∃ i j, e.position check_a7cee6142817_17.before = some i ∧
        e.position check_a7cee6142817_17.next = some j ∧ i < j :=
  order_iff check_a7cee6142817_17 e
set_option maxRecDepth 4096 in
example : tests check_a7cee6142817_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

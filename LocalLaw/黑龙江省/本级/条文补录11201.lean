import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第五条（节选）　安排公民旁听的省人大常委会会议，在省人大常委会主任会议确定后，通过省级新闻媒体向社会发布公告，公布会议举行的时间、地点、主要议题、旁听人数和接受旁听申请的方式。
前一环节结束后的事项时序
-/
def check_1dfa7aa0849b_5 : Rule :=
  ⟨"安排公民旁听的省人大常委会会议，在省人大常委会主任会议确定后", .done, "，通过省级新闻媒体向社会发布公告，公布会议举行的时间、地点、主要议题、旁听人数和接受旁听申请的方式"⟩
theorem rule_1dfa7aa0849b_5 (e : Evidence) :
    review check_1dfa7aa0849b_5 e = .inOrder ↔ e.scope check_1dfa7aa0849b_5.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1dfa7aa0849b_5.before = .yes ∧ requiredOutcome check_1dfa7aa0849b_5 e = .yes ∧
      e.secondRecorded check_1dfa7aa0849b_5.next = .yes ∧ ∃ i j, e.position check_1dfa7aa0849b_5.before = some i ∧
        e.position check_1dfa7aa0849b_5.next = some j ∧ i < j :=
  order_iff check_1dfa7aa0849b_5 e
example : tests check_1dfa7aa0849b_5 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第十七条（节选）　开发项目竣工，经验收合格后，方可交付使用。
经准许或通过后的事项时序
-/
def check_cd1a5c8936f2_17 : Rule :=
  ⟨"开发项目竣工，经验收合格后", .positive, "，方可交付使用"⟩
theorem rule_cd1a5c8936f2_17 (e : Evidence) :
    review check_cd1a5c8936f2_17 e = .inOrder ↔ e.scope check_cd1a5c8936f2_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_cd1a5c8936f2_17.before = .yes ∧ requiredOutcome check_cd1a5c8936f2_17 e = .yes ∧
      e.secondRecorded check_cd1a5c8936f2_17.next = .yes ∧ ∃ i j, e.position check_cd1a5c8936f2_17.before = some i ∧
        e.position check_cd1a5c8936f2_17.next = some j ∧ i < j :=
  order_iff check_cd1a5c8936f2_17 e
example : tests check_cd1a5c8936f2_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十九条（节选）　承租人进行对公有房产有腐蚀、损坏作用的生产时，应装设保护设施，经产权单位审查同意后，方可使用。
经准许或通过后的事项时序
-/
def check_3cb78e362f64_19 : Rule :=
  ⟨"承租人进行对公有房产有腐蚀、损坏作用的生产时，应装设保护设施，经产权单位审查同意后", .positive, "，方可使用"⟩
theorem rule_3cb78e362f64_19 (e : Evidence) :
    review check_3cb78e362f64_19 e = .inOrder ↔ e.scope check_3cb78e362f64_19.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3cb78e362f64_19.before = .yes ∧ requiredOutcome check_3cb78e362f64_19 e = .yes ∧
      e.secondRecorded check_3cb78e362f64_19.next = .yes ∧ ∃ i j, e.position check_3cb78e362f64_19.before = some i ∧
        e.position check_3cb78e362f64_19.next = some j ∧ i < j :=
  order_iff check_3cb78e362f64_19 e
example : tests check_3cb78e362f64_19 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第四十五条（节选）　省建设委员会可根据本条例规定，制订实施细则，经省人民政府批准后实施。
经准许或通过后的事项时序
-/
def check_3cb78e362f64_45 : Rule :=
  ⟨"省建设委员会可根据本条例规定，制订实施细则，经省人民政府批准后", .positive, "实施"⟩
theorem rule_3cb78e362f64_45 (e : Evidence) :
    review check_3cb78e362f64_45 e = .inOrder ↔ e.scope check_3cb78e362f64_45.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3cb78e362f64_45.before = .yes ∧ requiredOutcome check_3cb78e362f64_45 e = .yes ∧
      e.secondRecorded check_3cb78e362f64_45.next = .yes ∧ ∃ i j, e.position check_3cb78e362f64_45.before = some i ∧
        e.position check_3cb78e362f64_45.next = some j ∧ i < j :=
  order_iff check_3cb78e362f64_45 e
example : tests check_3cb78e362f64_45 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第四十五条（节选）　市、县级人民政府对本省设定的行政许可，根据经济和社会发展情况，认为可以停止实施的，依法报设定机关批准后在本行政区域内停止实施。
经准许或通过后的事项时序
-/
def check_5c0b07f7e66c_45 : Rule :=
  ⟨"市、县级人民政府对本省设定的行政许可，根据经济和社会发展情况，认为可以停止实施的，依法报设定机关批准后", .positive, "在本行政区域内停止实施"⟩
theorem rule_5c0b07f7e66c_45 (e : Evidence) :
    review check_5c0b07f7e66c_45 e = .inOrder ↔ e.scope check_5c0b07f7e66c_45.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5c0b07f7e66c_45.before = .yes ∧ requiredOutcome check_5c0b07f7e66c_45 e = .yes ∧
      e.secondRecorded check_5c0b07f7e66c_45.next = .yes ∧ ∃ i j, e.position check_5c0b07f7e66c_45.before = some i ∧
        e.position check_5c0b07f7e66c_45.next = some j ∧ i < j :=
  order_iff check_5c0b07f7e66c_45 e
example : tests check_5c0b07f7e66c_45 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

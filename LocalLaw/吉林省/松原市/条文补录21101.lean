import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第十一条（节选）　农村派出所交管勤务室，协助公路交警中队负责本辖区统计机动车及驾驶人基础信息、排查道路安全隐患、交通安全宣传教育等工作职责，维护交通事故现场秩序。
地方治理明确措施的记录
-/
def check_76077ec60450_11 : Rule :=
  ⟨"农村派出所交管勤务室，协助公路交警中队负责本辖区统计机动车及驾驶人基础信息、排查道路安全隐患、交通安全宣传教育等工作职责，", ["维护"], "交通事故现场秩序"⟩
theorem rule_76077ec60450_11 (e : Evidence) (f : String → Fact) :
    ((review check_76077ec60450_11 e).1 = .recorded ↔
      check_76077ec60450_11.verbs ≠ [] ∧ e.scope check_76077ec60450_11.context = .yes ∧
      e.sameSubject check_76077ec60450_11.subject = .yes ∧
      ∀ v ∈ check_76077ec60450_11.verbs, e.measure v check_76077ec60450_11.subject = .yes) ∧
    review check_76077ec60450_11 {e with outcome := f} = ((review check_76077ec60450_11 e).1, f check_76077ec60450_11.subject) :=
  ⟨recorded_iff check_76077ec60450_11 e, outcome_independent check_76077ec60450_11 e f⟩
example : tests check_76077ec60450_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第五条（节选）　负责管理犬留置所，收容禁养犬、无证犬，建立养犬管理服务信息综合系统等。
地方治理明确措施的记录
-/
def check_3a41ff4b21d5_5 : Rule :=
  ⟨"负责管理犬留置所，收容禁养犬、无证犬，", ["建立"], "养犬管理服务信息综合系统等"⟩
theorem rule_3a41ff4b21d5_5 (e : Evidence) (f : String → Fact) :
    ((review check_3a41ff4b21d5_5 e).1 = .recorded ↔
      check_3a41ff4b21d5_5.verbs ≠ [] ∧ e.scope check_3a41ff4b21d5_5.context = .yes ∧
      e.sameSubject check_3a41ff4b21d5_5.subject = .yes ∧
      ∀ v ∈ check_3a41ff4b21d5_5.verbs, e.measure v check_3a41ff4b21d5_5.subject = .yes) ∧
    review check_3a41ff4b21d5_5 {e with outcome := f} = ((review check_3a41ff4b21d5_5 e).1, f check_3a41ff4b21d5_5.subject) :=
  ⟨recorded_iff check_3a41ff4b21d5_5 e, outcome_independent check_3a41ff4b21d5_5 e f⟩
example : tests check_3a41ff4b21d5_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文节选
第六条（节选）　互联网新闻信息服务单位和政务新媒体主办单位要严格执行内容发布审核制度，严把政治关、法律关、政策关、保密关、文字关，避免出现重大刊发事故，造成恶劣社会影响。
地方治理明确措施的记录
-/
def check_9cefe34b2d1a_6 : Rule :=
  ⟨"互联网新闻信息服务单位和政务新媒体主办单位要严格", ["执行"], "内容发布审核制度"⟩
theorem rule_9cefe34b2d1a_6 (e : Evidence) (f : String → Fact) :
    ((review check_9cefe34b2d1a_6 e).1 = .recorded ↔
      check_9cefe34b2d1a_6.verbs ≠ [] ∧ e.scope check_9cefe34b2d1a_6.context = .yes ∧
      e.sameSubject check_9cefe34b2d1a_6.subject = .yes ∧
      ∀ v ∈ check_9cefe34b2d1a_6.verbs, e.measure v check_9cefe34b2d1a_6.subject = .yes) ∧
    review check_9cefe34b2d1a_6 {e with outcome := f} = ((review check_9cefe34b2d1a_6 e).1, f check_9cefe34b2d1a_6.subject) :=
  ⟨recorded_iff check_9cefe34b2d1a_6 e, outcome_independent check_9cefe34b2d1a_6 e f⟩
example : tests check_9cefe34b2d1a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

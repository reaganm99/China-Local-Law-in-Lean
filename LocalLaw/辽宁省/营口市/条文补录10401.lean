import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第十一条（节选）　本市推进人才集聚先行区建设，破解制约人才工作体制机制障碍，创新人才服务管理体制机制。
工作措施与目标分列核对
-/
def check_cb17a89e187d_11 : Rule :=
  ⟨"本市", ["推进"], "人才集聚先行区建设，破解制约人才工作体制机制障碍，创新人才服务管理体制机制"⟩
theorem rule_cb17a89e187d_11 (e : Evidence) (f : String → Fact) :
    ((review check_cb17a89e187d_11 e).1 = .recorded ↔
      check_cb17a89e187d_11.verbs ≠ [] ∧ e.scope check_cb17a89e187d_11.context = .yes ∧
      e.sameSubject check_cb17a89e187d_11.subject = .yes ∧
      ∀ v ∈ check_cb17a89e187d_11.verbs, e.measure v check_cb17a89e187d_11.subject = .yes) ∧
    review check_cb17a89e187d_11 {e with outcome := f} = ((review check_cb17a89e187d_11 e).1, f check_cb17a89e187d_11.subject) :=
  ⟨recorded_iff check_cb17a89e187d_11 e, outcome_independent check_cb17a89e187d_11 e f⟩
example : tests check_cb17a89e187d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十六条（节选）　鼓励和支持公民参加志愿服务活动，鼓励和支持国家机关、企事业单位、人民团体、社会组织为开展志愿服务提供场所和便利条件，设立爱心服务点，为环卫工人和其他户外工作者等需要帮助的人员提供饮用水、加热饭菜、休憩如厕等便利服务。
两项措施逐项核对
-/
def check_1af973c245bb_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民参加志愿服务活动，鼓励和支持国家机关、企事业单位、人民团体、社会组织为开展志愿服务提供场所和便利条件，设立爱心服务点，为环卫工人和其他户外工作者等需要帮助的人员提供饮用水、加热饭菜、休憩如厕等便利服务"⟩
theorem rule_1af973c245bb_26 (e : Evidence) (f : String → Fact) :
    ((review check_1af973c245bb_26 e).1 = .recorded ↔
      check_1af973c245bb_26.verbs ≠ [] ∧ e.scope check_1af973c245bb_26.context = .yes ∧
      e.sameSubject check_1af973c245bb_26.subject = .yes ∧
      ∀ v ∈ check_1af973c245bb_26.verbs, e.measure v check_1af973c245bb_26.subject = .yes) ∧
    review check_1af973c245bb_26 {e with outcome := f} = ((review check_1af973c245bb_26 e).1, f check_1af973c245bb_26.subject) :=
  ⟨recorded_iff check_1af973c245bb_26 e, outcome_independent check_1af973c245bb_26 e f⟩
example : tests check_1af973c245bb_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五十条（节选）　建立政府统筹组织、社区具体实施、居民全程参与的工作机制。
工作措施与目标分列核对
-/
def check_c3e7ee6c0924_50 : Rule :=
  ⟨"建立政府", ["统筹"], "组织、社区具体实施、居民全程参与的工作机制"⟩
theorem rule_c3e7ee6c0924_50 (e : Evidence) (f : String → Fact) :
    ((review check_c3e7ee6c0924_50 e).1 = .recorded ↔
      check_c3e7ee6c0924_50.verbs ≠ [] ∧ e.scope check_c3e7ee6c0924_50.context = .yes ∧
      e.sameSubject check_c3e7ee6c0924_50.subject = .yes ∧
      ∀ v ∈ check_c3e7ee6c0924_50.verbs, e.measure v check_c3e7ee6c0924_50.subject = .yes) ∧
    review check_c3e7ee6c0924_50 {e with outcome := f} = ((review check_c3e7ee6c0924_50 e).1, f check_c3e7ee6c0924_50.subject) :=
  ⟨recorded_iff check_c3e7ee6c0924_50 e, outcome_independent check_c3e7ee6c0924_50 e f⟩
example : tests check_c3e7ee6c0924_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第九条（节选）　市、县（市）区人民政府建立本级非物质文化遗产代表性项目名录，将本行政区域内体现中华民族优秀传统文化，具有重大历史、文学、艺术、科学价值的非物质文化遗产列入名录予以保护。
工作措施与目标分列核对
-/
def check_343f08b9059a_9 : Rule :=
  ⟨"市、县（市）区人民政府", ["建立"], "本级非物质文化遗产代表性项目名录，将本行政区域内体现中华民族优秀传统文化，具有重大历史、文学、艺术、科学价值的非物质文化遗产列入名录予以保护"⟩
theorem rule_343f08b9059a_9 (e : Evidence) (f : String → Fact) :
    ((review check_343f08b9059a_9 e).1 = .recorded ↔
      check_343f08b9059a_9.verbs ≠ [] ∧ e.scope check_343f08b9059a_9.context = .yes ∧
      e.sameSubject check_343f08b9059a_9.subject = .yes ∧
      ∀ v ∈ check_343f08b9059a_9.verbs, e.measure v check_343f08b9059a_9.subject = .yes) ∧
    review check_343f08b9059a_9 {e with outcome := f} = ((review check_343f08b9059a_9 e).1, f check_343f08b9059a_9.subject) :=
  ⟨recorded_iff check_343f08b9059a_9 e, outcome_independent check_343f08b9059a_9 e f⟩
example : tests check_343f08b9059a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

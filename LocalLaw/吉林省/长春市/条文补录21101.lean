import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第五条（节选）　市人民政府设立的专利专项资金，用于资助专利申请，支持专利实施，奖励在本行政区域内实施的重大发明专利等事项。
鼓励和支持措施的记录
-/
def check_d78400280e99_5 : Rule :=
  ⟨"市人民政府设立的专利专项资金，用于资助专利申请，", ["支持"], "专利实施"⟩
theorem rule_d78400280e99_5 (e : Evidence) (f : String → Fact) :
    ((review check_d78400280e99_5 e).1 = .recorded ↔
      check_d78400280e99_5.verbs ≠ [] ∧ e.scope check_d78400280e99_5.context = .yes ∧
      e.sameSubject check_d78400280e99_5.subject = .yes ∧
      ∀ v ∈ check_d78400280e99_5.verbs, e.measure v check_d78400280e99_5.subject = .yes) ∧
    review check_d78400280e99_5 {e with outcome := f} = ((review check_d78400280e99_5 e).1, f check_d78400280e99_5.subject) :=
  ⟨recorded_iff check_d78400280e99_5 e, outcome_independent check_d78400280e99_5 e f⟩
example : tests check_d78400280e99_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第三条（节选）　专门委员会会议讨论、研究问题，实行民主集中制原则，充分发扬民主，集体行使职权。
地方治理明确措施的记录
-/
def check_0aaffe2a5415_3 : Rule :=
  ⟨"专门委员会会议讨论、研究问题，", ["实行"], "民主集中制原则"⟩
theorem rule_0aaffe2a5415_3 (e : Evidence) (f : String → Fact) :
    ((review check_0aaffe2a5415_3 e).1 = .recorded ↔
      check_0aaffe2a5415_3.verbs ≠ [] ∧ e.scope check_0aaffe2a5415_3.context = .yes ∧
      e.sameSubject check_0aaffe2a5415_3.subject = .yes ∧
      ∀ v ∈ check_0aaffe2a5415_3.verbs, e.measure v check_0aaffe2a5415_3.subject = .yes) ∧
    review check_0aaffe2a5415_3 {e with outcome := f} = ((review check_0aaffe2a5415_3 e).1, f check_0aaffe2a5415_3.subject) :=
  ⟨recorded_iff check_0aaffe2a5415_3 e, outcome_independent check_0aaffe2a5415_3 e f⟩
example : tests check_0aaffe2a5415_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第五条（节选）　负责管理犬留置所，建立养犬管理服务信息综合系统等。
地方治理明确措施的记录
-/
def check_f608e370159b_5 : Rule :=
  ⟨"负责管理犬留置所，", ["建立"], "养犬管理服务信息综合系统等"⟩
theorem rule_f608e370159b_5 (e : Evidence) (f : String → Fact) :
    ((review check_f608e370159b_5 e).1 = .recorded ↔
      check_f608e370159b_5.verbs ≠ [] ∧ e.scope check_f608e370159b_5.context = .yes ∧
      e.sameSubject check_f608e370159b_5.subject = .yes ∧
      ∀ v ∈ check_f608e370159b_5.verbs, e.measure v check_f608e370159b_5.subject = .yes) ∧
    review check_f608e370159b_5 {e with outcome := f} = ((review check_f608e370159b_5 e).1, f check_f608e370159b_5.subject) :=
  ⟨recorded_iff check_f608e370159b_5 e, outcome_independent check_f608e370159b_5 e f⟩
example : tests check_f608e370159b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十条（节选）　加强与周边其他城市在气象灾害防御领域的交流协作，促进信息共享、应急资源合作、重大应急策略和措施联动，建立气象灾害影响地区联合预防工作机制。
地方治理明确措施的记录
-/
def check_496f77c7568f_10 : Rule :=
  ⟨"加强与周边其他城市在气象灾害防御领域的交流协作，促进信息共享、应急资源合作、重大应急策略和措施联动，", ["建立"], "气象灾害影响地区联合预防工作机制"⟩
theorem rule_496f77c7568f_10 (e : Evidence) (f : String → Fact) :
    ((review check_496f77c7568f_10 e).1 = .recorded ↔
      check_496f77c7568f_10.verbs ≠ [] ∧ e.scope check_496f77c7568f_10.context = .yes ∧
      e.sameSubject check_496f77c7568f_10.subject = .yes ∧
      ∀ v ∈ check_496f77c7568f_10.verbs, e.measure v check_496f77c7568f_10.subject = .yes) ∧
    review check_496f77c7568f_10 {e with outcome := f} = ((review check_496f77c7568f_10 e).1, f check_496f77c7568f_10.subject) :=
  ⟨recorded_iff check_496f77c7568f_10 e, outcome_independent check_496f77c7568f_10 e f⟩
example : tests check_496f77c7568f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第四条（节选）　本市设立科技创新委员会，统筹协调科技创新活动过程中的重大问题，负责组织编制战略规划、研究制定政策措施、协调推进重大事项、评估督查重点工作、开展政策绩效评价等。
地方治理明确措施的记录
-/
def check_61cff7ee9619_4 : Rule :=
  ⟨"本市", ["设立"], "科技创新委员会"⟩
theorem rule_61cff7ee9619_4 (e : Evidence) (f : String → Fact) :
    ((review check_61cff7ee9619_4 e).1 = .recorded ↔
      check_61cff7ee9619_4.verbs ≠ [] ∧ e.scope check_61cff7ee9619_4.context = .yes ∧
      e.sameSubject check_61cff7ee9619_4.subject = .yes ∧
      ∀ v ∈ check_61cff7ee9619_4.verbs, e.measure v check_61cff7ee9619_4.subject = .yes) ∧
    review check_61cff7ee9619_4 {e with outcome := f} = ((review check_61cff7ee9619_4 e).1, f check_61cff7ee9619_4.subject) :=
  ⟨recorded_iff check_61cff7ee9619_4 e, outcome_independent check_61cff7ee9619_4 e f⟩
example : tests check_61cff7ee9619_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第三条（节选）　汽开区是经国务院批准设立的国家级开发区，实行市人民政府与中国第一汽车集团公司共建体制。
地方治理明确措施的记录
-/
def check_9a4f77c01dfc_3 : Rule :=
  ⟨"汽开区是经国务院批准设立的国家级开发区，", ["实行"], "市人民政府与中国第一汽车集团公司共建体制"⟩
theorem rule_9a4f77c01dfc_3 (e : Evidence) (f : String → Fact) :
    ((review check_9a4f77c01dfc_3 e).1 = .recorded ↔
      check_9a4f77c01dfc_3.verbs ≠ [] ∧ e.scope check_9a4f77c01dfc_3.context = .yes ∧
      e.sameSubject check_9a4f77c01dfc_3.subject = .yes ∧
      ∀ v ∈ check_9a4f77c01dfc_3.verbs, e.measure v check_9a4f77c01dfc_3.subject = .yes) ∧
    review check_9a4f77c01dfc_3 {e with outcome := f} = ((review check_9a4f77c01dfc_3 e).1, f check_9a4f77c01dfc_3.subject) :=
  ⟨recorded_iff check_9a4f77c01dfc_3 e, outcome_independent check_9a4f77c01dfc_3 e f⟩
example : tests check_9a4f77c01dfc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

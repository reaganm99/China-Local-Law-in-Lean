import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第七条（节选）　鼓励在城市环境建设、室内作业、特殊工况等领域优先推广使用新能源工程机械。
工作措施与目标分列核对
-/
def check_7b42d3e9c05b_7 : Rule :=
  ⟨"", ["鼓励"], "在城市环境建设、室内作业、特殊工况等领域优先推广使用新能源工程机械"⟩
theorem rule_7b42d3e9c05b_7 (e : Evidence) (f : String → Fact) :
    ((review check_7b42d3e9c05b_7 e).1 = .recorded ↔
      check_7b42d3e9c05b_7.verbs ≠ [] ∧ e.scope check_7b42d3e9c05b_7.context = .yes ∧
      e.sameSubject check_7b42d3e9c05b_7.subject = .yes ∧
      ∀ v ∈ check_7b42d3e9c05b_7.verbs, e.measure v check_7b42d3e9c05b_7.subject = .yes) ∧
    review check_7b42d3e9c05b_7 {e with outcome := f} = ((review check_7b42d3e9c05b_7 e).1, f check_7b42d3e9c05b_7.subject) :=
  ⟨recorded_iff check_7b42d3e9c05b_7 e, outcome_independent check_7b42d3e9c05b_7 e f⟩
example : tests check_7b42d3e9c05b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第六条（节选）　鼓励和支持地下管线智能化管理的研究，鼓励新技术、新材料在地下管线设计、建设及管理领域的推广应用。
两项措施逐项核对
-/
def check_526bc4b7236d_6 : Rule :=
  ⟨"", ["鼓励", "支持"], "地下管线智能化管理的研究，鼓励新技术、新材料在地下管线设计、建设及管理领域的推广应用"⟩
theorem rule_526bc4b7236d_6 (e : Evidence) (f : String → Fact) :
    ((review check_526bc4b7236d_6 e).1 = .recorded ↔
      check_526bc4b7236d_6.verbs ≠ [] ∧ e.scope check_526bc4b7236d_6.context = .yes ∧
      e.sameSubject check_526bc4b7236d_6.subject = .yes ∧
      ∀ v ∈ check_526bc4b7236d_6.verbs, e.measure v check_526bc4b7236d_6.subject = .yes) ∧
    review check_526bc4b7236d_6 {e with outcome := f} = ((review check_526bc4b7236d_6 e).1, f check_526bc4b7236d_6.subject) :=
  ⟨recorded_iff check_526bc4b7236d_6 e, outcome_independent check_526bc4b7236d_6 e f⟩
example : tests check_526bc4b7236d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第八条（节选）　鼓励物业服务企业、老年人组织、慈善组织、志愿服务组织和有关用人单位等以各种形式参与或者支持居家养老服务工作。
工作措施与目标分列核对
-/
def check_74641ee329ee_8 : Rule :=
  ⟨"", ["鼓励"], "物业服务企业、老年人组织、慈善组织、志愿服务组织和有关用人单位等以各种形式参与或者支持居家养老服务工作"⟩
theorem rule_74641ee329ee_8 (e : Evidence) (f : String → Fact) :
    ((review check_74641ee329ee_8 e).1 = .recorded ↔
      check_74641ee329ee_8.verbs ≠ [] ∧ e.scope check_74641ee329ee_8.context = .yes ∧
      e.sameSubject check_74641ee329ee_8.subject = .yes ∧
      ∀ v ∈ check_74641ee329ee_8.verbs, e.measure v check_74641ee329ee_8.subject = .yes) ∧
    review check_74641ee329ee_8 {e with outcome := f} = ((review check_74641ee329ee_8 e).1, f check_74641ee329ee_8.subject) :=
  ⟨recorded_iff check_74641ee329ee_8 e, outcome_independent check_74641ee329ee_8 e f⟩
example : tests check_74641ee329ee_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第三十六条（节选）　倡导邻里互助养老，鼓励低龄、健康老年人等参与养老志愿服务。
工作措施与目标分列核对
-/
def check_74641ee329ee_36 : Rule :=
  ⟨"", ["倡导"], "邻里互助养老，鼓励低龄、健康老年人等参与养老志愿服务"⟩
theorem rule_74641ee329ee_36 (e : Evidence) (f : String → Fact) :
    ((review check_74641ee329ee_36 e).1 = .recorded ↔
      check_74641ee329ee_36.verbs ≠ [] ∧ e.scope check_74641ee329ee_36.context = .yes ∧
      e.sameSubject check_74641ee329ee_36.subject = .yes ∧
      ∀ v ∈ check_74641ee329ee_36.verbs, e.measure v check_74641ee329ee_36.subject = .yes) ∧
    review check_74641ee329ee_36 {e with outcome := f} = ((review check_74641ee329ee_36 e).1, f check_74641ee329ee_36.subject) :=
  ⟨recorded_iff check_74641ee329ee_36 e, outcome_independent check_74641ee329ee_36 e f⟩
example : tests check_74641ee329ee_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第二十一条（节选）　鼓励公民根据自身能力向有需要的人，及时提供帮扶、救助。
工作措施与目标分列核对
-/
def check_e183ce488332_21 : Rule :=
  ⟨"", ["鼓励"], "公民根据自身能力向有需要的人，及时提供帮扶、救助"⟩
theorem rule_e183ce488332_21 (e : Evidence) (f : String → Fact) :
    ((review check_e183ce488332_21 e).1 = .recorded ↔
      check_e183ce488332_21.verbs ≠ [] ∧ e.scope check_e183ce488332_21.context = .yes ∧
      e.sameSubject check_e183ce488332_21.subject = .yes ∧
      ∀ v ∈ check_e183ce488332_21.verbs, e.measure v check_e183ce488332_21.subject = .yes) ∧
    review check_e183ce488332_21 {e with outcome := f} = ((review check_e183ce488332_21 e).1, f check_e183ce488332_21.subject) :=
  ⟨recorded_iff check_e183ce488332_21 e, outcome_independent check_e183ce488332_21 e f⟩
example : tests check_e183ce488332_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

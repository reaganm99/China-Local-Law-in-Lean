import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十三条（节选）　鼓励和支持社会各界注重人文关怀，关注个人心理健康，加强心理压力疏导。
同一事项的两项地方行动记录
-/
def check_5a029a726531_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会各界注重人文关怀，关注个人心理健康，加强心理压力疏导"⟩
theorem rule_5a029a726531_33 (e : Evidence) (f : String → Fact) :
    ((review check_5a029a726531_33 e).1 = .recorded ↔
      check_5a029a726531_33.verbs ≠ [] ∧ e.scope check_5a029a726531_33.context = .yes ∧
      e.sameSubject check_5a029a726531_33.subject = .yes ∧
      ∀ v ∈ check_5a029a726531_33.verbs, e.measure v check_5a029a726531_33.subject = .yes) ∧
    review check_5a029a726531_33 {e with outcome := f} = ((review check_5a029a726531_33 e).1, f check_5a029a726531_33.subject) :=
  ⟨recorded_iff check_5a029a726531_33 e, outcome_independent check_5a029a726531_33 e f⟩
example : tests check_5a029a726531_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第十六条（节选）　加强湿地保护，开展湿地生态系统服务功能价值评估，落实湿地封育措施，恢复湿地植被，保持湿地自然特征，防止湿地功能退化。
地方行动与政策成效分开记录
-/
def check_c55f873407d4_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "湿地保护，开展湿地生态系统服务功能价值评估，落实湿地封育措施，恢复湿地植被，保持湿地自然特征，防止湿地功能退化"⟩
theorem rule_c55f873407d4_16 (e : Evidence) (f : String → Fact) :
    ((review check_c55f873407d4_16 e).1 = .recorded ↔
      check_c55f873407d4_16.verbs ≠ [] ∧ e.scope check_c55f873407d4_16.context = .yes ∧
      e.sameSubject check_c55f873407d4_16.subject = .yes ∧
      ∀ v ∈ check_c55f873407d4_16.verbs, e.measure v check_c55f873407d4_16.subject = .yes) ∧
    review check_c55f873407d4_16 {e with outcome := f} = ((review check_c55f873407d4_16 e).1, f check_c55f873407d4_16.subject) :=
  ⟨recorded_iff check_c55f873407d4_16 e, outcome_independent check_c55f873407d4_16 e f⟩
example : tests check_c55f873407d4_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第二十七条（节选）　推行资源循环型生产模式，积极促进清洁生产和工业废弃物的资源综合利用，加快再生资源回收体系建设，鼓励和支持企业采用先进技术、工艺和设备，对生产过程中产生的废料、废水、废气、余热、余压进行再利用。
地方行动与政策成效分开记录
-/
def check_c55f873407d4_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "资源循环型生产模式，积极促进清洁生产和工业废弃物的资源综合利用，加快再生资源回收体系建设，鼓励和支持企业采用先进技术、工艺和设备，对生产过程中产生的废料、废水、废气、余热、余压进行再利用"⟩
theorem rule_c55f873407d4_27 (e : Evidence) (f : String → Fact) :
    ((review check_c55f873407d4_27 e).1 = .recorded ↔
      check_c55f873407d4_27.verbs ≠ [] ∧ e.scope check_c55f873407d4_27.context = .yes ∧
      e.sameSubject check_c55f873407d4_27.subject = .yes ∧
      ∀ v ∈ check_c55f873407d4_27.verbs, e.measure v check_c55f873407d4_27.subject = .yes) ∧
    review check_c55f873407d4_27 {e with outcome := f} = ((review check_c55f873407d4_27 e).1, f check_c55f873407d4_27.subject) :=
  ⟨recorded_iff check_c55f873407d4_27 e, outcome_independent check_c55f873407d4_27 e f⟩
example : tests check_c55f873407d4_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

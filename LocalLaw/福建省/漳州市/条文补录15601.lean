import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第十七条（节选）　机关、团体以及企事业单位落实市容和环境卫生“门前三包”责任区管理情况作为创建文明单位的重要考评内容。
地方行动与政策成效分开记录
-/
def check_9f76b7a09ac8_17 : Rule :=
  ⟨"机关、团体以及企事业单位", ["落实"], "市容和环境卫生“门前三包”责任区管理情况作为创建文明单位的重要考评内容"⟩
theorem rule_9f76b7a09ac8_17 (e : Evidence) (f : String → Fact) :
    ((review check_9f76b7a09ac8_17 e).1 = .recorded ↔
      check_9f76b7a09ac8_17.verbs ≠ [] ∧ e.scope check_9f76b7a09ac8_17.context = .yes ∧
      e.sameSubject check_9f76b7a09ac8_17.subject = .yes ∧
      ∀ v ∈ check_9f76b7a09ac8_17.verbs, e.measure v check_9f76b7a09ac8_17.subject = .yes) ∧
    review check_9f76b7a09ac8_17 {e with outcome := f} = ((review check_9f76b7a09ac8_17 e).1, f check_9f76b7a09ac8_17.subject) :=
  ⟨recorded_iff check_9f76b7a09ac8_17 e, outcome_independent check_9f76b7a09ac8_17 e f⟩
example : tests check_9f76b7a09ac8_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第十八条（节选）　强化12345政务服务热线建设和管理，提升受理、转办、办结、研判、督办等工作质量和智能服务水平。
地方行动与政策成效分开记录
-/
def check_04c9c217521d_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "12345政务服务热线建设和管理，提升受理、转办、办结、研判、督办等工作质量和智能服务水平"⟩
theorem rule_04c9c217521d_18 (e : Evidence) (f : String → Fact) :
    ((review check_04c9c217521d_18 e).1 = .recorded ↔
      check_04c9c217521d_18.verbs ≠ [] ∧ e.scope check_04c9c217521d_18.context = .yes ∧
      e.sameSubject check_04c9c217521d_18.subject = .yes ∧
      ∀ v ∈ check_04c9c217521d_18.verbs, e.measure v check_04c9c217521d_18.subject = .yes) ∧
    review check_04c9c217521d_18 {e with outcome := f} = ((review check_04c9c217521d_18 e).1, f check_04c9c217521d_18.subject) :=
  ⟨recorded_iff check_04c9c217521d_18 e, outcome_independent check_04c9c217521d_18 e f⟩
example : tests check_04c9c217521d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第九条（节选）　市、沿海县级人民政府有关部门探索建立海洋生态系统碳汇监测核算体系，开展海域养殖增汇试点，提升海洋碳汇能力。
地方行动与政策成效分开记录
-/
def check_d9b4be4ef8e4_9 : Rule :=
  ⟨"市、沿海县级人民政府有关部门", ["探索"], "建立海洋生态系统碳汇监测核算体系，开展海域养殖增汇试点，提升海洋碳汇能力"⟩
theorem rule_d9b4be4ef8e4_9 (e : Evidence) (f : String → Fact) :
    ((review check_d9b4be4ef8e4_9 e).1 = .recorded ↔
      check_d9b4be4ef8e4_9.verbs ≠ [] ∧ e.scope check_d9b4be4ef8e4_9.context = .yes ∧
      e.sameSubject check_d9b4be4ef8e4_9.subject = .yes ∧
      ∀ v ∈ check_d9b4be4ef8e4_9.verbs, e.measure v check_d9b4be4ef8e4_9.subject = .yes) ∧
    review check_d9b4be4ef8e4_9 {e with outcome := f} = ((review check_d9b4be4ef8e4_9 e).1, f check_d9b4be4ef8e4_9.subject) :=
  ⟨recorded_iff check_d9b4be4ef8e4_9 e, outcome_independent check_d9b4be4ef8e4_9 e f⟩
example : tests check_d9b4be4ef8e4_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《蚌埠市促进智能传感产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d
原文节选
第十八条（节选）　支持、鼓励智能传感企业加强品牌建设和宣传，参与国内外展览、展会等活动，推动产业合作和技术交流，支持企业开拓海外市场。
两项措施逐项核对
-/
def check_7617de8bee8e_18 : Rule :=
  ⟨"", ["支持", "鼓励"], "智能传感企业加强品牌建设和宣传，参与国内外展览、展会等活动，推动产业合作和技术交流，支持企业开拓海外市场"⟩
theorem rule_7617de8bee8e_18 (e : Evidence) (f : String → Fact) :
    ((review check_7617de8bee8e_18 e).1 = .recorded ↔
      check_7617de8bee8e_18.verbs ≠ [] ∧ e.scope check_7617de8bee8e_18.context = .yes ∧
      e.sameSubject check_7617de8bee8e_18.subject = .yes ∧
      ∀ v ∈ check_7617de8bee8e_18.verbs, e.measure v check_7617de8bee8e_18.subject = .yes) ∧
    review check_7617de8bee8e_18 {e with outcome := f} = ((review check_7617de8bee8e_18 e).1, f check_7617de8bee8e_18.subject) :=
  ⟨recorded_iff check_7617de8bee8e_18 e, outcome_independent check_7617de8bee8e_18 e f⟩
example : tests check_7617de8bee8e_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十七条（节选）　市、县（区）人民政府应当制定基本养老服务清单，并根据经济社会发展水平，逐步拓展基本养老服务的对象和内容。
工作措施与目标分列核对
-/
def check_6bc60f43a4a2_17 : Rule :=
  ⟨"市、县（区）人民政府应当", ["制定"], "基本养老服务清单，并根据经济社会发展水平，逐步拓展基本养老服务的对象和内容"⟩
theorem rule_6bc60f43a4a2_17 (e : Evidence) (f : String → Fact) :
    ((review check_6bc60f43a4a2_17 e).1 = .recorded ↔
      check_6bc60f43a4a2_17.verbs ≠ [] ∧ e.scope check_6bc60f43a4a2_17.context = .yes ∧
      e.sameSubject check_6bc60f43a4a2_17.subject = .yes ∧
      ∀ v ∈ check_6bc60f43a4a2_17.verbs, e.measure v check_6bc60f43a4a2_17.subject = .yes) ∧
    review check_6bc60f43a4a2_17 {e with outcome := f} = ((review check_6bc60f43a4a2_17 e).1, f check_6bc60f43a4a2_17.subject) :=
  ⟨recorded_iff check_6bc60f43a4a2_17 e, outcome_independent check_6bc60f43a4a2_17 e f⟩
example : tests check_6bc60f43a4a2_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第七十二条（节选）　市人民代表大会常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_03071e0ac407_72 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_03071e0ac407_72 (e : Evidence) (f : String → Fact) :
    ((review check_03071e0ac407_72 e).1 = .recorded ↔
      check_03071e0ac407_72.verbs ≠ [] ∧ e.scope check_03071e0ac407_72.context = .yes ∧
      e.sameSubject check_03071e0ac407_72.subject = .yes ∧
      ∀ v ∈ check_03071e0ac407_72.verbs, e.measure v check_03071e0ac407_72.subject = .yes) ∧
    review check_03071e0ac407_72 {e with outcome := f} = ((review check_03071e0ac407_72 e).1, f check_03071e0ac407_72.subject) :=
  ⟨recorded_iff check_03071e0ac407_72 e, outcome_independent check_03071e0ac407_72 e f⟩
example : tests check_03071e0ac407_72 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第十一条（节选）　本市实行市容和环境卫生责任区制度。
工作措施与目标分列核对
-/
def check_33d3ab6c70fc_11 : Rule :=
  ⟨"本市", ["实行"], "市容和环境卫生责任区制度"⟩
theorem rule_33d3ab6c70fc_11 (e : Evidence) (f : String → Fact) :
    ((review check_33d3ab6c70fc_11 e).1 = .recorded ↔
      check_33d3ab6c70fc_11.verbs ≠ [] ∧ e.scope check_33d3ab6c70fc_11.context = .yes ∧
      e.sameSubject check_33d3ab6c70fc_11.subject = .yes ∧
      ∀ v ∈ check_33d3ab6c70fc_11.verbs, e.measure v check_33d3ab6c70fc_11.subject = .yes) ∧
    review check_33d3ab6c70fc_11 {e with outcome := f} = ((review check_33d3ab6c70fc_11 e).1, f check_33d3ab6c70fc_11.subject) :=
  ⟨recorded_iff check_33d3ab6c70fc_11 e, outcome_independent check_33d3ab6c70fc_11 e f⟩
example : tests check_33d3ab6c70fc_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

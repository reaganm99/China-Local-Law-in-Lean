import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第十三条（节选）　鼓励有条件的地区在中小学校建设美育场馆。
工作措施与目标分列核对
-/
def check_21e41f5ac9d3_13 : Rule :=
  ⟨"", ["鼓励"], "有条件的地区在中小学校建设美育场馆"⟩
theorem rule_21e41f5ac9d3_13 (e : Evidence) (f : String → Fact) :
    ((review check_21e41f5ac9d3_13 e).1 = .recorded ↔
      check_21e41f5ac9d3_13.verbs ≠ [] ∧ e.scope check_21e41f5ac9d3_13.context = .yes ∧
      e.sameSubject check_21e41f5ac9d3_13.subject = .yes ∧
      ∀ v ∈ check_21e41f5ac9d3_13.verbs, e.measure v check_21e41f5ac9d3_13.subject = .yes) ∧
    review check_21e41f5ac9d3_13 {e with outcome := f} = ((review check_21e41f5ac9d3_13 e).1, f check_21e41f5ac9d3_13.subject) :=
  ⟨recorded_iff check_21e41f5ac9d3_13 e, outcome_independent check_21e41f5ac9d3_13 e f⟩
example : tests check_21e41f5ac9d3_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十条（节选）　鼓励建立海岸带综合治理、生态修复项目多元化投资机制。
工作措施与目标分列核对
-/
def check_f2574a4b8563_30 : Rule :=
  ⟨"", ["鼓励"], "建立海岸带综合治理、生态修复项目多元化投资机制"⟩
theorem rule_f2574a4b8563_30 (e : Evidence) (f : String → Fact) :
    ((review check_f2574a4b8563_30 e).1 = .recorded ↔
      check_f2574a4b8563_30.verbs ≠ [] ∧ e.scope check_f2574a4b8563_30.context = .yes ∧
      e.sameSubject check_f2574a4b8563_30.subject = .yes ∧
      ∀ v ∈ check_f2574a4b8563_30.verbs, e.measure v check_f2574a4b8563_30.subject = .yes) ∧
    review check_f2574a4b8563_30 {e with outcome := f} = ((review check_f2574a4b8563_30 e).1, f check_f2574a4b8563_30.subject) :=
  ⟨recorded_iff check_f2574a4b8563_30 e, outcome_independent check_f2574a4b8563_30 e f⟩
example : tests check_f2574a4b8563_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十条（节选）　实施危旧房屋改建，鼓励依法充分利用地上、地下空间，补充部分城市功能，适度改善居住条件。
制度和政策行动的记录与成效分核
-/
def check_cf8fad24ff9a_20 : Rule :=
  ⟨"实施危旧房屋改建，", ["鼓励"], "依法充分利用地上、地下空间，补充部分城市功能，适度改善居住条件"⟩
theorem rule_cf8fad24ff9a_20 (e : Evidence) (f : String → Fact) :
    ((review check_cf8fad24ff9a_20 e).1 = .recorded ↔
      check_cf8fad24ff9a_20.verbs ≠ [] ∧ e.scope check_cf8fad24ff9a_20.context = .yes ∧
      e.sameSubject check_cf8fad24ff9a_20.subject = .yes ∧
      ∀ v ∈ check_cf8fad24ff9a_20.verbs, e.measure v check_cf8fad24ff9a_20.subject = .yes) ∧
    review check_cf8fad24ff9a_20 {e with outcome := f} = ((review check_cf8fad24ff9a_20 e).1, f check_cf8fad24ff9a_20.subject) :=
  ⟨recorded_iff check_cf8fad24ff9a_20 e, outcome_independent check_cf8fad24ff9a_20 e f⟩
example : tests check_cf8fad24ff9a_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第四条（节选）　居家养老服务坚持政府主导、家庭尽责、社会参与、市场运作和基本保障、适度普惠、就近便利、科技支撑、自愿选择的原则。
制度和政策行动的记录与成效分核
-/
def check_794d13e6434f_4 : Rule :=
  ⟨"居家养老服务", ["坚持"], "政府主导、家庭尽责、社会参与、市场运作和基本保障、适度普惠、就近便利、科技支撑、自愿选择的原则"⟩
theorem rule_794d13e6434f_4 (e : Evidence) (f : String → Fact) :
    ((review check_794d13e6434f_4 e).1 = .recorded ↔
      check_794d13e6434f_4.verbs ≠ [] ∧ e.scope check_794d13e6434f_4.context = .yes ∧
      e.sameSubject check_794d13e6434f_4.subject = .yes ∧
      ∀ v ∈ check_794d13e6434f_4.verbs, e.measure v check_794d13e6434f_4.subject = .yes) ∧
    review check_794d13e6434f_4 {e with outcome := f} = ((review check_794d13e6434f_4 e).1, f check_794d13e6434f_4.subject) :=
  ⟨recorded_iff check_794d13e6434f_4 e, outcome_independent check_794d13e6434f_4 e f⟩
example : tests check_794d13e6434f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第三条（节选）　极端天气防范应对工作坚持中国共产党的领导，遵循以人为本、预防为主、协同联动、快速响应、科学处置原则，最大限度减轻极端天气造成的影响。
制度和政策行动的记录与成效分核
-/
def check_e9ba955037ec_3 : Rule :=
  ⟨"极端天气防范应对工作", ["坚持"], "中国共产党的领导，遵循以人为本、预防为主、协同联动、快速响应、科学处置原则，最大限度减轻极端天气造成的影响"⟩
theorem rule_e9ba955037ec_3 (e : Evidence) (f : String → Fact) :
    ((review check_e9ba955037ec_3 e).1 = .recorded ↔
      check_e9ba955037ec_3.verbs ≠ [] ∧ e.scope check_e9ba955037ec_3.context = .yes ∧
      e.sameSubject check_e9ba955037ec_3.subject = .yes ∧
      ∀ v ∈ check_e9ba955037ec_3.verbs, e.measure v check_e9ba955037ec_3.subject = .yes) ∧
    review check_e9ba955037ec_3 {e with outcome := f} = ((review check_e9ba955037ec_3 e).1, f check_e9ba955037ec_3.subject) :=
  ⟨recorded_iff check_e9ba955037ec_3 e, outcome_independent check_e9ba955037ec_3 e f⟩
example : tests check_e9ba955037ec_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

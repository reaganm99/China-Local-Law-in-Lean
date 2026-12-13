import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第八条（节选）　保障公民享受、参与、创造文化产品和文化服务的权益。
地方治理明确措施的记录
-/
def check_d51a232df57c_8 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["保障"], "公民享受、参与、创造文化产品和文化服务的权益"⟩
theorem rule_d51a232df57c_8 (e : Evidence) (f : String → Fact) :
    ((review check_d51a232df57c_8 e).1 = .recorded ↔
      check_d51a232df57c_8.verbs ≠ [] ∧ e.scope check_d51a232df57c_8.context = .yes ∧
      e.sameSubject check_d51a232df57c_8.subject = .yes ∧
      ∀ v ∈ check_d51a232df57c_8.verbs, e.measure v check_d51a232df57c_8.subject = .yes) ∧
    review check_d51a232df57c_8 {e with outcome := f} = ((review check_d51a232df57c_8 e).1, f check_d51a232df57c_8.subject) :=
  ⟨recorded_iff check_d51a232df57c_8 e, outcome_independent check_d51a232df57c_8 e f⟩
example : tests check_d51a232df57c_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第二十条（节选）　建设用地和土地利用规划管理，依法实施建设项目选址意见书和建设用地规划许可证制度。
地方治理明确措施的记录
-/
def check_177735afc76c_20 : Rule :=
  ⟨"建设用地和土地利用规划管理，依法", ["实施"], "建设项目选址意见书和建设用地规划许可证制度"⟩
theorem rule_177735afc76c_20 (e : Evidence) (f : String → Fact) :
    ((review check_177735afc76c_20 e).1 = .recorded ↔
      check_177735afc76c_20.verbs ≠ [] ∧ e.scope check_177735afc76c_20.context = .yes ∧
      e.sameSubject check_177735afc76c_20.subject = .yes ∧
      ∀ v ∈ check_177735afc76c_20.verbs, e.measure v check_177735afc76c_20.subject = .yes) ∧
    review check_177735afc76c_20 {e with outcome := f} = ((review check_177735afc76c_20 e).1, f check_177735afc76c_20.subject) :=
  ⟨recorded_iff check_177735afc76c_20 e, outcome_independent check_177735afc76c_20 e f⟩
example : tests check_177735afc76c_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第三条（节选）　殡葬管理应坚持积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋俗，提倡文明节俭办丧事。
方针原则的适用记录
-/
def check_da2ff37411b1_3 : Rule :=
  ⟨"殡葬管理应", ["坚持"], "积极地、有步骤地实行火葬"⟩
theorem rule_da2ff37411b1_3 (e : Evidence) (f : String → Fact) :
    ((review check_da2ff37411b1_3 e).1 = .recorded ↔
      check_da2ff37411b1_3.verbs ≠ [] ∧ e.scope check_da2ff37411b1_3.context = .yes ∧
      e.sameSubject check_da2ff37411b1_3.subject = .yes ∧
      ∀ v ∈ check_da2ff37411b1_3.verbs, e.measure v check_da2ff37411b1_3.subject = .yes) ∧
    review check_da2ff37411b1_3 {e with outcome := f} = ((review check_da2ff37411b1_3 e).1, f check_da2ff37411b1_3.subject) :=
  ⟨recorded_iff check_da2ff37411b1_3 e, outcome_independent check_da2ff37411b1_3 e f⟩
example : tests check_da2ff37411b1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

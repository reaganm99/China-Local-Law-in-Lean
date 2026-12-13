import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湘西世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b881b6cfa785c
原文节选
第十四条（节选）　鼓励企业、科研院校、有关组织和个人等通过投资、技术支持、合作、捐赠等形式，参与世界地质公园的保护与发展。
工作措施与目标分列核对
-/
def check_da424802ed23_14 : Rule :=
  ⟨"", ["鼓励"], "企业、科研院校、有关组织和个人等通过投资、技术支持、合作、捐赠等形式，参与世界地质公园的保护与发展"⟩
theorem rule_da424802ed23_14 (e : Evidence) (f : String → Fact) :
    ((review check_da424802ed23_14 e).1 = .recorded ↔
      check_da424802ed23_14.verbs ≠ [] ∧ e.scope check_da424802ed23_14.context = .yes ∧
      e.sameSubject check_da424802ed23_14.subject = .yes ∧
      ∀ v ∈ check_da424802ed23_14.verbs, e.measure v check_da424802ed23_14.subject = .yes) ∧
    review check_da424802ed23_14 {e with outcome := f} = ((review check_da424802ed23_14 e).1, f check_da424802ed23_14.subject) :=
  ⟨recorded_iff check_da424802ed23_14 e, outcome_independent check_da424802ed23_14 e f⟩
example : tests check_da424802ed23_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十六条（节选）　鼓励和支持开展文明城市、文明村镇、文明单位、文明校园、文明家庭等精神文明创建活动。
两项措施逐项核对
-/
def check_41ac4967feaa_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "开展文明城市、文明村镇、文明单位、文明校园、文明家庭等精神文明创建活动"⟩
theorem rule_41ac4967feaa_26 (e : Evidence) (f : String → Fact) :
    ((review check_41ac4967feaa_26 e).1 = .recorded ↔
      check_41ac4967feaa_26.verbs ≠ [] ∧ e.scope check_41ac4967feaa_26.context = .yes ∧
      e.sameSubject check_41ac4967feaa_26.subject = .yes ∧
      ∀ v ∈ check_41ac4967feaa_26.verbs, e.measure v check_41ac4967feaa_26.subject = .yes) ∧
    review check_41ac4967feaa_26 {e with outcome := f} = ((review check_41ac4967feaa_26 e).1, f check_41ac4967feaa_26.subject) :=
  ⟨recorded_iff check_41ac4967feaa_26 e, outcome_independent check_41ac4967feaa_26 e f⟩
example : tests check_41ac4967feaa_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
原文节选
第四条（节选）　鼓励社区和学校开设家长课堂、举办家庭心理健康指导讲座，对家庭心理健康进行分层分类的教育和引导。
工作措施与目标分列核对
-/
def check_c8554389a40b_4 : Rule :=
  ⟨"", ["鼓励"], "社区和学校开设家长课堂、举办家庭心理健康指导讲座，对家庭心理健康进行分层分类的教育和引导"⟩
theorem rule_c8554389a40b_4 (e : Evidence) (f : String → Fact) :
    ((review check_c8554389a40b_4 e).1 = .recorded ↔
      check_c8554389a40b_4.verbs ≠ [] ∧ e.scope check_c8554389a40b_4.context = .yes ∧
      e.sameSubject check_c8554389a40b_4.subject = .yes ∧
      ∀ v ∈ check_c8554389a40b_4.verbs, e.measure v check_c8554389a40b_4.subject = .yes) ∧
    review check_c8554389a40b_4 {e with outcome := f} = ((review check_c8554389a40b_4 e).1, f check_c8554389a40b_4.subject) :=
  ⟨recorded_iff check_c8554389a40b_4 e, outcome_independent check_c8554389a40b_4 e f⟩
example : tests check_c8554389a40b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

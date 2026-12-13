import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第三条（节选）　市人民政府设立高新区管理委员会（以下简称管委会），代表市人民政府行使市一级管理权限，对高新区实行统一领导和管理。
地方行动与政策成效分开记录
-/
def check_e0ec2a3c178f_3 : Rule :=
  ⟨"市人民政府", ["设立"], "高新区管理委员会（以下简称管委会），代表市人民政府行使市一级管理权限，对高新区实行统一领导和管理"⟩
theorem rule_e0ec2a3c178f_3 (e : Evidence) (f : String → Fact) :
    ((review check_e0ec2a3c178f_3 e).1 = .recorded ↔
      check_e0ec2a3c178f_3.verbs ≠ [] ∧ e.scope check_e0ec2a3c178f_3.context = .yes ∧
      e.sameSubject check_e0ec2a3c178f_3.subject = .yes ∧
      ∀ v ∈ check_e0ec2a3c178f_3.verbs, e.measure v check_e0ec2a3c178f_3.subject = .yes) ∧
    review check_e0ec2a3c178f_3 {e with outcome := f} = ((review check_e0ec2a3c178f_3 e).1, f check_e0ec2a3c178f_3.subject) :=
  ⟨recorded_iff check_e0ec2a3c178f_3 e, outcome_independent check_e0ec2a3c178f_3 e f⟩
example : tests check_e0ec2a3c178f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第四条（节选）　高新区坚持技术创新和管理创新原则，坚持科技与经济密切结合原则，坚持高新技术产业化原则，坚持环境保护和可持续发展原则。
地方行动与政策成效分开记录
-/
def check_e0ec2a3c178f_4 : Rule :=
  ⟨"高新区", ["坚持"], "技术创新和管理创新原则，坚持科技与经济密切结合原则，坚持高新技术产业化原则，坚持环境保护和可持续发展原则"⟩
theorem rule_e0ec2a3c178f_4 (e : Evidence) (f : String → Fact) :
    ((review check_e0ec2a3c178f_4 e).1 = .recorded ↔
      check_e0ec2a3c178f_4.verbs ≠ [] ∧ e.scope check_e0ec2a3c178f_4.context = .yes ∧
      e.sameSubject check_e0ec2a3c178f_4.subject = .yes ∧
      ∀ v ∈ check_e0ec2a3c178f_4.verbs, e.measure v check_e0ec2a3c178f_4.subject = .yes) ∧
    review check_e0ec2a3c178f_4 {e with outcome := f} = ((review check_e0ec2a3c178f_4 e).1, f check_e0ec2a3c178f_4.subject) :=
  ⟨recorded_iff check_e0ec2a3c178f_4 e, outcome_independent check_e0ec2a3c178f_4 e f⟩
example : tests check_e0ec2a3c178f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第三条（节选）　市人民政府设立经开区管理委员会（以下简称管委会），代表市人民政府行使市一级管理权限，对经开区实行统一领导和管理。
地方行动与政策成效分开记录
-/
def check_ffcc97c95ed1_3 : Rule :=
  ⟨"市人民政府", ["设立"], "经开区管理委员会（以下简称管委会），代表市人民政府行使市一级管理权限，对经开区实行统一领导和管理"⟩
theorem rule_ffcc97c95ed1_3 (e : Evidence) (f : String → Fact) :
    ((review check_ffcc97c95ed1_3 e).1 = .recorded ↔
      check_ffcc97c95ed1_3.verbs ≠ [] ∧ e.scope check_ffcc97c95ed1_3.context = .yes ∧
      e.sameSubject check_ffcc97c95ed1_3.subject = .yes ∧
      ∀ v ∈ check_ffcc97c95ed1_3.verbs, e.measure v check_ffcc97c95ed1_3.subject = .yes) ∧
    review check_ffcc97c95ed1_3 {e with outcome := f} = ((review check_ffcc97c95ed1_3 e).1, f check_ffcc97c95ed1_3.subject) :=
  ⟨recorded_iff check_ffcc97c95ed1_3 e, outcome_independent check_ffcc97c95ed1_3 e f⟩
example : tests check_ffcc97c95ed1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第三条（节选）　市人民政府设立高新区管理委员会（以下简称管委会），代表市人民政府行使市一级管理权限，对高新区实行统一领导和管理。
地方行动与政策成效分开记录
-/
def check_b3838dfe8653_3 : Rule :=
  ⟨"市人民政府", ["设立"], "高新区管理委员会（以下简称管委会），代表市人民政府行使市一级管理权限，对高新区实行统一领导和管理"⟩
theorem rule_b3838dfe8653_3 (e : Evidence) (f : String → Fact) :
    ((review check_b3838dfe8653_3 e).1 = .recorded ↔
      check_b3838dfe8653_3.verbs ≠ [] ∧ e.scope check_b3838dfe8653_3.context = .yes ∧
      e.sameSubject check_b3838dfe8653_3.subject = .yes ∧
      ∀ v ∈ check_b3838dfe8653_3.verbs, e.measure v check_b3838dfe8653_3.subject = .yes) ∧
    review check_b3838dfe8653_3 {e with outcome := f} = ((review check_b3838dfe8653_3 e).1, f check_b3838dfe8653_3.subject) :=
  ⟨recorded_iff check_b3838dfe8653_3 e, outcome_independent check_b3838dfe8653_3 e f⟩
example : tests check_b3838dfe8653_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第十条（节选）　市人民政府支持高新区在优化营商环境、推行“放管服”改革等相关领域先行先试，为市场主体和个人提供规范、透明、高效的发展环境。
地方行动与政策成效分开记录
-/
def check_b3838dfe8653_10 : Rule :=
  ⟨"市人民政府", ["支持"], "高新区在优化营商环境、推行“放管服”改革等相关领域先行先试，为市场主体和个人提供规范、透明、高效的发展环境"⟩
theorem rule_b3838dfe8653_10 (e : Evidence) (f : String → Fact) :
    ((review check_b3838dfe8653_10 e).1 = .recorded ↔
      check_b3838dfe8653_10.verbs ≠ [] ∧ e.scope check_b3838dfe8653_10.context = .yes ∧
      e.sameSubject check_b3838dfe8653_10.subject = .yes ∧
      ∀ v ∈ check_b3838dfe8653_10.verbs, e.measure v check_b3838dfe8653_10.subject = .yes) ∧
    review check_b3838dfe8653_10 {e with outcome := f} = ((review check_b3838dfe8653_10 e).1, f check_b3838dfe8653_10.subject) :=
  ⟨recorded_iff check_b3838dfe8653_10 e, outcome_independent check_b3838dfe8653_10 e f⟩
example : tests check_b3838dfe8653_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

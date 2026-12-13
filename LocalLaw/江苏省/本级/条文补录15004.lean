import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第三十三条（节选）　支持示范区实施生态系统一体化保护和修复，提升区域生态系统质量和稳定性。
工作措施与目标分列核对
-/
def check_49cd1e9671ef_33 : Rule :=
  ⟨"", ["支持"], "示范区实施生态系统一体化保护和修复，提升区域生态系统质量和稳定性"⟩
theorem rule_49cd1e9671ef_33 (e : Evidence) (f : String → Fact) :
    ((review check_49cd1e9671ef_33 e).1 = .recorded ↔
      check_49cd1e9671ef_33.verbs ≠ [] ∧ e.scope check_49cd1e9671ef_33.context = .yes ∧
      e.sameSubject check_49cd1e9671ef_33.subject = .yes ∧
      ∀ v ∈ check_49cd1e9671ef_33.verbs, e.measure v check_49cd1e9671ef_33.subject = .yes) ∧
    review check_49cd1e9671ef_33 {e with outcome := f} = ((review check_49cd1e9671ef_33 e).1, f check_49cd1e9671ef_33.subject) :=
  ⟨recorded_iff check_49cd1e9671ef_33 e, outcome_independent check_49cd1e9671ef_33 e f⟩
example : tests check_49cd1e9671ef_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第三十条（节选）　县级以上地方人民政府建立公共法律服务工作统筹协调机制，推进落实公共法律服务规划编制、政策衔接、财政保障、标准编制、平台建设、服务运行、岗位人员配置、服务评价监督等工作。
工作措施与目标分列核对
-/
def check_0c30386814eb_30 : Rule :=
  ⟨"县级以上地方人民政府", ["建立"], "公共法律服务工作统筹协调机制，推进落实公共法律服务规划编制、政策衔接、财政保障、标准编制、平台建设、服务运行、岗位人员配置、服务评价监督等工作"⟩
theorem rule_0c30386814eb_30 (e : Evidence) (f : String → Fact) :
    ((review check_0c30386814eb_30 e).1 = .recorded ↔
      check_0c30386814eb_30.verbs ≠ [] ∧ e.scope check_0c30386814eb_30.context = .yes ∧
      e.sameSubject check_0c30386814eb_30.subject = .yes ∧
      ∀ v ∈ check_0c30386814eb_30.verbs, e.measure v check_0c30386814eb_30.subject = .yes) ∧
    review check_0c30386814eb_30 {e with outcome := f} = ((review check_0c30386814eb_30 e).1, f check_0c30386814eb_30.subject) :=
  ⟨recorded_iff check_0c30386814eb_30 e, outcome_independent check_0c30386814eb_30 e f⟩
example : tests check_0c30386814eb_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第二十一条（节选）　鼓励优先为残疾人、未成年人、老年人、就业困难人员和其他有特殊困难的群体提供志愿服务。
工作措施与目标分列核对
-/
def check_1baaeea07f40_21 : Rule :=
  ⟨"", ["鼓励"], "优先为残疾人、未成年人、老年人、就业困难人员和其他有特殊困难的群体提供志愿服务"⟩
theorem rule_1baaeea07f40_21 (e : Evidence) (f : String → Fact) :
    ((review check_1baaeea07f40_21 e).1 = .recorded ↔
      check_1baaeea07f40_21.verbs ≠ [] ∧ e.scope check_1baaeea07f40_21.context = .yes ∧
      e.sameSubject check_1baaeea07f40_21.subject = .yes ∧
      ∀ v ∈ check_1baaeea07f40_21.verbs, e.measure v check_1baaeea07f40_21.subject = .yes) ∧
    review check_1baaeea07f40_21 {e with outcome := f} = ((review check_1baaeea07f40_21 e).1, f check_1baaeea07f40_21.subject) :=
  ⟨recorded_iff check_1baaeea07f40_21 e, outcome_independent check_1baaeea07f40_21 e f⟩
example : tests check_1baaeea07f40_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

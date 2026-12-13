import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第八条（节选）　鼓励依法建立市容和环境卫生公益组织，倡导居（村）民委员会组织制定市容和环境卫生公约，动员公民参与市容和环境卫生公益活动。
工作措施与目标分列核对
-/
def check_4a0e015fb313_8 : Rule :=
  ⟨"", ["鼓励"], "依法建立市容和环境卫生公益组织，倡导居（村）民委员会组织制定市容和环境卫生公约，动员公民参与市容和环境卫生公益活动"⟩
theorem rule_4a0e015fb313_8 (e : Evidence) (f : String → Fact) :
    ((review check_4a0e015fb313_8 e).1 = .recorded ↔
      check_4a0e015fb313_8.verbs ≠ [] ∧ e.scope check_4a0e015fb313_8.context = .yes ∧
      e.sameSubject check_4a0e015fb313_8.subject = .yes ∧
      ∀ v ∈ check_4a0e015fb313_8.verbs, e.measure v check_4a0e015fb313_8.subject = .yes) ∧
    review check_4a0e015fb313_8 {e with outcome := f} = ((review check_4a0e015fb313_8 e).1, f check_4a0e015fb313_8.subject) :=
  ⟨recorded_iff check_4a0e015fb313_8 e, outcome_independent check_4a0e015fb313_8 e f⟩
example : tests check_4a0e015fb313_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第三十五条（节选）　支持中央金融管理部门驻台机构，对扶持小微企业力度较大的金融机构，在再贷款、再贴现、监管评级、市场准入等方面给予支持。
工作措施与目标分列核对
-/
def check_bc11b548a2a2_35 : Rule :=
  ⟨"", ["支持"], "中央金融管理部门驻台机构，对扶持小微企业力度较大的金融机构，在再贷款、再贴现、监管评级、市场准入等方面给予支持"⟩
theorem rule_bc11b548a2a2_35 (e : Evidence) (f : String → Fact) :
    ((review check_bc11b548a2a2_35 e).1 = .recorded ↔
      check_bc11b548a2a2_35.verbs ≠ [] ∧ e.scope check_bc11b548a2a2_35.context = .yes ∧
      e.sameSubject check_bc11b548a2a2_35.subject = .yes ∧
      ∀ v ∈ check_bc11b548a2a2_35.verbs, e.measure v check_bc11b548a2a2_35.subject = .yes) ∧
    review check_bc11b548a2a2_35 {e with outcome := f} = ((review check_bc11b548a2a2_35 e).1, f check_bc11b548a2a2_35.subject) :=
  ⟨recorded_iff check_bc11b548a2a2_35 e, outcome_independent check_bc11b548a2a2_35 e f⟩
example : tests check_bc11b548a2a2_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

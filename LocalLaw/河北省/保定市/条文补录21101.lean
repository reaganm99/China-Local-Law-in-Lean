import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第三十九条（节选）　合理控制古城内建筑高度，维护大慈阁的古城制高点空间形象。
地方治理明确措施的记录
-/
def check_58cdca8ade8f_39 : Rule :=
  ⟨"合理控制古城内建筑高度，", ["维护"], "大慈阁的古城制高点空间形象"⟩
theorem rule_58cdca8ade8f_39 (e : Evidence) (f : String → Fact) :
    ((review check_58cdca8ade8f_39 e).1 = .recorded ↔
      check_58cdca8ade8f_39.verbs ≠ [] ∧ e.scope check_58cdca8ade8f_39.context = .yes ∧
      e.sameSubject check_58cdca8ade8f_39.subject = .yes ∧
      ∀ v ∈ check_58cdca8ade8f_39.verbs, e.measure v check_58cdca8ade8f_39.subject = .yes) ∧
    review check_58cdca8ade8f_39 {e with outcome := f} = ((review check_58cdca8ade8f_39 e).1, f check_58cdca8ade8f_39.subject) :=
  ⟨recorded_iff check_58cdca8ade8f_39 e, outcome_independent check_58cdca8ade8f_39 e f⟩
example : tests check_58cdca8ade8f_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第十条（节选）　本市对接诉即办工作中作出突出贡献、取得显著成绩的单位和个人，给予表彰、奖励，宣传推广先进经验。
地方治理明确措施的记录
-/
def check_4ef4e43f5313_10 : Rule :=
  ⟨"本市对接诉即办工作中作出突出贡献、取得显著成绩的单位和个人，给予表彰、奖励，", ["宣传"], "推广先进经验"⟩
theorem rule_4ef4e43f5313_10 (e : Evidence) (f : String → Fact) :
    ((review check_4ef4e43f5313_10 e).1 = .recorded ↔
      check_4ef4e43f5313_10.verbs ≠ [] ∧ e.scope check_4ef4e43f5313_10.context = .yes ∧
      e.sameSubject check_4ef4e43f5313_10.subject = .yes ∧
      ∀ v ∈ check_4ef4e43f5313_10.verbs, e.measure v check_4ef4e43f5313_10.subject = .yes) ∧
    review check_4ef4e43f5313_10 {e with outcome := f} = ((review check_4ef4e43f5313_10 e).1, f check_4ef4e43f5313_10.subject) :=
  ⟨recorded_iff check_4ef4e43f5313_10 e, outcome_independent check_4ef4e43f5313_10 e f⟩
example : tests check_4ef4e43f5313_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第三十三条（节选）　市、县级河（湖）长制工作机构在总河（湖）长领导下负责河（湖）长制工作的组织、指导、协调、监督，落实河（湖）长确定的事项。
地方治理明确措施的记录
-/
def check_75e68386fdae_33 : Rule :=
  ⟨"市、县级河（湖）长制工作机构在总河（湖）长领导下负责河（湖）长制工作的组织、指导、协调、监督，", ["落实"], "河（湖）长确定的事项"⟩
theorem rule_75e68386fdae_33 (e : Evidence) (f : String → Fact) :
    ((review check_75e68386fdae_33 e).1 = .recorded ↔
      check_75e68386fdae_33.verbs ≠ [] ∧ e.scope check_75e68386fdae_33.context = .yes ∧
      e.sameSubject check_75e68386fdae_33.subject = .yes ∧
      ∀ v ∈ check_75e68386fdae_33.verbs, e.measure v check_75e68386fdae_33.subject = .yes) ∧
    review check_75e68386fdae_33 {e with outcome := f} = ((review check_75e68386fdae_33 e).1, f check_75e68386fdae_33.subject) :=
  ⟨recorded_iff check_75e68386fdae_33 e, outcome_independent check_75e68386fdae_33 e f⟩
example : tests check_75e68386fdae_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

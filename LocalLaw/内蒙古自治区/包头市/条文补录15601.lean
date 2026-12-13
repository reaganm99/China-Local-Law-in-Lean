import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_d46332588422_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_d46332588422_3 (e : Evidence) (f : String → Fact) :
    ((review check_d46332588422_3 e).1 = .recorded ↔
      check_d46332588422_3.verbs ≠ [] ∧ e.scope check_d46332588422_3.context = .yes ∧
      e.sameSubject check_d46332588422_3.subject = .yes ∧
      ∀ v ∈ check_d46332588422_3.verbs, e.measure v check_d46332588422_3.subject = .yes) ∧
    review check_d46332588422_3 {e with outcome := f} = ((review check_d46332588422_3 e).1, f check_d46332588422_3.subject) :=
  ⟨recorded_iff check_d46332588422_3 e, outcome_independent check_d46332588422_3 e f⟩
example : tests check_d46332588422_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第五十一条（节选）　完善多元化涉企纠纷解决机制，加强纠纷源头治理，推动调解、仲裁、行政裁决、行政复议、诉讼等有机衔接，建设行业性专业性纠纷调解平台和机制，为市场主体提供专业、高效、便捷的纠纷解决途径。
地方行动与政策成效分开记录
-/
def check_bdab6769688f_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "多元化涉企纠纷解决机制，加强纠纷源头治理，推动调解、仲裁、行政裁决、行政复议、诉讼等有机衔接，建设行业性专业性纠纷调解平台和机制，为市场主体提供专业、高效、便捷的纠纷解决途径"⟩
theorem rule_bdab6769688f_51 (e : Evidence) (f : String → Fact) :
    ((review check_bdab6769688f_51 e).1 = .recorded ↔
      check_bdab6769688f_51.verbs ≠ [] ∧ e.scope check_bdab6769688f_51.context = .yes ∧
      e.sameSubject check_bdab6769688f_51.subject = .yes ∧
      ∀ v ∈ check_bdab6769688f_51.verbs, e.measure v check_bdab6769688f_51.subject = .yes) ∧
    review check_bdab6769688f_51 {e with outcome := f} = ((review check_bdab6769688f_51 e).1, f check_bdab6769688f_51.subject) :=
  ⟨recorded_iff check_bdab6769688f_51 e, outcome_independent check_bdab6769688f_51 e f⟩
example : tests check_bdab6769688f_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第七条（节选）　本市加强城市更新的信息化、数字化、智能化建设，强化城市更新科技创新，加快科技成果推广应用，拓展数字化赋能应用场景，推动智慧城市建设，提升城市精细化治理水平。
地方行动与政策成效分开记录
-/
def check_ece0151f5db6_7 : Rule :=
  ⟨"本市", ["加强"], "城市更新的信息化、数字化、智能化建设，强化城市更新科技创新，加快科技成果推广应用，拓展数字化赋能应用场景，推动智慧城市建设，提升城市精细化治理水平"⟩
theorem rule_ece0151f5db6_7 (e : Evidence) (f : String → Fact) :
    ((review check_ece0151f5db6_7 e).1 = .recorded ↔
      check_ece0151f5db6_7.verbs ≠ [] ∧ e.scope check_ece0151f5db6_7.context = .yes ∧
      e.sameSubject check_ece0151f5db6_7.subject = .yes ∧
      ∀ v ∈ check_ece0151f5db6_7.verbs, e.measure v check_ece0151f5db6_7.subject = .yes) ∧
    review check_ece0151f5db6_7 {e with outcome := f} = ((review check_ece0151f5db6_7 e).1, f check_ece0151f5db6_7.subject) :=
  ⟨recorded_iff check_ece0151f5db6_7 e, outcome_independent check_ece0151f5db6_7 e f⟩
example : tests check_ece0151f5db6_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第十条（节选）　建立嘎查村民委员会、居民委员会、业主大会、业主委员会和物业服务人议事协调机制，统筹推进嘎查村、社区治理和物业管理工作。
地方行动与政策成效分开记录
-/
def check_e2279b50fbf3_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "嘎查村民委员会、居民委员会、业主大会、业主委员会和物业服务人议事协调机制，统筹推进嘎查村、社区治理和物业管理工作"⟩
theorem rule_e2279b50fbf3_10 (e : Evidence) (f : String → Fact) :
    ((review check_e2279b50fbf3_10 e).1 = .recorded ↔
      check_e2279b50fbf3_10.verbs ≠ [] ∧ e.scope check_e2279b50fbf3_10.context = .yes ∧
      e.sameSubject check_e2279b50fbf3_10.subject = .yes ∧
      ∀ v ∈ check_e2279b50fbf3_10.verbs, e.measure v check_e2279b50fbf3_10.subject = .yes) ∧
    review check_e2279b50fbf3_10 {e with outcome := f} = ((review check_e2279b50fbf3_10 e).1, f check_e2279b50fbf3_10.subject) :=
  ⟨recorded_iff check_e2279b50fbf3_10 e, outcome_independent check_e2279b50fbf3_10 e f⟩
example : tests check_e2279b50fbf3_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第八条（节选）　积极开展国际交流与合作，引导和支持高新技术企业拓展国外市场，参与国际竞争。
地方行动与政策成效分开记录
-/
def check_5fef78e1f209_8 : Rule :=
  ⟨"积极", ["开展"], "国际交流与合作，引导和支持高新技术企业拓展国外市场，参与国际竞争"⟩
theorem rule_5fef78e1f209_8 (e : Evidence) (f : String → Fact) :
    ((review check_5fef78e1f209_8 e).1 = .recorded ↔
      check_5fef78e1f209_8.verbs ≠ [] ∧ e.scope check_5fef78e1f209_8.context = .yes ∧
      e.sameSubject check_5fef78e1f209_8.subject = .yes ∧
      ∀ v ∈ check_5fef78e1f209_8.verbs, e.measure v check_5fef78e1f209_8.subject = .yes) ∧
    review check_5fef78e1f209_8 {e with outcome := f} = ((review check_5fef78e1f209_8 e).1, f check_5fef78e1f209_8.subject) :=
  ⟨recorded_iff check_5fef78e1f209_8 e, outcome_independent check_5fef78e1f209_8 e f⟩
example : tests check_5fef78e1f209_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

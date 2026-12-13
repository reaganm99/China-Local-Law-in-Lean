import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第十一条（节选）　各级人民政府鼓励和扶持供销合作社、涉农企业、农民合作社等其他农业技术推广服务组织和个人，根据市场需求，创办科技服务实体，开展农业技术推广服务。
两项措施逐项核对
-/
def check_d819d76c342a_11 : Rule :=
  ⟨"各级人民政府", ["鼓励", "扶持"], "供销合作社、涉农企业、农民合作社等其他农业技术推广服务组织和个人，根据市场需求，创办科技服务实体，开展农业技术推广服务"⟩
theorem rule_d819d76c342a_11 (e : Evidence) (f : String → Fact) :
    ((review check_d819d76c342a_11 e).1 = .recorded ↔
      check_d819d76c342a_11.verbs ≠ [] ∧ e.scope check_d819d76c342a_11.context = .yes ∧
      e.sameSubject check_d819d76c342a_11.subject = .yes ∧
      ∀ v ∈ check_d819d76c342a_11.verbs, e.measure v check_d819d76c342a_11.subject = .yes) ∧
    review check_d819d76c342a_11 {e with outcome := f} = ((review check_d819d76c342a_11 e).1, f check_d819d76c342a_11.subject) :=
  ⟨recorded_iff check_d819d76c342a_11 e, outcome_independent check_d819d76c342a_11 e f⟩
example : tests check_d819d76c342a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第八条（节选）　鼓励和加强城市绿化的科学研究和科技成果转化，推广城市绿化先进技术，增强城市绿化的科学性、观赏性。
两项措施逐项核对
-/
def check_cfa8b89b2fd6_8 : Rule :=
  ⟨"", ["鼓励", "加强"], "城市绿化的科学研究和科技成果转化，推广城市绿化先进技术，增强城市绿化的科学性、观赏性"⟩
theorem rule_cfa8b89b2fd6_8 (e : Evidence) (f : String → Fact) :
    ((review check_cfa8b89b2fd6_8 e).1 = .recorded ↔
      check_cfa8b89b2fd6_8.verbs ≠ [] ∧ e.scope check_cfa8b89b2fd6_8.context = .yes ∧
      e.sameSubject check_cfa8b89b2fd6_8.subject = .yes ∧
      ∀ v ∈ check_cfa8b89b2fd6_8.verbs, e.measure v check_cfa8b89b2fd6_8.subject = .yes) ∧
    review check_cfa8b89b2fd6_8 {e with outcome := f} = ((review check_cfa8b89b2fd6_8 e).1, f check_cfa8b89b2fd6_8.subject) :=
  ⟨recorded_iff check_cfa8b89b2fd6_8 e, outcome_independent check_cfa8b89b2fd6_8 e f⟩
example : tests check_cfa8b89b2fd6_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第九条（节选）　政府鼓励国内外企业、个人以及其他组织按照城市道路发展规划投资建城市道路。
工作措施与目标分列核对
-/
def check_a8236ae3b22d_9 : Rule :=
  ⟨"政府", ["鼓励"], "国内外企业、个人以及其他组织按照城市道路发展规划投资建城市道路"⟩
theorem rule_a8236ae3b22d_9 (e : Evidence) (f : String → Fact) :
    ((review check_a8236ae3b22d_9 e).1 = .recorded ↔
      check_a8236ae3b22d_9.verbs ≠ [] ∧ e.scope check_a8236ae3b22d_9.context = .yes ∧
      e.sameSubject check_a8236ae3b22d_9.subject = .yes ∧
      ∀ v ∈ check_a8236ae3b22d_9.verbs, e.measure v check_a8236ae3b22d_9.subject = .yes) ∧
    review check_a8236ae3b22d_9 {e with outcome := f} = ((review check_a8236ae3b22d_9 e).1, f check_a8236ae3b22d_9.subject) :=
  ⟨recorded_iff check_a8236ae3b22d_9 e, outcome_independent check_a8236ae3b22d_9 e f⟩
example : tests check_a8236ae3b22d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

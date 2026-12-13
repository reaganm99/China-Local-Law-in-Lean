import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第十九条（节选）　公共资源交易项目实行投标担保或者履约担保。
制度和政策行动的记录与成效分核
-/
def check_ce3e65f7da7d_19 : Rule :=
  ⟨"公共资源交易项目", ["实行"], "投标担保或者履约担保"⟩
theorem rule_ce3e65f7da7d_19 (e : Evidence) (f : String → Fact) :
    ((review check_ce3e65f7da7d_19 e).1 = .recorded ↔
      check_ce3e65f7da7d_19.verbs ≠ [] ∧ e.scope check_ce3e65f7da7d_19.context = .yes ∧
      e.sameSubject check_ce3e65f7da7d_19.subject = .yes ∧
      ∀ v ∈ check_ce3e65f7da7d_19.verbs, e.measure v check_ce3e65f7da7d_19.subject = .yes) ∧
    review check_ce3e65f7da7d_19 {e with outcome := f} = ((review check_ce3e65f7da7d_19 e).1, f check_ce3e65f7da7d_19.subject) :=
  ⟨recorded_iff check_ce3e65f7da7d_19 e, outcome_independent check_ce3e65f7da7d_19 e f⟩
example : tests check_ce3e65f7da7d_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第二十七条（节选）　政府鼓励有条件的行业协会、动物保护组织和志愿者参与犬只收留等活动。
制度和政策行动的记录与成效分核
-/
def check_78121957ff9c_27 : Rule :=
  ⟨"政府", ["鼓励"], "有条件的行业协会、动物保护组织和志愿者参与犬只收留等活动"⟩
theorem rule_78121957ff9c_27 (e : Evidence) (f : String → Fact) :
    ((review check_78121957ff9c_27 e).1 = .recorded ↔
      check_78121957ff9c_27.verbs ≠ [] ∧ e.scope check_78121957ff9c_27.context = .yes ∧
      e.sameSubject check_78121957ff9c_27.subject = .yes ∧
      ∀ v ∈ check_78121957ff9c_27.verbs, e.measure v check_78121957ff9c_27.subject = .yes) ∧
    review check_78121957ff9c_27 {e with outcome := f} = ((review check_78121957ff9c_27 e).1, f check_78121957ff9c_27.subject) :=
  ⟨recorded_iff check_78121957ff9c_27 e, outcome_independent check_78121957ff9c_27 e f⟩
example : tests check_78121957ff9c_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第十八条（节选）　保障性住房实行公开申请、严格审核、广泛公示、轮候解决的制度。
制度和政策行动的记录与成效分核
-/
def check_9e2aeb89dcff_18 : Rule :=
  ⟨"保障性住房", ["实行"], "公开申请、严格审核、广泛公示、轮候解决的制度"⟩
theorem rule_9e2aeb89dcff_18 (e : Evidence) (f : String → Fact) :
    ((review check_9e2aeb89dcff_18 e).1 = .recorded ↔
      check_9e2aeb89dcff_18.verbs ≠ [] ∧ e.scope check_9e2aeb89dcff_18.context = .yes ∧
      e.sameSubject check_9e2aeb89dcff_18.subject = .yes ∧
      ∀ v ∈ check_9e2aeb89dcff_18.verbs, e.measure v check_9e2aeb89dcff_18.subject = .yes) ∧
    review check_9e2aeb89dcff_18 {e with outcome := f} = ((review check_9e2aeb89dcff_18 e).1, f check_9e2aeb89dcff_18.subject) :=
  ⟨recorded_iff check_9e2aeb89dcff_18 e, outcome_independent check_9e2aeb89dcff_18 e f⟩
example : tests check_9e2aeb89dcff_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第四条（节选）　城市管理遵循以人为本、政府主导、公众参与、服务为先、依法管理的原则。
制度和政策行动的记录与成效分核
-/
def check_46977e581c83_4 : Rule :=
  ⟨"城市管理", ["遵循"], "以人为本、政府主导、公众参与、服务为先、依法管理的原则"⟩
theorem rule_46977e581c83_4 (e : Evidence) (f : String → Fact) :
    ((review check_46977e581c83_4 e).1 = .recorded ↔
      check_46977e581c83_4.verbs ≠ [] ∧ e.scope check_46977e581c83_4.context = .yes ∧
      e.sameSubject check_46977e581c83_4.subject = .yes ∧
      ∀ v ∈ check_46977e581c83_4.verbs, e.measure v check_46977e581c83_4.subject = .yes) ∧
    review check_46977e581c83_4 {e with outcome := f} = ((review check_46977e581c83_4 e).1, f check_46977e581c83_4.subject) :=
  ⟨recorded_iff check_46977e581c83_4 e, outcome_independent check_46977e581c83_4 e f⟩
example : tests check_46977e581c83_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第三十条（节选）　城市管理行政执法实行网格化，通过划定网格区域明确管理对象、管理标准以及责任人，准确掌握城市管理情况，及时发现和查处违法行为。
制度和政策行动的记录与成效分核
-/
def check_d5683fd7101c_30 : Rule :=
  ⟨"城市管理行政执法", ["实行"], "网格化，通过划定网格区域明确管理对象、管理标准以及责任人，准确掌握城市管理情况，及时发现和查处违法行为"⟩
theorem rule_d5683fd7101c_30 (e : Evidence) (f : String → Fact) :
    ((review check_d5683fd7101c_30 e).1 = .recorded ↔
      check_d5683fd7101c_30.verbs ≠ [] ∧ e.scope check_d5683fd7101c_30.context = .yes ∧
      e.sameSubject check_d5683fd7101c_30.subject = .yes ∧
      ∀ v ∈ check_d5683fd7101c_30.verbs, e.measure v check_d5683fd7101c_30.subject = .yes) ∧
    review check_d5683fd7101c_30 {e with outcome := f} = ((review check_d5683fd7101c_30 e).1, f check_d5683fd7101c_30.subject) :=
  ⟨recorded_iff check_d5683fd7101c_30 e, outcome_independent check_d5683fd7101c_30 e f⟩
example : tests check_d5683fd7101c_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第三条（节选）　基层社会治理应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则，强化系统治理、依法治理、综合治理、源头治理，健全自治、法治、德治相结合的基层治理体系，建设人人有责、人人尽责、人人享有的社会治理共同体。
核对同一事项的多项行动记录
-/
def check_39094a5725f9_3 : Rule :=
  ⟨"基层社会治理应当", ["坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则", "强化系统治理、依法治理、综合治理、源头治理", "健全自治、法治、德治相结合的基层治理体系", "建设人人有责、人人尽责、人人享有的社会治理共同体"]⟩
theorem rule_39094a5725f9_3 (e : Evidence) :
    (review check_39094a5725f9_3 e = .supported ↔
      check_39094a5725f9_3.actions ≠ [] ∧ e.scope check_39094a5725f9_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_39094a5725f9_3.actions, e.action s = .yes) ∧
    (review check_39094a5725f9_3 e = .gap ↔
      check_39094a5725f9_3.actions ≠ [] ∧ e.scope check_39094a5725f9_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_39094a5725f9_3.actions, e.action s = .no) :=
  outcomes check_39094a5725f9_3 e
example : tests check_39094a5725f9_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第十条（节选）　报刊、广播、电视、网络等媒体应当广泛开展基层社会治理宣传报道，加强舆论引导，积极营造全社会共同关心、支持和参与基层社会治理的氛围。
核对同一事项的多项行动记录
-/
def check_39094a5725f9_10 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体应当", ["广泛开展基层社会治理宣传报道", "加强舆论引导", "积极营造全社会共同关心、支持和参与基层社会治理的氛围"]⟩
theorem rule_39094a5725f9_10 (e : Evidence) :
    (review check_39094a5725f9_10 e = .supported ↔
      check_39094a5725f9_10.actions ≠ [] ∧ e.scope check_39094a5725f9_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_39094a5725f9_10.actions, e.action s = .yes) ∧
    (review check_39094a5725f9_10 e = .gap ↔
      check_39094a5725f9_10.actions ≠ [] ∧ e.scope check_39094a5725f9_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_39094a5725f9_10.actions, e.action s = .no) :=
  outcomes check_39094a5725f9_10 e
example : tests check_39094a5725f9_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第十六条（节选）　报刊、广播、电视、通讯、网络等媒体应当发挥舆论引导和监督作用，开展控制吸烟公益宣传活动，发布公益广告。
核对同一事项的多项行动记录
-/
def check_5201e509f8de_16 : Rule :=
  ⟨"报刊、广播、电视、通讯、网络等媒体应当", ["发挥舆论引导和监督作用", "开展控制吸烟公益宣传活动", "发布公益广告"]⟩
theorem rule_5201e509f8de_16 (e : Evidence) :
    (review check_5201e509f8de_16 e = .supported ↔
      check_5201e509f8de_16.actions ≠ [] ∧ e.scope check_5201e509f8de_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5201e509f8de_16.actions, e.action s = .yes) ∧
    (review check_5201e509f8de_16 e = .gap ↔
      check_5201e509f8de_16.actions ≠ [] ∧ e.scope check_5201e509f8de_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5201e509f8de_16.actions, e.action s = .no) :=
  outcomes check_5201e509f8de_16 e
example : tests check_5201e509f8de_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第十五条（节选）　本市应当逐步提高大连空港国内外航线覆盖率和航班密度，提升直航比例，发展区域支线市场，强化联程中转运输服务能力。
核对同一事项的多项行动记录
-/
def check_701ef0267459_15 : Rule :=
  ⟨"本市应当", ["逐步提高大连空港国内外航线覆盖率和航班密度", "提升直航比例", "发展区域支线市场", "强化联程中转运输服务能力"]⟩
theorem rule_701ef0267459_15 (e : Evidence) :
    (review check_701ef0267459_15 e = .supported ↔
      check_701ef0267459_15.actions ≠ [] ∧ e.scope check_701ef0267459_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_701ef0267459_15.actions, e.action s = .yes) ∧
    (review check_701ef0267459_15 e = .gap ↔
      check_701ef0267459_15.actions ≠ [] ∧ e.scope check_701ef0267459_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_701ef0267459_15.actions, e.action s = .no) :=
  outcomes check_701ef0267459_15 e
example : tests check_701ef0267459_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第四条（节选）　开发、利用、节约、保护水资源，应当全面规划、统筹兼顾、标本兼治、综合利用、讲求效益，协调好生活、生产经营和生态环境用水。
核对同一事项的多项行动记录
-/
def check_0e48293ea89e_4 : Rule :=
  ⟨"开发、利用、节约、保护水资源，应当", ["全面规划、统筹兼顾、标本兼治、综合利用、讲求效益", "协调好生活、生产经营和生态环境用水"]⟩
theorem rule_0e48293ea89e_4 (e : Evidence) :
    (review check_0e48293ea89e_4 e = .supported ↔
      check_0e48293ea89e_4.actions ≠ [] ∧ e.scope check_0e48293ea89e_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0e48293ea89e_4.actions, e.action s = .yes) ∧
    (review check_0e48293ea89e_4 e = .gap ↔
      check_0e48293ea89e_4.actions ≠ [] ∧ e.scope check_0e48293ea89e_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0e48293ea89e_4.actions, e.action s = .no) :=
  outcomes check_0e48293ea89e_4 e
example : tests check_0e48293ea89e_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

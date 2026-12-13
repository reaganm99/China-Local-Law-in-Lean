import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十五条（节选）　根据需要，也可以召开联组会议或者全体会议，对地方性法规草案中的主要问题进行讨论。
可选行为记录
-/
def check_9a8ce6c14dde_35 : Rule :=
  ⟨"根据需要，也", "召开联组会议或者全体会议，对地方性法规草案中的主要问题进行讨论", .ordinary⟩
theorem rule_9a8ce6c14dde_35 (e : Evidence) :
    (review check_9a8ce6c14dde_35 e = success check_9a8ce6c14dde_35.mode ↔
      e.scope check_9a8ce6c14dde_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9a8ce6c14dde_35 e = .yes ∧ e.actionRecord check_9a8ce6c14dde_35.action = .yes) ∧
    (review check_9a8ce6c14dde_35 e = .unused ↔
      e.scope check_9a8ce6c14dde_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9a8ce6c14dde_35 e, unused_iff check_9a8ce6c14dde_35 e⟩
example : tests check_9a8ce6c14dde_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第四十六条（节选）　地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，可以暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究。
暂缓表决记录
-/
def check_9a8ce6c14dde_46 : Rule :=
  ⟨"地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，", "暂不付表决，交法制委员会和有关的专门委员会或者常务委员会有关工作机构进一步研究", .deferVote⟩
theorem rule_9a8ce6c14dde_46 (e : Evidence) :
    (review check_9a8ce6c14dde_46 e = success check_9a8ce6c14dde_46.mode ↔
      e.scope check_9a8ce6c14dde_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9a8ce6c14dde_46 e = .yes ∧ e.actionRecord check_9a8ce6c14dde_46.action = .yes) ∧
    (review check_9a8ce6c14dde_46 e = .unused ↔
      e.scope check_9a8ce6c14dde_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9a8ce6c14dde_46 e, unused_iff check_9a8ce6c14dde_46 e⟩
example : tests check_9a8ce6c14dde_46 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第十五条（节选）　在城镇综合客运枢纽以及其他可以实现自备车与公共交通换乘的地段，规划建设停车场，方便市民停车和换乘。
可选行为记录
-/
def check_445459cded0a_15 : Rule :=
  ⟨"在城镇综合客运枢纽以及其他", "实现自备车与公共交通换乘的地段，规划建设停车场，方便市民停车和换乘", .ordinary⟩
theorem rule_445459cded0a_15 (e : Evidence) :
    (review check_445459cded0a_15 e = success check_445459cded0a_15.mode ↔
      e.scope check_445459cded0a_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_445459cded0a_15 e = .yes ∧ e.actionRecord check_445459cded0a_15.action = .yes) ∧
    (review check_445459cded0a_15 e = .unused ↔
      e.scope check_445459cded0a_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_445459cded0a_15 e, unused_iff check_445459cded0a_15 e⟩
example : tests check_445459cded0a_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第十二条（节选）　农村牧区人居环境治理基础设施根据需要可以跨区域共建共享，避免重复建设，降低治理成本。
可选行为记录
-/
def check_1a31f5ffe9b1_12 : Rule :=
  ⟨"农村牧区人居环境治理基础设施根据需要", "跨区域共建共享，避免重复建设，降低治理成本", .ordinary⟩
theorem rule_1a31f5ffe9b1_12 (e : Evidence) :
    (review check_1a31f5ffe9b1_12 e = success check_1a31f5ffe9b1_12.mode ↔
      e.scope check_1a31f5ffe9b1_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1a31f5ffe9b1_12 e = .yes ∧ e.actionRecord check_1a31f5ffe9b1_12.action = .yes) ∧
    (review check_1a31f5ffe9b1_12 e = .unused ↔
      e.scope check_1a31f5ffe9b1_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1a31f5ffe9b1_12 e, unused_iff check_1a31f5ffe9b1_12 e⟩
example : tests check_1a31f5ffe9b1_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

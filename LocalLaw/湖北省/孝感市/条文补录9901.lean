import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第四十条（节选）　法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议。
暂缓表决记录
-/
def check_94b268257578_40 : Rule :=
  ⟨"法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，", "暂不付表决，交法制委员会和有关专门委员会进一步审议", .deferVote⟩
theorem rule_94b268257578_40 (e : Evidence) :
    (review check_94b268257578_40 e = success check_94b268257578_40.mode ↔
      e.scope check_94b268257578_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_94b268257578_40 e = .yes ∧ e.actionRecord check_94b268257578_40.action = .yes) ∧
    (review check_94b268257578_40 e = .unused ↔
      e.scope check_94b268257578_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_94b268257578_40 e, unused_iff check_94b268257578_40 e⟩
example : tests check_94b268257578_40 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第八条（节选）　加装人可以书面委托业主代表、电梯企业、设计施工单位、物业服务企业等，办理加装电梯相关事项。
可选行为记录
-/
def check_20238084f8b0_8 : Rule :=
  ⟨"加装人", "书面委托业主代表、电梯企业、设计施工单位、物业服务企业等，办理加装电梯相关事项", .ordinary⟩
theorem rule_20238084f8b0_8 (e : Evidence) :
    (review check_20238084f8b0_8 e = success check_20238084f8b0_8.mode ↔
      e.scope check_20238084f8b0_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_20238084f8b0_8 e = .yes ∧ e.actionRecord check_20238084f8b0_8.action = .yes) ∧
    (review check_20238084f8b0_8 e = .unused ↔
      e.scope check_20238084f8b0_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_20238084f8b0_8 e, unused_iff check_20238084f8b0_8 e⟩
example : tests check_20238084f8b0_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第十五条（节选）　本条例施行前已申领临时号牌的不符合强制性国家标准的电动自行车，在规定的过渡期内可以上道路行驶。
可选行为记录
-/
def check_7637e0731276_15 : Rule :=
  ⟨"本条例施行前已申领临时号牌的不符合强制性国家标准的电动自行车，在规定的过渡期内", "上道路行驶", .ordinary⟩
theorem rule_7637e0731276_15 (e : Evidence) :
    (review check_7637e0731276_15 e = success check_7637e0731276_15.mode ↔
      e.scope check_7637e0731276_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7637e0731276_15 e = .yes ∧ e.actionRecord check_7637e0731276_15.action = .yes) ∧
    (review check_7637e0731276_15 e = .unused ↔
      e.scope check_7637e0731276_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7637e0731276_15 e, unused_iff check_7637e0731276_15 e⟩
example : tests check_7637e0731276_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

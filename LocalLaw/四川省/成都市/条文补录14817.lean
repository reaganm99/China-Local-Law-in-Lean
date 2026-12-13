import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第十八条（节选）　物业管理区域内的市政配套设施和场地，由有关管理部门负责管理维护并设置明显标识，任何单位和个人不得变更、占用、损毁市政配套设施和场地、标识，不得妨碍市政配套设施的维护管理。
同句分段核对禁止与禁止
-/
def check_82d30cd49249_18 : Rule :=
  ⟨⟨"物业管理区域内的市政配套设施和场地，由有关管理部门负责管理维护并设置明显标识，任何单位和个人", .ban, "变更、占用、损毁市政配套设施和场地、标识"⟩, ⟨"", .ban, "妨碍市政配套设施的维护管理"⟩⟩
theorem rule_82d30cd49249_18 (a b : Evidence) :
    review check_82d30cd49249_18 a b =
      (interpret check_82d30cd49249_18.first.mode .yes, interpret check_82d30cd49249_18.second.mode .yes) ↔
      (a.applies check_82d30cd49249_18.first = .yes ∧ a.occurrence check_82d30cd49249_18.first = .yes) ∧
      (b.applies check_82d30cd49249_18.second = .yes ∧ b.occurrence check_82d30cd49249_18.second = .yes) :=
  review_iff check_82d30cd49249_18 a b
example : tests check_82d30cd49249_18 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement

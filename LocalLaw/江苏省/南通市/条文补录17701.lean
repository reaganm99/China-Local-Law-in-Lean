import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第四十九条（节选）　在城市道路规划红线与建筑物之间开放式场地上的停车泊位停车的，应当按照停车种类、停车方向、停车标线有序停车，车身不得超出停车泊位。
相邻行为分别核对义务与禁止
-/
def check_ce0b4a0c23b1_49 : Rule :=
  ⟨⟨"在城市道路规划红线与建筑物之间开放式场地上的停车泊位停车的，", .duty, "按照停车种类、停车方向、停车标线有序停车"⟩, ⟨"车身", .ban, "超出停车泊位"⟩⟩
theorem rule_ce0b4a0c23b1_49 (a b : Evidence) :
    review check_ce0b4a0c23b1_49 a b =
      (interpret check_ce0b4a0c23b1_49.first.mode .yes, interpret check_ce0b4a0c23b1_49.second.mode .yes) ↔
      (a.applies check_ce0b4a0c23b1_49.first = .yes ∧ a.occurrence check_ce0b4a0c23b1_49.first = .yes) ∧
      (b.applies check_ce0b4a0c23b1_49.second = .yes ∧ b.occurrence check_ce0b4a0c23b1_49.second = .yes) :=
  review_iff check_ce0b4a0c23b1_49 a b
example : tests check_ce0b4a0c23b1_49 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

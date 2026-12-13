import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第三十四条（节选）　经业主共同决定，维修资金可以用于电梯、屋顶、外墙、无障碍设施等共有部分的维修、更新和改造，不得挪作他用。
同句分段核对可选行为与禁止
-/
def check_b1a783e046e3_34 : Rule :=
  ⟨⟨"经业主共同决定，维修资金", .option, "用于电梯、屋顶、外墙、无障碍设施等共有部分的维修、更新和改造"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_b1a783e046e3_34 (a b : Evidence) :
    review check_b1a783e046e3_34 a b =
      (interpret check_b1a783e046e3_34.first.mode .yes, interpret check_b1a783e046e3_34.second.mode .yes) ↔
      (a.applies check_b1a783e046e3_34.first = .yes ∧ a.occurrence check_b1a783e046e3_34.first = .yes) ∧
      (b.applies check_b1a783e046e3_34.second = .yes ∧ b.occurrence check_b1a783e046e3_34.second = .yes) :=
  review_iff check_b1a783e046e3_34 a b
example : tests check_b1a783e046e3_34 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement

import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第二十条（节选）　调配的资金、物资应当用于抗灾救灾，任何单位和个人不得截留、挪用。
同句分段核对义务与禁止
-/
def check_3b05063f65c1_20 : Rule :=
  ⟨⟨"调配的资金、物资", .duty, "用于抗灾救灾"⟩, ⟨"任何单位和个人", .ban, "截留、挪用"⟩⟩
theorem rule_3b05063f65c1_20 (a b : Evidence) :
    review check_3b05063f65c1_20 a b =
      (interpret check_3b05063f65c1_20.first.mode .yes, interpret check_3b05063f65c1_20.second.mode .yes) ↔
      (a.applies check_3b05063f65c1_20.first = .yes ∧ a.occurrence check_3b05063f65c1_20.first = .yes) ∧
      (b.applies check_3b05063f65c1_20.second = .yes ∧ b.occurrence check_3b05063f65c1_20.second = .yes) :=
  review_iff check_3b05063f65c1_20 a b
example : tests check_3b05063f65c1_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

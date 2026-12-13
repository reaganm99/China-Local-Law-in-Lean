import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五十七条（节选）　法律援助机构应当指派熟悉未成年人身心特点的律师为未成年人提供法律援助；未成年被害人为女性的，应当指派女性律师。
同句分段核对义务与义务
-/
def check_1885527c062b_57 : Rule :=
  ⟨⟨"法律援助机构", .duty, "指派熟悉未成年人身心特点的律师为未成年人提供法律援助"⟩, ⟨"未成年被害人为女性的，", .duty, "指派女性律师"⟩⟩
theorem rule_1885527c062b_57 (a b : Evidence) :
    review check_1885527c062b_57 a b =
      (interpret check_1885527c062b_57.first.mode .yes, interpret check_1885527c062b_57.second.mode .yes) ↔
      (a.applies check_1885527c062b_57.first = .yes ∧ a.occurrence check_1885527c062b_57.first = .yes) ∧
      (b.applies check_1885527c062b_57.second = .yes ∧ b.occurrence check_1885527c062b_57.second = .yes) :=
  review_iff check_1885527c062b_57 a b
example : tests check_1885527c062b_57 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

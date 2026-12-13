import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第十四条（节选）　涉及河道的各类专项规划应当和河道保护与管理规划相衔接，有关部门在编制专项规划时应当征求水行政主管部门的意见。
同句分段核对义务与义务
-/
def check_1804721f0bae_14 : Rule :=
  ⟨⟨"涉及河道的各类专项规划", .duty, "和河道保护与管理规划相衔接"⟩, ⟨"有关部门在编制专项规划时", .duty, "征求水行政主管部门的意见"⟩⟩
theorem rule_1804721f0bae_14 (a b : Evidence) :
    review check_1804721f0bae_14 a b =
      (interpret check_1804721f0bae_14.first.mode .yes, interpret check_1804721f0bae_14.second.mode .yes) ↔
      (a.applies check_1804721f0bae_14.first = .yes ∧ a.occurrence check_1804721f0bae_14.first = .yes) ∧
      (b.applies check_1804721f0bae_14.second = .yes ∧ b.occurrence check_1804721f0bae_14.second = .yes) :=
  review_iff check_1804721f0bae_14 a b
example : tests check_1804721f0bae_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

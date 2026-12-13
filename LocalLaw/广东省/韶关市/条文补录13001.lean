import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当组织和鼓励志愿者参与红色资源保护和宣传工作，提供必要的物质帮助，对作出突出贡献的志愿者可以给予奖励。
同句分段核对义务与可选行为
-/
def check_6ed8869a1378_29 : Rule :=
  ⟨⟨"市、县（市、区）人民政府", .duty, "组织和鼓励志愿者参与红色资源保护和宣传工作，提供必要的物质帮助"⟩, ⟨"对作出突出贡献的志愿者", .option, "给予奖励"⟩⟩
theorem rule_6ed8869a1378_29 (a b : Evidence) :
    review check_6ed8869a1378_29 a b =
      (interpret check_6ed8869a1378_29.first.mode .yes, interpret check_6ed8869a1378_29.second.mode .yes) ↔
      (a.applies check_6ed8869a1378_29.first = .yes ∧ a.occurrence check_6ed8869a1378_29.first = .yes) ∧
      (b.applies check_6ed8869a1378_29.second = .yes ∧ b.occurrence check_6ed8869a1378_29.second = .yes) :=
  review_iff check_6ed8869a1378_29 a b
example : tests check_6ed8869a1378_29 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement

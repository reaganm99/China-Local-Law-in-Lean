import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第十条（节选）　居家社区养老服务用房应当优先设置于一层、二层，并设置独立出入口，配备室外活动场地，不得设置在地下室、半地下室和夹层。
并列分句核对义务与禁止
-/
def check_31f37b2dcf2a_10 : Rule :=
  ⟨⟨"居家社区养老服务用房", .duty, "优先设置于一层、二层，并设置独立出入口，配备室外活动场地"⟩, ⟨"", .ban, "设置在地下室、半地下室和夹层"⟩⟩
theorem rule_31f37b2dcf2a_10 (a b : Evidence) :
    review check_31f37b2dcf2a_10 a b =
      (interpret check_31f37b2dcf2a_10.first.mode .yes, interpret check_31f37b2dcf2a_10.second.mode .yes) ↔
      (a.applies check_31f37b2dcf2a_10.first = .yes ∧ a.occurrence check_31f37b2dcf2a_10.first = .yes) ∧
      (b.applies check_31f37b2dcf2a_10.second = .yes ∧ b.occurrence check_31f37b2dcf2a_10.second = .yes) :=
  review_iff check_31f37b2dcf2a_10 a b
example : tests check_31f37b2dcf2a_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第六条（节选）　养犬人应当依法养犬、文明养犬，不得损害他人的合法权益。
同句分段核对义务与禁止
-/
def check_9dc1ad2a1490_6 : Rule :=
  ⟨⟨"养犬人", .duty, "依法养犬、文明养犬"⟩, ⟨"", .ban, "损害他人的合法权益"⟩⟩
theorem rule_9dc1ad2a1490_6 (a b : Evidence) :
    review check_9dc1ad2a1490_6 a b =
      (interpret check_9dc1ad2a1490_6.first.mode .yes, interpret check_9dc1ad2a1490_6.second.mode .yes) ↔
      (a.applies check_9dc1ad2a1490_6.first = .yes ∧ a.occurrence check_9dc1ad2a1490_6.first = .yes) ∧
      (b.applies check_9dc1ad2a1490_6.second = .yes ∧ b.occurrence check_9dc1ad2a1490_6.second = .yes) :=
  review_iff check_9dc1ad2a1490_6 a b
example : tests check_9dc1ad2a1490_6 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

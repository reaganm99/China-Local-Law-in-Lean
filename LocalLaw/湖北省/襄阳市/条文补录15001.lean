import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第十四条（节选）　互联网群组、平台的建立者、管理者应当履行管理责任，加强网络管理和治理，规范信息发布等网络行为，互联网上网服务营业场所不得接纳未成年人进入。
同句分段核对义务与禁止
-/
def check_67eb48eeb82e_14 : Rule :=
  ⟨⟨"互联网群组、平台的建立者、管理者", .duty, "履行管理责任，加强网络管理和治理，规范信息发布等网络行为"⟩, ⟨"互联网上网服务营业场所", .ban, "接纳未成年人进入"⟩⟩
theorem rule_67eb48eeb82e_14 (a b : Evidence) :
    review check_67eb48eeb82e_14 a b =
      (interpret check_67eb48eeb82e_14.first.mode .yes, interpret check_67eb48eeb82e_14.second.mode .yes) ↔
      (a.applies check_67eb48eeb82e_14.first = .yes ∧ a.occurrence check_67eb48eeb82e_14.first = .yes) ∧
      (b.applies check_67eb48eeb82e_14.second = .yes ∧ b.occurrence check_67eb48eeb82e_14.second = .yes) :=
  review_iff check_67eb48eeb82e_14 a b
example : tests check_67eb48eeb82e_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

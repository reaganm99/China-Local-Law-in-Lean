import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第十条（节选）　建（构）筑物拆除，除应当遵守本条例第九条相关规定外，拆除时应当采取有效抑尘的洒水、喷淋等措施；
相邻行为分别核对义务与义务
-/
def check_331a29eef70e_10 : Rule :=
  ⟨⟨"建（构）筑物拆除，除", .duty, "遵守本条例第九条相关规定外"⟩, ⟨"拆除时", .duty, "采取有效抑尘的洒水、喷淋等措施"⟩⟩
theorem rule_331a29eef70e_10 (a b : Evidence) :
    review check_331a29eef70e_10 a b =
      (interpret check_331a29eef70e_10.first.mode .yes, interpret check_331a29eef70e_10.second.mode .yes) ↔
      (a.applies check_331a29eef70e_10.first = .yes ∧ a.occurrence check_331a29eef70e_10.first = .yes) ∧
      (b.applies check_331a29eef70e_10.second = .yes ∧ b.occurrence check_331a29eef70e_10.second = .yes) :=
  review_iff check_331a29eef70e_10 a b
example : tests check_331a29eef70e_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

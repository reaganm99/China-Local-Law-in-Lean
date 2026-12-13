import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第十六条（节选）　公民应当依法表达诉求，维护自身权益，不得扰乱医院、学校和企业等正常的医疗、教学和经营秩序。
并列分句核对义务与禁止
-/
def check_7ba15b4c85b7_16 : Rule :=
  ⟨⟨"公民", .duty, "依法表达诉求，维护自身权益"⟩, ⟨"", .ban, "扰乱医院、学校和企业等正常的医疗、教学和经营秩序"⟩⟩
theorem rule_7ba15b4c85b7_16 (a b : Evidence) :
    review check_7ba15b4c85b7_16 a b =
      (interpret check_7ba15b4c85b7_16.first.mode .yes, interpret check_7ba15b4c85b7_16.second.mode .yes) ↔
      (a.applies check_7ba15b4c85b7_16.first = .yes ∧ a.occurrence check_7ba15b4c85b7_16.first = .yes) ∧
      (b.applies check_7ba15b4c85b7_16.second = .yes ∧ b.occurrence check_7ba15b4c85b7_16.second = .yes) :=
  review_iff check_7ba15b4c85b7_16 a b
example : tests check_7ba15b4c85b7_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第十五条（节选）　公民有权按照自己的意愿参加或者不参加依法举行的集会、游行、示威，任何人不得以任何方式胁迫他人参加。
并列分句核对权利与禁止
-/
def check_17611a428358_15 : Rule :=
  ⟨⟨"公民", .right, "按照自己的意愿参加或者不参加依法举行的集会、游行、示威"⟩, ⟨"任何人", .ban, "以任何方式胁迫他人参加"⟩⟩
theorem rule_17611a428358_15 (a b : Evidence) :
    review check_17611a428358_15 a b =
      (interpret check_17611a428358_15.first.mode .yes, interpret check_17611a428358_15.second.mode .yes) ↔
      (a.applies check_17611a428358_15.first = .yes ∧ a.occurrence check_17611a428358_15.first = .yes) ∧
      (b.applies check_17611a428358_15.second = .yes ∧ b.occurrence check_17611a428358_15.second = .yes) :=
  review_iff check_17611a428358_15 a b
example : tests check_17611a428358_15 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

end LocalLaw.Supplement

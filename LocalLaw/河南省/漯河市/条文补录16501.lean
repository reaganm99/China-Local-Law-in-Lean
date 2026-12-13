import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第二十条（节选）　公民应当依法表达诉求，维护自身合法权益，不得扰乱医院、学校和企业等单位正常的医疗、教学和生产经营秩序。
并列分句核对义务与禁止
-/
def check_85561b286fe0_20 : Rule :=
  ⟨⟨"公民", .duty, "依法表达诉求，维护自身合法权益"⟩, ⟨"", .ban, "扰乱医院、学校和企业等单位正常的医疗、教学和生产经营秩序"⟩⟩
theorem rule_85561b286fe0_20 (a b : Evidence) :
    review check_85561b286fe0_20 a b =
      (interpret check_85561b286fe0_20.first.mode .yes, interpret check_85561b286fe0_20.second.mode .yes) ↔
      (a.applies check_85561b286fe0_20.first = .yes ∧ a.occurrence check_85561b286fe0_20.first = .yes) ∧
      (b.applies check_85561b286fe0_20.second = .yes ∧ b.occurrence check_85561b286fe0_20.second = .yes) :=
  review_iff check_85561b286fe0_20 a b
example : tests check_85561b286fe0_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

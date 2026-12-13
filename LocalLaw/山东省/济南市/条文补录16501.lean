import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第十条（节选）　公民可以按照自己的意愿依法参加或者不参加集会、游行、示威，任何人不得以任何方式胁迫他人参加或者不参加。
并列分句核对可选行为与禁止
-/
def check_e679374f2202_10 : Rule :=
  ⟨⟨"公民", .option, "按照自己的意愿依法参加或者不参加集会、游行、示威"⟩, ⟨"任何人", .ban, "以任何方式胁迫他人参加或者不参加"⟩⟩
theorem rule_e679374f2202_10 (a b : Evidence) :
    review check_e679374f2202_10 a b =
      (interpret check_e679374f2202_10.first.mode .yes, interpret check_e679374f2202_10.second.mode .yes) ↔
      (a.applies check_e679374f2202_10.first = .yes ∧ a.occurrence check_e679374f2202_10.first = .yes) ∧
      (b.applies check_e679374f2202_10.second = .yes ∧ b.occurrence check_e679374f2202_10.second = .yes) :=
  review_iff check_e679374f2202_10 a b
example : tests check_e679374f2202_10 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第五条（节选）　既有多层住宅增设电梯应当在居住用地范围内，并且满足城市规划、消防间距、日照间距及安全疏散等要求，不得影响住宅小区相邻业主的通行方便与安全，保持电梯与住宅小区景观的和谐统一。
并列分句核对义务与禁止
-/
def check_42993a6cb260_5 : Rule :=
  ⟨⟨"既有多层住宅增设电梯", .duty, "在居住用地范围内，并且满足城市规划、消防间距、日照间距及安全疏散等要求"⟩, ⟨"", .ban, "影响住宅小区相邻业主的通行方便与安全，保持电梯与住宅小区景观的和谐统一"⟩⟩
theorem rule_42993a6cb260_5 (a b : Evidence) :
    review check_42993a6cb260_5 a b =
      (interpret check_42993a6cb260_5.first.mode .yes, interpret check_42993a6cb260_5.second.mode .yes) ↔
      (a.applies check_42993a6cb260_5.first = .yes ∧ a.occurrence check_42993a6cb260_5.first = .yes) ∧
      (b.applies check_42993a6cb260_5.second = .yes ∧ b.occurrence check_42993a6cb260_5.second = .yes) :=
  review_iff check_42993a6cb260_5 a b
example : tests check_42993a6cb260_5 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第二十条（节选）　公民应当文明上网，自觉抵制网络暴力，不得编造、发布、传播虚假、低俗、淫秽、暴力等不良信息。
先义务后禁止分句核对
-/
def check_70d7f58dc077_20 : Rule :=
  ⟨⟨"公民", .must, "文明上网，自觉抵制网络暴力"⟩, ⟨"公民", .mustNot, "编造、发布、传播虚假、低俗、淫秽、暴力等不良信息"⟩⟩
theorem rule_70d7f58dc077_20 (e : Evidence) :
    review check_70d7f58dc077_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_70d7f58dc077_20.first = .yes ∧ e.happened true check_70d7f58dc077_20.first = desired .must) ∧
      (e.applies false check_70d7f58dc077_20.second = .yes ∧ e.happened false check_70d7f58dc077_20.second = desired .mustNot) :=
  both_iff check_70d7f58dc077_20 e
example : tests check_70d7f58dc077_20 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

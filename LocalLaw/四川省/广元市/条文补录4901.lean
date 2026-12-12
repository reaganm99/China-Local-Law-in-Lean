import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第十五条（节选）　施工图审查机构应当对施工图设计的海绵城市建设专篇进行审查，未达到海绵城市建设相关标准和技术规范的，不得出具施工图审查合格报告；
先义务后禁止分句核对
-/
def check_f0810309e45a_15 : Rule :=
  ⟨⟨"施工图审查机构", .must, "对施工图设计的海绵城市建设专篇进行审查，未达到海绵城市建设相关标准和技术规范的"⟩, ⟨"施工图审查机构", .mustNot, "出具施工图审查合格报告"⟩⟩
theorem rule_f0810309e45a_15 (e : Evidence) :
    review check_f0810309e45a_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f0810309e45a_15.first = .yes ∧ e.happened true check_f0810309e45a_15.first = desired .must) ∧
      (e.applies false check_f0810309e45a_15.second = .yes ∧ e.happened false check_f0810309e45a_15.second = desired .mustNot) :=
  both_iff check_f0810309e45a_15 e
example : tests check_f0810309e45a_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

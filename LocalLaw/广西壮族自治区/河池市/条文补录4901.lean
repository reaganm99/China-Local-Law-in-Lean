import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第二十八条（节选）　再生资源回收站（点）经营者应当设置围墙（挡），采取覆盖等措施，保持收储场所及周围环境的卫生、整洁，不得有碍市容、污染环境。
先义务后禁止分句核对
-/
def check_95c5dd905a4d_28 : Rule :=
  ⟨⟨"再生资源回收站（点）经营者", .must, "设置围墙（挡），采取覆盖等措施，保持收储场所及周围环境的卫生、整洁"⟩, ⟨"再生资源回收站（点）经营者", .mustNot, "有碍市容、污染环境"⟩⟩
theorem rule_95c5dd905a4d_28 (e : Evidence) :
    review check_95c5dd905a4d_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_95c5dd905a4d_28.first = .yes ∧ e.happened true check_95c5dd905a4d_28.first = desired .must) ∧
      (e.applies false check_95c5dd905a4d_28.second = .yes ∧ e.happened false check_95c5dd905a4d_28.second = desired .mustNot) :=
  both_iff check_95c5dd905a4d_28 e
example : tests check_95c5dd905a4d_28 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

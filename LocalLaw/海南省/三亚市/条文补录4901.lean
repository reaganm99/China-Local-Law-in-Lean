import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第二十五条（节选）　公园内商业服务摊点的经营者应当依法经营，遵守公园管理规章制度，不得违反规划设置商业服务摊点，或者擅自搭建经营设施、扩大经营面积。
先义务后禁止分句核对
-/
def check_e0227a6c11db_25 : Rule :=
  ⟨⟨"公园内商业服务摊点的经营者", .must, "依法经营，遵守公园管理规章制度"⟩, ⟨"公园内商业服务摊点的经营者", .mustNot, "违反规划设置商业服务摊点，或者擅自搭建经营设施、扩大经营面积"⟩⟩
theorem rule_e0227a6c11db_25 (e : Evidence) :
    review check_e0227a6c11db_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e0227a6c11db_25.first = .yes ∧ e.happened true check_e0227a6c11db_25.first = desired .must) ∧
      (e.applies false check_e0227a6c11db_25.second = .yes ∧ e.happened false check_e0227a6c11db_25.second = desired .mustNot) :=
  both_iff check_e0227a6c11db_25 e
example : tests check_e0227a6c11db_25 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

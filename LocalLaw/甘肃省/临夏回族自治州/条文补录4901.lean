import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第二十四条（节选）　住宅物业的建设单位应当在规划报建图中明确标明物业服务用房的位置和面积，并纳入建设计划，同步设计、同步施工、同步交付使用，不得出售或者改变用途。
先义务后禁止分句核对
-/
def check_964f80f2700f_24 : Rule :=
  ⟨⟨"住宅物业的建设单位", .must, "在规划报建图中明确标明物业服务用房的位置和面积，并纳入建设计划，同步设计、同步施工、同步交付使用"⟩, ⟨"住宅物业的建设单位", .mustNot, "出售或者改变用途"⟩⟩
theorem rule_964f80f2700f_24 (e : Evidence) :
    review check_964f80f2700f_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_964f80f2700f_24.first = .yes ∧ e.happened true check_964f80f2700f_24.first = desired .must) ∧
      (e.applies false check_964f80f2700f_24.second = .yes ∧ e.happened false check_964f80f2700f_24.second = desired .mustNot) :=
  both_iff check_964f80f2700f_24 e
example : tests check_964f80f2700f_24 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

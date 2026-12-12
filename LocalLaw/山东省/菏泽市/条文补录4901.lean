import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第十八条（节选）　前期物业服务人应当按季度将收益资金收支明细在物业服务区域的显著位置予以公示。街道办事处或者乡镇人民政府应当加强对收益资金收支情况的监督管理。
两项义务分句核对
-/
def check_1eda1e2d04f7_18 : Rule :=
  ⟨⟨"前期物业服务人", .must, "按季度将收益资金收支明细在物业服务区域的显著位置予以公示"⟩, ⟨"街道办事处或者乡镇人民政府", .must, "加强对收益资金收支情况的监督管理"⟩⟩
theorem rule_1eda1e2d04f7_18 (e : Evidence) :
    review check_1eda1e2d04f7_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1eda1e2d04f7_18.first = .yes ∧ e.happened true check_1eda1e2d04f7_18.first = desired .must) ∧
      (e.applies false check_1eda1e2d04f7_18.second = .yes ∧ e.happened false check_1eda1e2d04f7_18.second = desired .must) :=
  both_iff check_1eda1e2d04f7_18 e
example : tests check_1eda1e2d04f7_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

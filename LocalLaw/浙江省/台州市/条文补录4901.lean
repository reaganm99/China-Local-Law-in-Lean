import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第四十三条（节选）　业主、非业主使用人应当按照法律、法规和有关规定分类投放生活垃圾。物业服务人、业主委员会、社区居民委员会应当履行法律、法规规定的生活垃圾分类管理职责。
两项义务分句核对
-/
def check_2a6797460486_43 : Rule :=
  ⟨⟨"业主、非业主使用人", .must, "按照法律、法规和有关规定分类投放生活垃圾"⟩, ⟨"物业服务人、业主委员会、社区居民委员会", .must, "履行法律、法规规定的生活垃圾分类管理职责"⟩⟩
theorem rule_2a6797460486_43 (e : Evidence) :
    review check_2a6797460486_43 e = (.satisfied, .satisfied) ↔
      (e.applies true check_2a6797460486_43.first = .yes ∧ e.happened true check_2a6797460486_43.first = desired .must) ∧
      (e.applies false check_2a6797460486_43.second = .yes ∧ e.happened false check_2a6797460486_43.second = desired .must) :=
  both_iff check_2a6797460486_43 e
example : tests check_2a6797460486_43 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

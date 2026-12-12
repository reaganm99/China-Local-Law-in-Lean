import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四十三条（节选）　农家乐、民宿经营者应当依照有关法律、法规取得相关审批手续，对产生的生活垃圾、污水按照规定设置收集、处理装置，不得随意排放。
先义务后禁止分句核对
-/
def check_0373655375c3_43 : Rule :=
  ⟨⟨"农家乐、民宿经营者", .must, "依照有关法律、法规取得相关审批手续，对产生的生活垃圾、污水按照规定设置收集、处理装置"⟩, ⟨"农家乐、民宿经营者", .mustNot, "随意排放"⟩⟩
theorem rule_0373655375c3_43 (e : Evidence) :
    review check_0373655375c3_43 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0373655375c3_43.first = .yes ∧ e.happened true check_0373655375c3_43.first = desired .must) ∧
      (e.applies false check_0373655375c3_43.second = .yes ∧ e.happened false check_0373655375c3_43.second = desired .mustNot) :=
  both_iff check_0373655375c3_43 e
example : tests check_0373655375c3_43 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

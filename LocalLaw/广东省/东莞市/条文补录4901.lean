import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第二十三条（节选）　养犬人应当妥善管理和饲养犬只，不得因养犬干扰他人正常生产生活、影响公共秩序与安全或者破坏市容环境卫生。
先义务后禁止分句核对
-/
def check_f7977615917f_23 : Rule :=
  ⟨⟨"养犬人", .must, "妥善管理和饲养犬只"⟩, ⟨"养犬人", .mustNot, "因养犬干扰他人正常生产生活、影响公共秩序与安全或者破坏市容环境卫生"⟩⟩
theorem rule_f7977615917f_23 (e : Evidence) :
    review check_f7977615917f_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f7977615917f_23.first = .yes ∧ e.happened true check_f7977615917f_23.first = desired .must) ∧
      (e.applies false check_f7977615917f_23.second = .yes ∧ e.happened false check_f7977615917f_23.second = desired .mustNot) :=
  both_iff check_f7977615917f_23 e
example : tests check_f7977615917f_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

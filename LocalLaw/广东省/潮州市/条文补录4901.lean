import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第十九条（节选）　建设单位应当事先确定保护措施，保证红色文化资源保护单位的安全和完整，不得破坏其历史风貌。
先义务后禁止分句核对
-/
def check_c27a8ab3f674_19 : Rule :=
  ⟨⟨"建设单位", .must, "事先确定保护措施，保证红色文化资源保护单位的安全和完整"⟩, ⟨"建设单位", .mustNot, "破坏其历史风貌"⟩⟩
theorem rule_c27a8ab3f674_19 (e : Evidence) :
    review check_c27a8ab3f674_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c27a8ab3f674_19.first = .yes ∧ e.happened true check_c27a8ab3f674_19.first = desired .must) ∧
      (e.applies false check_c27a8ab3f674_19.second = .yes ∧ e.happened false check_c27a8ab3f674_19.second = desired .mustNot) :=
  both_iff check_c27a8ab3f674_19 e
example : tests check_c27a8ab3f674_19 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

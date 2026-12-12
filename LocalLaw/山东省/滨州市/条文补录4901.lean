import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第三十六条（节选）　市、县（市、区）人民政府及有关部门应当保持政策的连续性和稳定性，对已出台的招商引资优惠政策和订立的合同，不得随意更改。
先义务后禁止分句核对
-/
def check_fa8180bf238a_36 : Rule :=
  ⟨⟨"市、县（市、区）人民政府及有关部门", .must, "保持政策的连续性和稳定性，对已出台的招商引资优惠政策和订立的合同"⟩, ⟨"市、县（市、区）人民政府及有关部门", .mustNot, "随意更改"⟩⟩
theorem rule_fa8180bf238a_36 (e : Evidence) :
    review check_fa8180bf238a_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fa8180bf238a_36.first = .yes ∧ e.happened true check_fa8180bf238a_36.first = desired .must) ∧
      (e.applies false check_fa8180bf238a_36.second = .yes ∧ e.happened false check_fa8180bf238a_36.second = desired .mustNot) :=
  both_iff check_fa8180bf238a_36 e
example : tests check_fa8180bf238a_36 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

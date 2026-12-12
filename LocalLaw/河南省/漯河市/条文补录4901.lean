import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第十八条（节选）　单位和个人应当减少垃圾产生，按照规定分拣分类投放生活垃圾，不得乱扔、混投和乱堆乱放垃圾。
先义务后禁止分句核对
-/
def check_85561b286fe0_18 : Rule :=
  ⟨⟨"单位和个人", .must, "减少垃圾产生，按照规定分拣分类投放生活垃圾"⟩, ⟨"单位和个人", .mustNot, "乱扔、混投和乱堆乱放垃圾"⟩⟩
theorem rule_85561b286fe0_18 (e : Evidence) :
    review check_85561b286fe0_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_85561b286fe0_18.first = .yes ∧ e.happened true check_85561b286fe0_18.first = desired .must) ∧
      (e.applies false check_85561b286fe0_18.second = .yes ∧ e.happened false check_85561b286fe0_18.second = desired .mustNot) :=
  both_iff check_85561b286fe0_18 e
example : tests check_85561b286fe0_18 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

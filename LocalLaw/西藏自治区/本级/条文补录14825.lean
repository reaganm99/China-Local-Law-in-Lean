import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第二十二条（节选）　包车客运经营者应当随车携带包车合同，按照约定的时间、起始地、目的地和线路运输，不得招揽包车合同以外的旅客乘车。
先义务后禁止分句核对
-/
def check_0ee86020247a_22 : Rule :=
  ⟨⟨"包车客运经营者", .must, "随车携带包车合同，按照约定的时间、起始地、目的地和线路运输"⟩, ⟨"包车客运经营者", .mustNot, "招揽包车合同以外的旅客乘车"⟩⟩
theorem rule_0ee86020247a_22 (e : Evidence) :
    review check_0ee86020247a_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0ee86020247a_22.first = .yes ∧ e.happened true check_0ee86020247a_22.first = desired .must) ∧
      (e.applies false check_0ee86020247a_22.second = .yes ∧ e.happened false check_0ee86020247a_22.second = desired .mustNot) :=
  both_iff check_0ee86020247a_22 e
example : tests check_0ee86020247a_22 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

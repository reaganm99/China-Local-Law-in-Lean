import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第二十四条（节选）　市、县级人民政府及其交通运输主管部门不得拍卖城市公共汽车客运线路运营权。城市公共汽车客运企业不得转让、出租或者以承包、抵押、出借等方式变相转让、出租城市公共汽车客运线路运营权。
两项禁止分句核对
-/
def check_5d78b5f33c4b_24 : Rule :=
  ⟨⟨"市、县级人民政府及其交通运输主管部门", .mustNot, "拍卖城市公共汽车客运线路运营权"⟩, ⟨"城市公共汽车客运企业", .mustNot, "转让、出租或者以承包、抵押、出借等方式变相转让、出租城市公共汽车客运线路运营权"⟩⟩
theorem rule_5d78b5f33c4b_24 (e : Evidence) :
    review check_5d78b5f33c4b_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5d78b5f33c4b_24.first = .yes ∧ e.happened true check_5d78b5f33c4b_24.first = desired .mustNot) ∧
      (e.applies false check_5d78b5f33c4b_24.second = .yes ∧ e.happened false check_5d78b5f33c4b_24.second = desired .mustNot) :=
  both_iff check_5d78b5f33c4b_24 e
example : tests check_5d78b5f33c4b_24 =
    [.forbidden, .forbidden, .satisfied, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

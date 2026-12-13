import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十八条（节选）　县级以上人民政府应当推进户籍制度、用人制度、档案服务等方面改革，畅通人力资源社会性流动渠道，不得违反国家规定在户籍、地域等方面设置限制性条件。
先义务后禁止分句核对
-/
def check_b55d1ba6d076_28 : Rule :=
  ⟨⟨"县级以上人民政府", .must, "推进户籍制度、用人制度、档案服务等方面改革，畅通人力资源社会性流动渠道"⟩, ⟨"县级以上人民政府", .mustNot, "违反国家规定在户籍、地域等方面设置限制性条件"⟩⟩
theorem rule_b55d1ba6d076_28 (e : Evidence) :
    review check_b55d1ba6d076_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b55d1ba6d076_28.first = .yes ∧ e.happened true check_b55d1ba6d076_28.first = desired .must) ∧
      (e.applies false check_b55d1ba6d076_28.second = .yes ∧ e.happened false check_b55d1ba6d076_28.second = desired .mustNot) :=
  both_iff check_b55d1ba6d076_28 e
example : tests check_b55d1ba6d076_28 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

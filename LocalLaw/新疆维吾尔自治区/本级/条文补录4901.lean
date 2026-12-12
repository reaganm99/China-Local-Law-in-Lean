import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第四十一条（节选）　科学技术研究开发机构、高等学校应当将科学技术人员承担企业科学技术研究开发、成果转化等活动的实绩，作为考核评价、职称评审和岗位聘用的重要条件，不得唯论文、唯职称、唯学历、唯奖项。
先义务后禁止分句核对
-/
def check_a983a44f3999_41 : Rule :=
  ⟨⟨"科学技术研究开发机构、高等学校", .must, "将科学技术人员承担企业科学技术研究开发、成果转化等活动的实绩，作为考核评价、职称评审和岗位聘用的重要条件"⟩, ⟨"科学技术研究开发机构、高等学校", .mustNot, "唯论文、唯职称、唯学历、唯奖项"⟩⟩
theorem rule_a983a44f3999_41 (e : Evidence) :
    review check_a983a44f3999_41 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a983a44f3999_41.first = .yes ∧ e.happened true check_a983a44f3999_41.first = desired .must) ∧
      (e.applies false check_a983a44f3999_41.second = .yes ∧ e.happened false check_a983a44f3999_41.second = desired .mustNot) :=
  both_iff check_a983a44f3999_41 e
example : tests check_a983a44f3999_41 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

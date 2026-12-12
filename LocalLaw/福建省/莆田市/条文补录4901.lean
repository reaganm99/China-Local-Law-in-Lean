import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第十四条（节选）　国家机关、企业事业单位、社会团体应当减少使用一次性办公用品，推行使用可循环和资源化利用的办公用品。生产企业和快递企业应当优化方案，推广使用环保材料，减少包装材料的过度使用和包装性废物的产生。
两项义务分句核对
-/
def check_eed03bb2e2ef_14 : Rule :=
  ⟨⟨"国家机关、企业事业单位、社会团体", .must, "减少使用一次性办公用品，推行使用可循环和资源化利用的办公用品"⟩, ⟨"生产企业和快递企业", .must, "优化方案，推广使用环保材料，减少包装材料的过度使用和包装性废物的产生"⟩⟩
theorem rule_eed03bb2e2ef_14 (e : Evidence) :
    review check_eed03bb2e2ef_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_eed03bb2e2ef_14.first = .yes ∧ e.happened true check_eed03bb2e2ef_14.first = desired .must) ∧
      (e.applies false check_eed03bb2e2ef_14.second = .yes ∧ e.happened false check_eed03bb2e2ef_14.second = desired .must) :=
  both_iff check_eed03bb2e2ef_14 e
example : tests check_eed03bb2e2ef_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

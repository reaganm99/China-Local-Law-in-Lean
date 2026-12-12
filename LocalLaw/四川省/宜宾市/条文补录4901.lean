import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四十四条（节选）　市人民政府、南广河流域县级人民政府应当坚持绿色低碳循环发展，加大科技创新投入力度，推行节水、节能、节地和资源综合利用等措施，发展低水耗、低能耗、高附加值产业，依法推行清洁生产，发展循环经济。工业企业应当通过技术创新减少资源消耗和污染物排放，开展废弃物处理与资源综合利用，促进绿色低碳转型、节能减排增效。
两项义务分句核对
-/
def check_3e0cae0666fa_44 : Rule :=
  ⟨⟨"市人民政府、南广河流域县级人民政府", .must, "坚持绿色低碳循环发展，加大科技创新投入力度，推行节水、节能、节地和资源综合利用等措施，发展低水耗、低能耗、高附加值产业，依法推行清洁生产，发展循环经济"⟩, ⟨"工业企业", .must, "通过技术创新减少资源消耗和污染物排放，开展废弃物处理与资源综合利用，促进绿色低碳转型、节能减排增效"⟩⟩
theorem rule_3e0cae0666fa_44 (e : Evidence) :
    review check_3e0cae0666fa_44 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3e0cae0666fa_44.first = .yes ∧ e.happened true check_3e0cae0666fa_44.first = desired .must) ∧
      (e.applies false check_3e0cae0666fa_44.second = .yes ∧ e.happened false check_3e0cae0666fa_44.second = desired .must) :=
  both_iff check_3e0cae0666fa_44 e
example : tests check_3e0cae0666fa_44 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第二十三条（节选）　白酒历史文化资源所有人、管理人或者使用人应当严格按照白酒传统酿造技艺，持续、合理使用和维护列入名录的老窖池、老作坊和贮酒场所，不得损害老窖池、老作坊和贮酒场所的酿酒或者陈酿功能。
先义务后禁止分句核对
-/
def check_bfd71880517c_23 : Rule :=
  ⟨⟨"白酒历史文化资源所有人、管理人或者使用人", .must, "严格按照白酒传统酿造技艺，持续、合理使用和维护列入名录的老窖池、老作坊和贮酒场所"⟩, ⟨"白酒历史文化资源所有人、管理人或者使用人", .mustNot, "损害老窖池、老作坊和贮酒场所的酿酒或者陈酿功能"⟩⟩
theorem rule_bfd71880517c_23 (e : Evidence) :
    review check_bfd71880517c_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bfd71880517c_23.first = .yes ∧ e.happened true check_bfd71880517c_23.first = desired .must) ∧
      (e.applies false check_bfd71880517c_23.second = .yes ∧ e.happened false check_bfd71880517c_23.second = desired .mustNot) :=
  both_iff check_bfd71880517c_23 e
example : tests check_bfd71880517c_23 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

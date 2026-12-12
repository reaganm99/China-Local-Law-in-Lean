import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第二十九条（节选）　国家机关、企事业单位和其它组织应当利用红色资源开展主题教育活动。学校应当利用红色资源开展德育、智育、体育、美育、劳育等教育教学活动，每学年组织学生参观红色旧址、遗址、纪念设施或者场所等，开展爱国主义教育和社会实践活动。
两项义务分句核对
-/
def check_36b7e20ad8e0_29 : Rule :=
  ⟨⟨"国家机关、企事业单位和其它组织", .must, "利用红色资源开展主题教育活动"⟩, ⟨"学校", .must, "利用红色资源开展德育、智育、体育、美育、劳育等教育教学活动，每学年组织学生参观红色旧址、遗址、纪念设施或者场所等，开展爱国主义教育和社会实践活动"⟩⟩
theorem rule_36b7e20ad8e0_29 (e : Evidence) :
    review check_36b7e20ad8e0_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_36b7e20ad8e0_29.first = .yes ∧ e.happened true check_36b7e20ad8e0_29.first = desired .must) ∧
      (e.applies false check_36b7e20ad8e0_29.second = .yes ∧ e.happened false check_36b7e20ad8e0_29.second = desired .must) :=
  both_iff check_36b7e20ad8e0_29 e
example : tests check_36b7e20ad8e0_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

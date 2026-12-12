import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第七条（节选）　养犬人应当依法、文明养犬，加强自律，尊重社会公德，不得因养犬干扰他人正常生产生活、影响公共秩序和市容环境卫生。
先义务后禁止分句核对
-/
def check_b4919a16664c_7 : Rule :=
  ⟨⟨"养犬人", .must, "依法、文明养犬，加强自律，尊重社会公德"⟩, ⟨"养犬人", .mustNot, "因养犬干扰他人正常生产生活、影响公共秩序和市容环境卫生"⟩⟩
theorem rule_b4919a16664c_7 (e : Evidence) :
    review check_b4919a16664c_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b4919a16664c_7.first = .yes ∧ e.happened true check_b4919a16664c_7.first = desired .must) ∧
      (e.applies false check_b4919a16664c_7.second = .yes ∧ e.happened false check_b4919a16664c_7.second = desired .mustNot) :=
  both_iff check_b4919a16664c_7 e
example : tests check_b4919a16664c_7 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第十四条（节选）　管廊建设、勘察、设计、施工、监理单位应当落实质量安全主体责任，保证工程质量安全。管廊建设单位应当在管廊地面构筑物的显著位置设置工程质量责任永久性标牌，接受社会监督。
两项义务分句核对
-/
def check_fc1a75d9e9cf_14 : Rule :=
  ⟨⟨"管廊建设、勘察、设计、施工、监理单位", .must, "落实质量安全主体责任，保证工程质量安全"⟩, ⟨"管廊建设单位", .must, "在管廊地面构筑物的显著位置设置工程质量责任永久性标牌，接受社会监督"⟩⟩
theorem rule_fc1a75d9e9cf_14 (e : Evidence) :
    review check_fc1a75d9e9cf_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fc1a75d9e9cf_14.first = .yes ∧ e.happened true check_fc1a75d9e9cf_14.first = desired .must) ∧
      (e.applies false check_fc1a75d9e9cf_14.second = .yes ∧ e.happened false check_fc1a75d9e9cf_14.second = desired .must) :=
  both_iff check_fc1a75d9e9cf_14 e
example : tests check_fc1a75d9e9cf_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

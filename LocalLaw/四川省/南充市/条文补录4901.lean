import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第十七条（节选）　施工图审查机构应当对施工图设计中的海绵城市专篇进行审查，未达到海绵城市建设技术标准和规范要求的，不得出具施工图审查合格证书。
先义务后禁止分句核对
-/
def check_5e3af66f11c0_17 : Rule :=
  ⟨⟨"施工图审查机构", .must, "对施工图设计中的海绵城市专篇进行审查，未达到海绵城市建设技术标准和规范要求的"⟩, ⟨"施工图审查机构", .mustNot, "出具施工图审查合格证书"⟩⟩
theorem rule_5e3af66f11c0_17 (e : Evidence) :
    review check_5e3af66f11c0_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5e3af66f11c0_17.first = .yes ∧ e.happened true check_5e3af66f11c0_17.first = desired .must) ∧
      (e.applies false check_5e3af66f11c0_17.second = .yes ∧ e.happened false check_5e3af66f11c0_17.second = desired .mustNot) :=
  both_iff check_5e3af66f11c0_17 e
example : tests check_5e3af66f11c0_17 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第二十条（节选）　建设单位应当组织对建设项目中的海绵城市建设内容进行专项验收，未经验收或者验收不合格的，不得交付使用。
先义务后禁止分句核对
-/
def check_5e3af66f11c0_20 : Rule :=
  ⟨⟨"建设单位", .must, "组织对建设项目中的海绵城市建设内容进行专项验收，未经验收或者验收不合格的"⟩, ⟨"建设单位", .mustNot, "交付使用"⟩⟩
theorem rule_5e3af66f11c0_20 (e : Evidence) :
    review check_5e3af66f11c0_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5e3af66f11c0_20.first = .yes ∧ e.happened true check_5e3af66f11c0_20.first = desired .must) ∧
      (e.applies false check_5e3af66f11c0_20.second = .yes ∧ e.happened false check_5e3af66f11c0_20.second = desired .mustNot) :=
  both_iff check_5e3af66f11c0_20 e
example : tests check_5e3af66f11c0_20 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

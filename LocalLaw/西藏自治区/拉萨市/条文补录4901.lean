import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第十五条（节选）　施工图设计文件审查机构应当对施工图设计中的海绵城市专篇进行审查，未达到海绵城市建设技术标准和规范要求的，不得出具施工图审查合格证书。
先义务后禁止分句核对
-/
def check_f4b7430b8971_15 : Rule :=
  ⟨⟨"施工图设计文件审查机构", .must, "对施工图设计中的海绵城市专篇进行审查，未达到海绵城市建设技术标准和规范要求的"⟩, ⟨"施工图设计文件审查机构", .mustNot, "出具施工图审查合格证书"⟩⟩
theorem rule_f4b7430b8971_15 (e : Evidence) :
    review check_f4b7430b8971_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f4b7430b8971_15.first = .yes ∧ e.happened true check_f4b7430b8971_15.first = desired .must) ∧
      (e.applies false check_f4b7430b8971_15.second = .yes ∧ e.happened false check_f4b7430b8971_15.second = desired .mustNot) :=
  both_iff check_f4b7430b8971_15 e
example : tests check_f4b7430b8971_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第十四条（节选）　供水、供电、供气等市政公用服务单位应当保证经营服务范围内的设备、设施正常运行和使用安全。市政公用设施管理单位应当落实养护管理责任，确保设备完好整洁，符合城市容貌标准。
两项义务分句核对
-/
def check_2aaf9b5d74ea_14 : Rule :=
  ⟨⟨"供水、供电、供气等市政公用服务单位", .must, "保证经营服务范围内的设备、设施正常运行和使用安全"⟩, ⟨"市政公用设施管理单位", .must, "落实养护管理责任，确保设备完好整洁，符合城市容貌标准"⟩⟩
theorem rule_2aaf9b5d74ea_14 (e : Evidence) :
    review check_2aaf9b5d74ea_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_2aaf9b5d74ea_14.first = .yes ∧ e.happened true check_2aaf9b5d74ea_14.first = desired .must) ∧
      (e.applies false check_2aaf9b5d74ea_14.second = .yes ∧ e.happened false check_2aaf9b5d74ea_14.second = desired .must) :=
  both_iff check_2aaf9b5d74ea_14 e
example : tests check_2aaf9b5d74ea_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

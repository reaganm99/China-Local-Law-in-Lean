import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第三十一条（节选）　市、县（市）区人民政府应当与同级人民法院建立健全企业破产处置协调联动机制，协调解决企业破产过程中的职工权益保障、社会稳定、资产处置、涉税事项等问题。市、县（市）区人民政府及有关部门应当与同级人民法院建立健全信息共享机制，支持人民法院依法查询市场主体信息，提高执行工作效率。
两项义务分句核对
-/
def check_8ab36ce845a7_31 : Rule :=
  ⟨⟨"市、县（市）区人民政府", .must, "与同级人民法院建立健全企业破产处置协调联动机制，协调解决企业破产过程中的职工权益保障、社会稳定、资产处置、涉税事项等问题"⟩, ⟨"市、县（市）区人民政府及有关部门", .must, "与同级人民法院建立健全信息共享机制，支持人民法院依法查询市场主体信息，提高执行工作效率"⟩⟩
theorem rule_8ab36ce845a7_31 (e : Evidence) :
    review check_8ab36ce845a7_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8ab36ce845a7_31.first = .yes ∧ e.happened true check_8ab36ce845a7_31.first = desired .must) ∧
      (e.applies false check_8ab36ce845a7_31.second = .yes ∧ e.happened false check_8ab36ce845a7_31.second = desired .must) :=
  both_iff check_8ab36ce845a7_31 e
example : tests check_8ab36ce845a7_31 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第十九条（节选）　建设工程勘察单位、设计单位应当按照城乡规划和规划条件进行勘察、设计。监理单位不得为未取得规划许可的建（构）筑物建设工程提供监理服务。
先义务后禁止分句核对
-/
def check_a47651b214d0_19 : Rule :=
  ⟨⟨"建设工程勘察单位、设计单位", .must, "按照城乡规划和规划条件进行勘察、设计"⟩, ⟨"监理单位", .mustNot, "为未取得规划许可的建（构）筑物建设工程提供监理服务"⟩⟩
theorem rule_a47651b214d0_19 (e : Evidence) :
    review check_a47651b214d0_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a47651b214d0_19.first = .yes ∧ e.happened true check_a47651b214d0_19.first = desired .must) ∧
      (e.applies false check_a47651b214d0_19.second = .yes ∧ e.happened false check_a47651b214d0_19.second = desired .mustNot) :=
  both_iff check_a47651b214d0_19 e
example : tests check_a47651b214d0_19 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

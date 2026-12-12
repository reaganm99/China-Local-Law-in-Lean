import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第三十四条（节选）　城市、县城、乡镇、工业集聚区污水集中处理设施维护运营单位应当为在线监测监控设备正常使用提供必要的条件，按照规定定期进行检定和校准，不得擅自拆除、闲置、改变或者修改参数。
先义务后禁止分句核对
-/
def check_fde7b61664bb_34 : Rule :=
  ⟨⟨"城市、县城、乡镇、工业集聚区污水集中处理设施维护运营单位", .must, "为在线监测监控设备正常使用提供必要的条件，按照规定定期进行检定和校准"⟩, ⟨"城市、县城、乡镇、工业集聚区污水集中处理设施维护运营单位", .mustNot, "擅自拆除、闲置、改变或者修改参数"⟩⟩
theorem rule_fde7b61664bb_34 (e : Evidence) :
    review check_fde7b61664bb_34 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fde7b61664bb_34.first = .yes ∧ e.happened true check_fde7b61664bb_34.first = desired .must) ∧
      (e.applies false check_fde7b61664bb_34.second = .yes ∧ e.happened false check_fde7b61664bb_34.second = desired .mustNot) :=
  both_iff check_fde7b61664bb_34 e
example : tests check_fde7b61664bb_34 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

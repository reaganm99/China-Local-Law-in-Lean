import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第九条（节选）　市人民政府生态环境主管部门和乡镇人民政府、街道办事处应当根据不同种类秸秆的产生时段，开展专项巡查和现场执法，及时查处露天焚烧秸秆的违法行为。乡镇人民政府、街道办事处和村（居）民委员会应当实行网格化管理，明确责任区域和责任主体，防止发生露天焚烧秸秆的违法行为。
两项义务分句核对
-/
def check_d9b303518fd9_9 : Rule :=
  ⟨⟨"市人民政府生态环境主管部门和乡镇人民政府、街道办事处", .must, "根据不同种类秸秆的产生时段，开展专项巡查和现场执法，及时查处露天焚烧秸秆的违法行为"⟩, ⟨"乡镇人民政府、街道办事处和村（居）民委员会", .must, "实行网格化管理，明确责任区域和责任主体，防止发生露天焚烧秸秆的违法行为"⟩⟩
theorem rule_d9b303518fd9_9 (e : Evidence) :
    review check_d9b303518fd9_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d9b303518fd9_9.first = .yes ∧ e.happened true check_d9b303518fd9_9.first = desired .must) ∧
      (e.applies false check_d9b303518fd9_9.second = .yes ∧ e.happened false check_d9b303518fd9_9.second = desired .must) :=
  both_iff check_d9b303518fd9_9 e
example : tests check_d9b303518fd9_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

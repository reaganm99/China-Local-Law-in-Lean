import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第三十二条（节选）　城市公共汽车驾驶员应当具有相应的车辆驾驶资格，身心健康，无职业禁忌，三年内无重大以上交通责任事故记录。城市公共汽车驾驶员应当接受有关法律、法规，城市公共汽车运营服务规范，车辆维修和安全应急等知识技能培训。
两项义务分句核对
-/
def check_a1349aab887a_32 : Rule :=
  ⟨⟨"城市公共汽车驾驶员", .must, "具有相应的车辆驾驶资格，身心健康，无职业禁忌，三年内无重大以上交通责任事故记录"⟩, ⟨"城市公共汽车驾驶员", .must, "接受有关法律、法规，城市公共汽车运营服务规范，车辆维修和安全应急等知识技能培训"⟩⟩
theorem rule_a1349aab887a_32 (e : Evidence) :
    review check_a1349aab887a_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a1349aab887a_32.first = .yes ∧ e.happened true check_a1349aab887a_32.first = desired .must) ∧
      (e.applies false check_a1349aab887a_32.second = .yes ∧ e.happened false check_a1349aab887a_32.second = desired .must) :=
  both_iff check_a1349aab887a_32 e
example : tests check_a1349aab887a_32 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

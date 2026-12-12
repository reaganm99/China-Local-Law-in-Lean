import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第十八条（节选）　市人民政府民政、住房城乡建设、自然资源等部门应当规范办理利用存量资源建设或者改造养老服务设施的工作流程，并提供公共服务政策支持。区人民政府民政、住房城乡建设、自然资源等部门应当推动住宅物业小区配套社区公共服务用房优先转化为养老服务设施或者兼顾养老服务功能。
两项义务分句核对
-/
def check_cb2e96c044b7_18 : Rule :=
  ⟨⟨"市人民政府民政、住房城乡建设、自然资源等部门", .must, "规范办理利用存量资源建设或者改造养老服务设施的工作流程，并提供公共服务政策支持"⟩, ⟨"区人民政府民政、住房城乡建设、自然资源等部门", .must, "推动住宅物业小区配套社区公共服务用房优先转化为养老服务设施或者兼顾养老服务功能"⟩⟩
theorem rule_cb2e96c044b7_18 (e : Evidence) :
    review check_cb2e96c044b7_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cb2e96c044b7_18.first = .yes ∧ e.happened true check_cb2e96c044b7_18.first = desired .must) ∧
      (e.applies false check_cb2e96c044b7_18.second = .yes ∧ e.happened false check_cb2e96c044b7_18.second = desired .must) :=
  both_iff check_cb2e96c044b7_18 e
example : tests check_cb2e96c044b7_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第五条（节选）　各级人民政府及相关部门、街道办事处应当坚持源头预防，将矛盾纠纷预防贯穿于重大行政决策、行政执法全过程，将矛盾纠纷化解在源头。人民法院、人民检察院应当将矛盾纠纷预防贯穿于司法全过程，从源头上预防和减少矛盾纠纷的发生。
两项义务分句核对
-/
def check_2c8d2bc94a76_5 : Rule :=
  ⟨⟨"各级人民政府及相关部门、街道办事处", .must, "坚持源头预防，将矛盾纠纷预防贯穿于重大行政决策、行政执法全过程，将矛盾纠纷化解在源头"⟩, ⟨"人民法院、人民检察院", .must, "将矛盾纠纷预防贯穿于司法全过程，从源头上预防和减少矛盾纠纷的发生"⟩⟩
theorem rule_2c8d2bc94a76_5 (e : Evidence) :
    review check_2c8d2bc94a76_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_2c8d2bc94a76_5.first = .yes ∧ e.happened true check_2c8d2bc94a76_5.first = desired .must) ∧
      (e.applies false check_2c8d2bc94a76_5.second = .yes ∧ e.happened false check_2c8d2bc94a76_5.second = desired .must) :=
  both_iff check_2c8d2bc94a76_5 e
example : tests check_2c8d2bc94a76_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

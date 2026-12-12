import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第四条（节选）　自治州、县人民政府应当落实属地责任，加强对快递业工作的领导，将快递业发展纳入本级国民经济和社会发展规划，协调解决快递业发展中的重大问题，按照规定承担快递业地方财政事权和支出责任，统筹考虑快递物流园区和快件大型集散、分拣等基础设施用地需求。自治州、县人民政府应当营造良好的快递业营商环境，支持经营快递业务的企业创新商业模式和服务方式，引导经营快递业务的企业强化服务质量管理和安全保障，为快递用户提供迅速、准确、安全、方便的服务。
两项义务分句核对
-/
def check_8bb3989fbee3_4 : Rule :=
  ⟨⟨"自治州、县人民政府", .must, "落实属地责任，加强对快递业工作的领导，将快递业发展纳入本级国民经济和社会发展规划，协调解决快递业发展中的重大问题，按照规定承担快递业地方财政事权和支出责任，统筹考虑快递物流园区和快件大型集散、分拣等基础设施用地需求"⟩, ⟨"自治州、县人民政府", .must, "营造良好的快递业营商环境，支持经营快递业务的企业创新商业模式和服务方式，引导经营快递业务的企业强化服务质量管理和安全保障，为快递用户提供迅速、准确、安全、方便的服务"⟩⟩
theorem rule_8bb3989fbee3_4 (e : Evidence) :
    review check_8bb3989fbee3_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8bb3989fbee3_4.first = .yes ∧ e.happened true check_8bb3989fbee3_4.first = desired .must) ∧
      (e.applies false check_8bb3989fbee3_4.second = .yes ∧ e.happened false check_8bb3989fbee3_4.second = desired .must) :=
  both_iff check_8bb3989fbee3_4 e
example : tests check_8bb3989fbee3_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

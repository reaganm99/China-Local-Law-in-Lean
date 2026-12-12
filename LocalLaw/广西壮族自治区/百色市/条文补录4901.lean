import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第十一条（节选）　市和隆林各族自治县、西林县人民政府应当与万峰湖周边地区同级人民政府协商建立跨行政区域的综合协调、监督检查、协同管理、产业发展、联合执法、应急联动、信息共享等合作机制，推动建立国家生态保护补偿机制，构建万峰湖保护治理工作格局，保护万峰湖生态环境。市和隆林各族自治县、西林县人民代表大会常务委员会应当与万峰湖周边地区同级人民代表大会常务委员会协商建立监督协作机制，协同开展执法检查、视察、调研等活动，加强对万峰湖生态环境保护法律法规、政策措施实施情况的监督。
两项义务分句核对
-/
def check_ab2bef1e2114_11 : Rule :=
  ⟨⟨"市和隆林各族自治县、西林县人民政府", .must, "与万峰湖周边地区同级人民政府协商建立跨行政区域的综合协调、监督检查、协同管理、产业发展、联合执法、应急联动、信息共享等合作机制，推动建立国家生态保护补偿机制，构建万峰湖保护治理工作格局，保护万峰湖生态环境"⟩, ⟨"市和隆林各族自治县、西林县人民代表大会常务委员会", .must, "与万峰湖周边地区同级人民代表大会常务委员会协商建立监督协作机制，协同开展执法检查、视察、调研等活动，加强对万峰湖生态环境保护法律法规、政策措施实施情况的监督"⟩⟩
theorem rule_ab2bef1e2114_11 (e : Evidence) :
    review check_ab2bef1e2114_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ab2bef1e2114_11.first = .yes ∧ e.happened true check_ab2bef1e2114_11.first = desired .must) ∧
      (e.applies false check_ab2bef1e2114_11.second = .yes ∧ e.happened false check_ab2bef1e2114_11.second = desired .must) :=
  both_iff check_ab2bef1e2114_11 e
example : tests check_ab2bef1e2114_11 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

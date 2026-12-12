import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第六条（节选）　市人民代表大会常务委员会和万峰湖保护范围内县级人民代表大会常务委员会应当与万峰湖周边地区同级人民代表大会常务委员会协商建立监督协作机制，协同开展执法检查、视察、调研等活动，加强对万峰湖生态环境保护法律法规、政策措施实施情况的监督。市级司法机关和万峰湖保护范围内县级司法机关应当与万峰湖周边地区同级司法机关协商建立司法工作协作机制，为万峰湖生态环境保护提供司法保障。
两项义务分句核对
-/
def check_4495c8815c41_6 : Rule :=
  ⟨⟨"市人民代表大会常务委员会和万峰湖保护范围内县级人民代表大会常务委员会", .must, "与万峰湖周边地区同级人民代表大会常务委员会协商建立监督协作机制，协同开展执法检查、视察、调研等活动，加强对万峰湖生态环境保护法律法规、政策措施实施情况的监督"⟩, ⟨"市级司法机关和万峰湖保护范围内县级司法机关", .must, "与万峰湖周边地区同级司法机关协商建立司法工作协作机制，为万峰湖生态环境保护提供司法保障"⟩⟩
theorem rule_4495c8815c41_6 (e : Evidence) :
    review check_4495c8815c41_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4495c8815c41_6.first = .yes ∧ e.happened true check_4495c8815c41_6.first = desired .must) ∧
      (e.applies false check_4495c8815c41_6.second = .yes ∧ e.happened false check_4495c8815c41_6.second = desired .must) :=
  both_iff check_4495c8815c41_6 e
example : tests check_4495c8815c41_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

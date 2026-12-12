import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第四十一条（节选）　市、县（市、区）人民政府及其有关部门应当与武汉市、孝感市同级人民政府及其有关部门，建立健全府澴河流域保护执法协作机制，统一执法程序、处罚标准和裁量基准，适时开展联合执法。市、县（市、区）司法机关应当与武汉市、孝感市司法机关协同建立健全流域保护司法工作协作机制，加强行政执法与刑事司法衔接工作，共同预防和惩治破坏流域生态环境的各类违法犯罪活动。
两项义务分句核对
-/
def check_df40b98d88bb_41 : Rule :=
  ⟨⟨"市、县（市、区）人民政府及其有关部门", .must, "与武汉市、孝感市同级人民政府及其有关部门，建立健全府澴河流域保护执法协作机制，统一执法程序、处罚标准和裁量基准，适时开展联合执法"⟩, ⟨"市、县（市、区）司法机关", .must, "与武汉市、孝感市司法机关协同建立健全流域保护司法工作协作机制，加强行政执法与刑事司法衔接工作，共同预防和惩治破坏流域生态环境的各类违法犯罪活动"⟩⟩
theorem rule_df40b98d88bb_41 (e : Evidence) :
    review check_df40b98d88bb_41 e = (.satisfied, .satisfied) ↔
      (e.applies true check_df40b98d88bb_41.first = .yes ∧ e.happened true check_df40b98d88bb_41.first = desired .must) ∧
      (e.applies false check_df40b98d88bb_41.second = .yes ∧ e.happened false check_df40b98d88bb_41.second = desired .must) :=
  both_iff check_df40b98d88bb_41 e
example : tests check_df40b98d88bb_41 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

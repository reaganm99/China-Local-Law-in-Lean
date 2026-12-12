import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第二十八条（节选）　居住区业主大会或者业主委员会应当在管理规约或者物业服务合同中对车辆停放管理进行约定。物业服务企业或者其他管理者应当按照约定提供停车管理服务。
两项义务分句核对
-/
def check_eda5b6702c72_28 : Rule :=
  ⟨⟨"居住区业主大会或者业主委员会", .must, "在管理规约或者物业服务合同中对车辆停放管理进行约定"⟩, ⟨"物业服务企业或者其他管理者", .must, "按照约定提供停车管理服务"⟩⟩
theorem rule_eda5b6702c72_28 (e : Evidence) :
    review check_eda5b6702c72_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_eda5b6702c72_28.first = .yes ∧ e.happened true check_eda5b6702c72_28.first = desired .must) ∧
      (e.applies false check_eda5b6702c72_28.second = .yes ∧ e.happened false check_eda5b6702c72_28.second = desired .must) :=
  both_iff check_eda5b6702c72_28 e
example : tests check_eda5b6702c72_28 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第四十一条（节选）　市、县（市、区）人民政府及其有关部门应当与武汉市、随州市同级人民政府及其有关部门，建立健全府澴河流域保护执法协作机制，统一执法程序、处罚标准和裁量基准，适时开展联合执法。市、县（市、区）司法机关应当与武汉市、随州市同级司法机关建立健全府澴河流域保护司法协作机制，加强行政执法与刑事司法的有效衔接，共同预防和惩治破坏流域生态环境的违法犯罪活动。
两项义务分句核对
-/
def check_8876d6ab3c17_41 : Rule :=
  ⟨⟨"市、县（市、区）人民政府及其有关部门", .must, "与武汉市、随州市同级人民政府及其有关部门，建立健全府澴河流域保护执法协作机制，统一执法程序、处罚标准和裁量基准，适时开展联合执法"⟩, ⟨"市、县（市、区）司法机关", .must, "与武汉市、随州市同级司法机关建立健全府澴河流域保护司法协作机制，加强行政执法与刑事司法的有效衔接，共同预防和惩治破坏流域生态环境的违法犯罪活动"⟩⟩
theorem rule_8876d6ab3c17_41 (e : Evidence) :
    review check_8876d6ab3c17_41 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8876d6ab3c17_41.first = .yes ∧ e.happened true check_8876d6ab3c17_41.first = desired .must) ∧
      (e.applies false check_8876d6ab3c17_41.second = .yes ∧ e.happened false check_8876d6ab3c17_41.second = desired .must) :=
  both_iff check_8876d6ab3c17_41 e
example : tests check_8876d6ab3c17_41 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

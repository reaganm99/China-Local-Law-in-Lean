import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第二十条（节选）　市、县（区）人民政府应当结合本地区农业气候资源特点，鼓励和引导市场经营主体合理利用本地物候景观和气候条件，
结合特定情况办理
-/
def check_efb98bcf45d6_20 : Rule := ⟨"市、县（区）人民政府", .consider, "结合本地区农业气候资源特点", "鼓励和引导市场经营主体合理利用本地物候景观和气候条件"⟩
theorem rule_efb98bcf45d6_20 (e : Evidence) :
    review check_efb98bcf45d6_20 e = .missing ↔ gap check_efb98bcf45d6_20 e :=
  gap_iff check_efb98bcf45d6_20 e
example : tests check_efb98bcf45d6_20 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第二十六条（节选）　市、县（区）人民政府应当按照地域统筹、设施共享的原则，建立健全生活垃圾集中处理设施异地长期生态补偿的长效机制，
依明示要求办理
-/
def check_c1ef0ed3419a_26 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照地域统筹、设施共享的原则", "建立健全生活垃圾集中处理设施异地长期生态补偿的长效机制"⟩
theorem rule_c1ef0ed3419a_26 (e : Evidence) :
    review check_c1ef0ed3419a_26 e = .missing ↔ gap check_c1ef0ed3419a_26 e :=
  gap_iff check_c1ef0ed3419a_26 e
example : tests check_c1ef0ed3419a_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第十八条（节选）　保洁单位应当根据道路扬尘控制实际情况，合理安排作业时间，
根据实际情况办理
-/
def check_e5f345f5d0d8_18 : Rule := ⟨"保洁单位", .circumstance, "根据道路扬尘控制实际情况", "合理安排作业时间"⟩
theorem rule_e5f345f5d0d8_18 (e : Evidence) :
    review check_e5f345f5d0d8_18 e = .missing ↔ gap check_e5f345f5d0d8_18 e :=
  gap_iff check_e5f345f5d0d8_18 e
example : tests check_e5f345f5d0d8_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二十四条（节选）　市、相关县（区）人民政府应当按照新丰江水库水生态环境保护有关规划的要求，优化调整产业结构和布局，
依明示要求办理
-/
def check_55b6f8f85cc9_24 : Rule := ⟨"市、相关县（区）人民政府", .instruction, "按照新丰江水库水生态环境保护有关规划的要求", "优化调整产业结构和布局"⟩
theorem rule_55b6f8f85cc9_24 (e : Evidence) :
    review check_55b6f8f85cc9_24 e = .missing ↔ gap check_55b6f8f85cc9_24 e :=
  gap_iff check_55b6f8f85cc9_24 e
example : tests check_55b6f8f85cc9_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第三十九条（节选）　市、县（区）人民政府应当根据革命旧址保护利用专项规划，建立爱国主义和革命传统教育基地，
依明示要求办理
-/
def check_3639ae57cd04_39 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据革命旧址保护利用专项规划", "建立爱国主义和革命传统教育基地"⟩
theorem rule_3639ae57cd04_39 (e : Evidence) :
    review check_3639ae57cd04_39 e = .missing ↔ gap check_3639ae57cd04_39 e :=
  gap_iff check_3639ae57cd04_39 e
example : tests check_3639ae57cd04_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

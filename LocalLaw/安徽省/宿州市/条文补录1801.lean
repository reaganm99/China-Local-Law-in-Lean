import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《宿州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_a743fc9b5b9e_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_a743fc9b5b9e_11 (e : Evidence) :
    review check_a743fc9b5b9e_11 e = .missing ↔ gap check_a743fc9b5b9e_11 e :=
  gap_iff check_a743fc9b5b9e_11 e
example : tests check_a743fc9b5b9e_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第七条（节选）　市、县城市管理部门应当依据国土空间规划和城市绿地系统规划，组织编制公园体系建设和保护专项规划，
依明示要求办理
-/
def check_ad63e44c3c02_7 : Rule := ⟨"市、县城市管理部门", .instruction, "依据国土空间规划和城市绿地系统规划", "组织编制公园体系建设和保护专项规划"⟩
theorem rule_ad63e44c3c02_7 (e : Evidence) :
    review check_ad63e44c3c02_7 e = .missing ↔ gap check_ad63e44c3c02_7 e :=
  gap_iff check_ad63e44c3c02_7 e
example : tests check_ad63e44c3c02_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第五条（节选）　自然资源和规划、城市管理、生态环境、财政、发展改革、商务、教育体育、农业农村、卫生健康等部门，应当依照职责分工，做好农村垃圾治理相关工作。
依明示要求办理
-/
def check_224267fe70b0_5 : Rule := ⟨"自然资源和规划、城市管理、生态环境、财政、发展改革、商务、教育体育、农业农村、卫生健康等部门，", .instruction, "依照职责分工", "做好农村垃圾治理相关工作"⟩
theorem rule_224267fe70b0_5 (e : Evidence) :
    review check_224267fe70b0_5 e = .missing ↔ gap check_224267fe70b0_5 e :=
  gap_iff check_224267fe70b0_5 e
example : tests check_224267fe70b0_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第八条（节选）　不具备实行自助餐条件的，应当按照快捷、健康、节约的要求，科学合理安排饭菜数量，
依明示要求办理
-/
def check_a359bb679691_8 : Rule := ⟨"不具备实行自助餐条件的，", .instruction, "按照快捷、健康、节约的要求", "科学合理安排饭菜数量"⟩
theorem rule_a359bb679691_8 (e : Evidence) :
    review check_a359bb679691_8 e = .missing ↔ gap check_a359bb679691_8 e :=
  gap_iff check_a359bb679691_8 e
example : tests check_a359bb679691_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十六条（节选）　需要设置供水、供电、邮政、通信、公交和出租车停靠站点、路牌等公共设施以及各类商亭（棚）、岗亭的，设置单位应当按照城市容貌标准，提出规划建议，
依明示要求办理
-/
def check_14f988fc7124_16 : Rule := ⟨"需要设置供水、供电、邮政、通信、公交和出租车停靠站点、路牌等公共设施以及各类商亭（棚）、岗亭的，设置单位", .instruction, "按照城市容貌标准", "提出规划建议"⟩
theorem rule_14f988fc7124_16 (e : Evidence) :
    review check_14f988fc7124_16 e = .missing ↔ gap check_14f988fc7124_16 e :=
  gap_iff check_14f988fc7124_16 e
example : tests check_14f988fc7124_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十五条（节选）　市、县人民政府应当依据城市总体规划等上位规划，组织编制农贸市场、夜市摊点、环境卫生设施、停车场点、户外广告、照明设施等专项规划。
依明示要求办理
-/
def check_14f988fc7124_25 : Rule := ⟨"市、县人民政府", .instruction, "依据城市总体规划等上位规划", "组织编制农贸市场、夜市摊点、环境卫生设施、停车场点、户外广告、照明设施等专项规划"⟩
theorem rule_14f988fc7124_25 (e : Evidence) :
    review check_14f988fc7124_25 e = .missing ↔ gap check_14f988fc7124_25 e :=
  gap_iff check_14f988fc7124_25 e
example : tests check_14f988fc7124_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第十二条（节选）　市、县（区）人民政府应当根据本行政区域经济社会发展需要和水资源状况，遵循优先保障城乡居民饮用水的原则，
根据实际情况办理
-/
def check_3287b0b949c7_12 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据本行政区域经济社会发展需要和水资源状况", "遵循优先保障城乡居民饮用水的原则"⟩
theorem rule_3287b0b949c7_12 (e : Evidence) :
    review check_3287b0b949c7_12 e = .missing ↔ gap check_3287b0b949c7_12 e :=
  gap_iff check_3287b0b949c7_12 e
example : tests check_3287b0b949c7_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

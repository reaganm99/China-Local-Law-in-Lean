import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第十三条（节选）　市、县（区）人民政府应当根据企业发展状况，实行产业链链长制，
根据实际情况办理
-/
def check_d031c4f9c2b2_13 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据企业发展状况", "实行产业链链长制"⟩
theorem rule_d031c4f9c2b2_13 (e : Evidence) :
    review check_d031c4f9c2b2_13 e = .missing ↔ gap check_d031c4f9c2b2_13 e :=
  gap_iff check_d031c4f9c2b2_13 e
example : tests check_d031c4f9c2b2_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第十五条（节选）　市、县（区）人民政府有关部门应当按照职责，加大反不正当竞争法律、法规宣传教育，
依明示要求办理
-/
def check_d031c4f9c2b2_15 : Rule := ⟨"市、县（区）人民政府有关部门", .instruction, "按照职责", "加大反不正当竞争法律、法规宣传教育"⟩
theorem rule_d031c4f9c2b2_15 (e : Evidence) :
    review check_d031c4f9c2b2_15 e = .missing ↔ gap check_d031c4f9c2b2_15 e :=
  gap_iff check_d031c4f9c2b2_15 e
example : tests check_d031c4f9c2b2_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第八条（节选）　城市供水行政主管部门应当根据城市供水专项规划和用水需求，制定城市供水工程年度建设计划，
根据实际情况办理
-/
def check_065526bfbc6a_8 : Rule := ⟨"城市供水行政主管部门", .circumstance, "根据城市供水专项规划和用水需求", "制定城市供水工程年度建设计划"⟩
theorem rule_065526bfbc6a_8 (e : Evidence) :
    review check_065526bfbc6a_8 e = .missing ↔ gap check_065526bfbc6a_8 e :=
  gap_iff check_065526bfbc6a_8 e
example : tests check_065526bfbc6a_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第十条（节选）　新建、改建、扩建次干路以上等级的城市道路，具备条件的，应当按照规划要求和技术规范，修建公交港湾式停靠站。
依明示要求办理
-/
def check_a33f5a33cc2b_10 : Rule := ⟨"新建、改建、扩建次干路以上等级的城市道路，具备条件的，", .instruction, "按照规划要求和技术规范", "修建公交港湾式停靠站"⟩
theorem rule_a33f5a33cc2b_10 (e : Evidence) :
    review check_a33f5a33cc2b_10 e = .missing ↔ gap check_a33f5a33cc2b_10 e :=
  gap_iff check_a33f5a33cc2b_10 e
example : tests check_a33f5a33cc2b_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第十二条（节选）　市、县人民政府交通运输主管部门应当根据便民原则，科学设置城市公共汽车客运线路站点。
依明示要求办理
-/
def check_a33f5a33cc2b_12 : Rule := ⟨"市、县人民政府交通运输主管部门", .instruction, "根据便民原则", "科学设置城市公共汽车客运线路站点"⟩
theorem rule_a33f5a33cc2b_12 (e : Evidence) :
    review check_a33f5a33cc2b_12 e = .missing ↔ gap check_a33f5a33cc2b_12 e :=
  gap_iff check_a33f5a33cc2b_12 e
example : tests check_a33f5a33cc2b_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第十六条（节选）　市、县人民政府交通运输主管部门应当依据城市公共汽车客运专项规划和城市发展实际，合理设置和调整城市公共汽车客运线路、定制公交以及专线公交线路，
根据实际情况办理
-/
def check_a33f5a33cc2b_16 : Rule := ⟨"市、县人民政府交通运输主管部门", .circumstance, "依据城市公共汽车客运专项规划和城市发展实际", "合理设置和调整城市公共汽车客运线路、定制公交以及专线公交线路"⟩
theorem rule_a33f5a33cc2b_16 (e : Evidence) :
    review check_a33f5a33cc2b_16 e = .missing ↔ gap check_a33f5a33cc2b_16 e :=
  gap_iff check_a33f5a33cc2b_16 e
example : tests check_a33f5a33cc2b_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第二十六条（节选）　市、县（区）人民政府在进行新区开发、旧区改造时，应当按照市容环境卫生专项规划和设施设置标准，配套设置垃圾转运站、垃圾箱、公共厕所等环境卫生设施，
依明示要求办理
-/
def check_6e0584873b33_26 : Rule := ⟨"市、县（区）人民政府在进行新区开发、旧区改造时，", .instruction, "按照市容环境卫生专项规划和设施设置标准", "配套设置垃圾转运站、垃圾箱、公共厕所等环境卫生设施"⟩
theorem rule_6e0584873b33_26 (e : Evidence) :
    review check_6e0584873b33_26 e = .missing ↔ gap check_6e0584873b33_26 e :=
  gap_iff check_6e0584873b33_26 e
example : tests check_6e0584873b33_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第七条（节选）　城市绿化主管部门应当依据城市绿地系统规划，编制城市绿地系统年度建设计划，
依明示要求办理
-/
def check_7b62e7946981_7 : Rule := ⟨"城市绿化主管部门", .instruction, "依据城市绿地系统规划", "编制城市绿地系统年度建设计划"⟩
theorem rule_7b62e7946981_7 (e : Evidence) :
    review check_7b62e7946981_7 e = .missing ↔ gap check_7b62e7946981_7 e :=
  gap_iff check_7b62e7946981_7 e
example : tests check_7b62e7946981_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第七条（节选）　市、县（区）人民政府应当按照属地管理、分级负责、全面覆盖、责任到人的原则，建立和完善大气污染防治网格化管理机制。
依明示要求办理
-/
def check_814908832c88_7 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照属地管理、分级负责、全面覆盖、责任到人的原则", "建立和完善大气污染防治网格化管理机制"⟩
theorem rule_814908832c88_7 (e : Evidence) :
    review check_814908832c88_7 e = .missing ↔ gap check_814908832c88_7 e :=
  gap_iff check_814908832c88_7 e
example : tests check_814908832c88_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第三十二条（节选）　对原有雨水、污水合流的城市排水设施，应当按照城市排水与污水处理规划要求，进行雨水、污水分流改造。
依明示要求办理
-/
def check_6bfc63f50cca_32 : Rule := ⟨"对原有雨水、污水合流的城市排水设施，", .instruction, "按照城市排水与污水处理规划要求", "进行雨水、污水分流改造"⟩
theorem rule_6bfc63f50cca_32 (e : Evidence) :
    review check_6bfc63f50cca_32 e = .missing ↔ gap check_6bfc63f50cca_32 e :=
  gap_iff check_6bfc63f50cca_32 e
example : tests check_6bfc63f50cca_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

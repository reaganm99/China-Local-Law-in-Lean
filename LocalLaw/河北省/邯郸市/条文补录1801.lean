import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第九条（节选）　市、县级人民政府组织编制和调整国土空间总体规划，应当结合城市公共汽车客运发展和社会公众出行需求，统筹空间布局、功能区分、土地利用和交通需求，
结合特定情况办理
-/
def check_ff77a28c0f33_9 : Rule := ⟨"市、县级人民政府组织编制和调整国土空间总体规划，", .consider, "结合城市公共汽车客运发展和社会公众出行需求", "统筹空间布局、功能区分、土地利用和交通需求"⟩
theorem rule_ff77a28c0f33_9 (e : Evidence) :
    review check_ff77a28c0f33_9 e = .missing ↔ gap check_ff77a28c0f33_9 e :=
  gap_iff check_ff77a28c0f33_9 e
example : tests check_ff77a28c0f33_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第十四条（节选）　新建、改建、扩建城市道路，建设行政主管部门应当根据城市公共交通规划和城市公共汽车客运线网规划，统筹建设首末站、中途停靠站、换乘接驳站等城市公共汽车客运设施。
依明示要求办理
-/
def check_ff77a28c0f33_14 : Rule := ⟨"新建、改建、扩建城市道路，建设行政主管部门", .instruction, "根据城市公共交通规划和城市公共汽车客运线网规划", "统筹建设首末站、中途停靠站、换乘接驳站等城市公共汽车客运设施"⟩
theorem rule_ff77a28c0f33_14 (e : Evidence) :
    review check_ff77a28c0f33_14 e = .missing ↔ gap check_ff77a28c0f33_14 e :=
  gap_iff check_ff77a28c0f33_14 e
example : tests check_ff77a28c0f33_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第五条（节选）　市、县（市、区）人民政府应当按照专项规划的要求，逐步增加城市排水设施、防涝设施建设和维护资金的投入，
依明示要求办理
-/
def check_b6fa0ff1c522_5 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照专项规划的要求", "逐步增加城市排水设施、防涝设施建设和维护资金的投入"⟩
theorem rule_b6fa0ff1c522_5 (e : Evidence) :
    review check_b6fa0ff1c522_5 e = .missing ↔ gap check_b6fa0ff1c522_5 e :=
  gap_iff check_b6fa0ff1c522_5 e
example : tests check_b6fa0ff1c522_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第七条（节选）　市、县（市、区）人民政府应当根据清洁能源保障情况，有序推进气代煤、电代煤等清洁能源替代工作，
根据实际情况办理
-/
def check_fe6e45bc579f_7 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据清洁能源保障情况", "有序推进气代煤、电代煤等清洁能源替代工作"⟩
theorem rule_fe6e45bc579f_7 (e : Evidence) :
    review check_fe6e45bc579f_7 e = .missing ↔ gap check_fe6e45bc579f_7 e :=
  gap_iff check_fe6e45bc579f_7 e
example : tests check_fe6e45bc579f_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第三条（节选）　市、县（市、区）人民政府应当根据中国妇女发展纲要和本地经济社会状况，制定和组织实施本行政区域的妇女发展规划，
根据实际情况办理
-/
def check_b5fa0ed35a9c_3 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据中国妇女发展纲要和本地经济社会状况", "制定和组织实施本行政区域的妇女发展规划"⟩
theorem rule_b5fa0ed35a9c_3 (e : Evidence) :
    review check_b5fa0ed35a9c_3 e = .missing ↔ gap check_b5fa0ed35a9c_3 e :=
  gap_iff check_b5fa0ed35a9c_3 e
example : tests check_b5fa0ed35a9c_3 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第九条（节选）　市政设施行政主管部门应当依据市政设施专项规划，制定市政设施年度建设计划，
依明示要求办理
-/
def check_5357dddde63f_9 : Rule := ⟨"市政设施行政主管部门", .instruction, "依据市政设施专项规划", "制定市政设施年度建设计划"⟩
theorem rule_5357dddde63f_9 (e : Evidence) :
    review check_5357dddde63f_9 e = .missing ↔ gap check_5357dddde63f_9 e :=
  gap_iff check_5357dddde63f_9 e
example : tests check_5357dddde63f_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第三条（节选）　村庄建设应当按照实施乡村振兴战略的总要求，遵循以人为本、因地制宜、县域统筹、生态优先的原则，
依明示要求办理
-/
def check_77217e2e99d3_3 : Rule := ⟨"村庄建设", .instruction, "按照实施乡村振兴战略的总要求", "遵循以人为本、因地制宜、县域统筹、生态优先的原则"⟩
theorem rule_77217e2e99d3_3 (e : Evidence) :
    review check_77217e2e99d3_3 e = .missing ↔ gap check_77217e2e99d3_3 e :=
  gap_iff check_77217e2e99d3_3 e
example : tests check_77217e2e99d3_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十二条（节选）　县（市、区）人民政府应当按照乡村建设规划，制定村庄基础设施建设年度计划。
依明示要求办理
-/
def check_77217e2e99d3_12 : Rule := ⟨"县（市、区）人民政府", .instruction, "按照乡村建设规划", "制定村庄基础设施建设年度计划"⟩
theorem rule_77217e2e99d3_12 (e : Evidence) :
    review check_77217e2e99d3_12 e = .missing ↔ gap check_77217e2e99d3_12 e :=
  gap_iff check_77217e2e99d3_12 e
example : tests check_77217e2e99d3_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第二十七条（节选）　村庄建设应当根据供、排水等情况，引导村民因地制宜建设无害化卫生厕所。
根据实际情况办理
-/
def check_77217e2e99d3_27 : Rule := ⟨"村庄建设", .circumstance, "根据供、排水等情况", "引导村民因地制宜建设无害化卫生厕所"⟩
theorem rule_77217e2e99d3_27 (e : Evidence) :
    review check_77217e2e99d3_27 e = .missing ↔ gap check_77217e2e99d3_27 e :=
  gap_iff check_77217e2e99d3_27 e
example : tests check_77217e2e99d3_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第十四条（节选）　市、县级人民政府应当根据气象灾害防御的需要，组织气象、应急管理、水利、农业农村、文化和旅游、交通运输、供电等部门，
根据实际情况办理
-/
def check_f1b305a135e4_14 : Rule := ⟨"市、县级人民政府", .circumstance, "根据气象灾害防御的需要", "组织气象、应急管理、水利、农业农村、文化和旅游、交通运输、供电等部门"⟩
theorem rule_f1b305a135e4_14 (e : Evidence) :
    review check_f1b305a135e4_14 e = .missing ↔ gap check_f1b305a135e4_14 e :=
  gap_iff check_f1b305a135e4_14 e
example : tests check_f1b305a135e4_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第二十二条（节选）　市、县级人民政府应当根据气象灾害防御规划和防灾工作需要，制定本行政区域内的气象灾害应急预案，
根据实际情况办理
-/
def check_f1b305a135e4_22 : Rule := ⟨"市、县级人民政府", .circumstance, "根据气象灾害防御规划和防灾工作需要", "制定本行政区域内的气象灾害应急预案"⟩
theorem rule_f1b305a135e4_22 (e : Evidence) :
    review check_f1b305a135e4_22 e = .missing ↔ gap check_f1b305a135e4_22 e :=
  gap_iff check_f1b305a135e4_22 e
example : tests check_f1b305a135e4_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第十三条（节选）　住宅小区应当根据实际情况，改造优化通行道路，
根据实际情况办理
-/
def check_780e22bf05d0_13 : Rule := ⟨"住宅小区", .circumstance, "根据实际情况", "改造优化通行道路"⟩
theorem rule_780e22bf05d0_13 (e : Evidence) :
    review check_780e22bf05d0_13 e = .missing ↔ gap check_780e22bf05d0_13 e :=
  gap_iff check_780e22bf05d0_13 e
example : tests check_780e22bf05d0_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第三十条（节选）　对公共场所的电梯和使用年限超过十五年的电梯，电梯使用管理单位和维护保养单位应当根据实际状况，增加维护保养项目和维护保养频次。
根据实际情况办理
-/
def check_27b225a0a9f6_30 : Rule := ⟨"对公共场所的电梯和使用年限超过十五年的电梯，电梯使用管理单位和维护保养单位", .circumstance, "根据实际状况", "增加维护保养项目和维护保养频次"⟩
theorem rule_27b225a0a9f6_30 (e : Evidence) :
    review check_27b225a0a9f6_30 e = .missing ↔ gap check_27b225a0a9f6_30 e :=
  gap_iff check_27b225a0a9f6_30 e
example : tests check_27b225a0a9f6_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

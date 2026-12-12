import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第十九条（节选）　市、旗县、乡镇人民政府应当根据城镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_24cb41f81f3e_19 : Rule := ⟨"市、旗县、乡镇人民政府", .instruction, "根据城镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_24cb41f81f3e_19 (e : Evidence) :
    review check_24cb41f81f3e_19 e = .missing ↔ gap check_24cb41f81f3e_19 e :=
  gap_iff check_24cb41f81f3e_19 e
example : tests check_24cb41f81f3e_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第三十条（节选）　城市新区建设以及有条件的旧区改建，应当按照城市地下综合管廊规划，同步建设地下综合管廊。
依明示要求办理
-/
def check_24cb41f81f3e_30 : Rule := ⟨"城市新区建设以及有条件的旧区改建，", .instruction, "按照城市地下综合管廊规划", "同步建设地下综合管廊"⟩
theorem rule_24cb41f81f3e_30 (e : Evidence) :
    review check_24cb41f81f3e_30 e = .missing ↔ gap check_24cb41f81f3e_30 e :=
  gap_iff check_24cb41f81f3e_30 e
example : tests check_24cb41f81f3e_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第十一条（节选）　新建、改建、扩建建设项目应当按照城市排水专项规划等要求，建设雨水源头减排、收集利用、调蓄等设施，
依明示要求办理
-/
def check_8b736f9ce5ff_11 : Rule := ⟨"新建、改建、扩建建设项目", .instruction, "按照城市排水专项规划等要求", "建设雨水源头减排、收集利用、调蓄等设施"⟩
theorem rule_8b736f9ce5ff_11 (e : Evidence) :
    review check_8b736f9ce5ff_11 e = .missing ↔ gap check_8b736f9ce5ff_11 e :=
  gap_iff check_8b736f9ce5ff_11 e
example : tests check_8b736f9ce5ff_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第十三条（节选）　新建、改建、扩建的排水设施需要接入公共排水设施的，建设单位应当按照有关技术标准和规范要求，编制接入方案，
依明示要求办理
-/
def check_8b736f9ce5ff_13 : Rule := ⟨"新建、改建、扩建的排水设施需要接入公共排水设施的，建设单位", .instruction, "按照有关技术标准和规范要求", "编制接入方案"⟩
theorem rule_8b736f9ce5ff_13 (e : Evidence) :
    review check_8b736f9ce5ff_13 e = .missing ↔ gap check_8b736f9ce5ff_13 e :=
  gap_iff check_8b736f9ce5ff_13 e
example : tests check_8b736f9ce5ff_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第三十八条（节选）　划定城市绿线应当根据城市绿地系统规划和控制性详细规划，明确不同用地的界线、绿化用地的布局和具体坐标。
依明示要求办理
-/
def check_e4c762e9c138_38 : Rule := ⟨"划定城市绿线", .instruction, "根据城市绿地系统规划和控制性详细规划", "明确不同用地的界线、绿化用地的布局和具体坐标"⟩
theorem rule_e4c762e9c138_38 (e : Evidence) :
    review check_e4c762e9c138_38 e = .missing ↔ gap check_e4c762e9c138_38 e :=
  gap_iff check_e4c762e9c138_38 e
example : tests check_e4c762e9c138_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第二十条（节选）　市和土默特左旗、玉泉区、赛罕区人民政府生态环境等主管部门应当按照各自职责，加强对城区污水处理厂和其他流入大黑河的径流水质监测管理，
依明示要求办理
-/
def check_e2fa5d33bf04_20 : Rule := ⟨"市和土默特左旗、玉泉区、赛罕区人民政府生态环境等主管部门", .instruction, "按照各自职责", "加强对城区污水处理厂和其他流入大黑河的径流水质监测管理"⟩
theorem rule_e2fa5d33bf04_20 (e : Evidence) :
    review check_e2fa5d33bf04_20 e = .missing ↔ gap check_e2fa5d33bf04_20 e :=
  gap_iff check_e2fa5d33bf04_20 e
example : tests check_e2fa5d33bf04_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第四十条（节选）　人力资源和社会保障、教育等部门应当结合本地引才和用工需求，加强与高校对接，
结合特定情况办理
-/
def check_b867e2a67988_40 : Rule := ⟨"人力资源和社会保障、教育等部门", .consider, "结合本地引才和用工需求", "加强与高校对接"⟩
theorem rule_b867e2a67988_40 (e : Evidence) :
    review check_b867e2a67988_40 e = .missing ↔ gap check_b867e2a67988_40 e :=
  gap_iff check_b867e2a67988_40 e
example : tests check_b867e2a67988_40 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二十三条（节选）　国家机关、企业事业单位、社会组织等应当结合自身特点，制定单位内部文明行为促进措施，
结合特定情况办理
-/
def check_693b3424b1c4_23 : Rule := ⟨"国家机关、企业事业单位、社会组织等", .consider, "结合自身特点", "制定单位内部文明行为促进措施"⟩
theorem rule_693b3424b1c4_23 (e : Evidence) :
    review check_693b3424b1c4_23 e = .missing ↔ gap check_693b3424b1c4_23 e :=
  gap_iff check_693b3424b1c4_23 e
example : tests check_693b3424b1c4_23 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第二十七条（节选）　城市道路和公共服务场所，应当按照国家无障碍设施工程规定，建设和完善方便残疾人通行和使用的无障碍设施，
依明示要求办理
-/
def check_b0f34160bb11_27 : Rule := ⟨"城市道路和公共服务场所，", .instruction, "按照国家无障碍设施工程规定", "建设和完善方便残疾人通行和使用的无障碍设施"⟩
theorem rule_b0f34160bb11_27 (e : Evidence) :
    review check_b0f34160bb11_27 e = .missing ↔ gap check_b0f34160bb11_27 e :=
  gap_iff check_b0f34160bb11_27 e
example : tests check_b0f34160bb11_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第八条（节选）　市、旗县区人民政府应当依据自治区水土流失调查结果，划定水土流失重点预防区和重点治理区并向社会公告。
根据实际情况办理
-/
def check_15edd20c3e19_8 : Rule := ⟨"市、旗县区人民政府", .circumstance, "依据自治区水土流失调查结果", "划定水土流失重点预防区和重点治理区并向社会公告"⟩
theorem rule_15edd20c3e19_8 (e : Evidence) :
    review check_15edd20c3e19_8 e = .missing ↔ gap check_15edd20c3e19_8 e :=
  gap_iff check_15edd20c3e19_8 e
example : tests check_15edd20c3e19_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第十条（节选）　市、有关旗县区人民政府及其科学技术等部门应当根据生物制造产业发展需求，统筹谋划基础研究与技术研发，
根据实际情况办理
-/
def check_e636eba15350_10 : Rule := ⟨"市、有关旗县区人民政府及其科学技术等部门", .circumstance, "根据生物制造产业发展需求", "统筹谋划基础研究与技术研发"⟩
theorem rule_e636eba15350_10 (e : Evidence) :
    review check_e636eba15350_10 e = .missing ↔ gap check_e636eba15350_10 e :=
  gap_iff check_e636eba15350_10 e
example : tests check_e636eba15350_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十四条（节选）　对安全利用类耕地，旗县区人民政府农业农村主管部门应当结合当地主要作物品种和种植习惯等情况，制定并实施安全利用方案，
结合特定情况办理
-/
def check_869544b9b7d2_14 : Rule := ⟨"对安全利用类耕地，旗县区人民政府农业农村主管部门", .consider, "结合当地主要作物品种和种植习惯等情况", "制定并实施安全利用方案"⟩
theorem rule_869544b9b7d2_14 (e : Evidence) :
    review check_869544b9b7d2_14 e = .missing ↔ gap check_869544b9b7d2_14 e :=
  gap_iff check_869544b9b7d2_14 e
example : tests check_869544b9b7d2_14 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十七条（节选）　新建、改建、扩建建设项目，建设单位应当根据工程建设内容制定节水措施方案，配套建设节水设施。
依明示要求办理
-/
def check_f1a076bad943_17 : Rule := ⟨"新建、改建、扩建建设项目，建设单位", .instruction, "根据工程建设内容制定节水措施方案", "配套建设节水设施"⟩
theorem rule_f1a076bad943_17 (e : Evidence) :
    review check_f1a076bad943_17 e = .missing ↔ gap check_f1a076bad943_17 e :=
  gap_iff check_f1a076bad943_17 e
example : tests check_f1a076bad943_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第十一条（节选）　市人民政府和新城区、赛罕区人民政府应当根据文化轴带的整体布局及其周边人居环境、自然条件、配套设施等情况，推进文化轴带建设，
根据实际情况办理
-/
def check_81a747b44da5_11 : Rule := ⟨"市人民政府和新城区、赛罕区人民政府", .circumstance, "根据文化轴带的整体布局及其周边人居环境、自然条件、配套设施等情况", "推进文化轴带建设"⟩
theorem rule_81a747b44da5_11 (e : Evidence) :
    review check_81a747b44da5_11 e = .missing ↔ gap check_81a747b44da5_11 e :=
  gap_iff check_81a747b44da5_11 e
example : tests check_81a747b44da5_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第十四条（节选）　市人民政府和新城区、赛罕区人民政府应当根据满足在文化轴带参观、游览、研学等需求，建设和完善游客集散、导览导游、休憩健身、旅游公厕、停车场等公共设施，
根据实际情况办理
-/
def check_81a747b44da5_14 : Rule := ⟨"市人民政府和新城区、赛罕区人民政府", .circumstance, "根据满足在文化轴带参观、游览、研学等需求", "建设和完善游客集散、导览导游、休憩健身、旅游公厕、停车场等公共设施"⟩
theorem rule_81a747b44da5_14 (e : Evidence) :
    review check_81a747b44da5_14 e = .missing ↔ gap check_81a747b44da5_14 e :=
  gap_iff check_81a747b44da5_14 e
example : tests check_81a747b44da5_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第十条（节选）　管委会应当按照机构编制管理相关规定，实行机构精干设置和扁平管理，
依明示要求办理
-/
def check_0cf026b22bab_10 : Rule := ⟨"管委会", .instruction, "按照机构编制管理相关规定", "实行机构精干设置和扁平管理"⟩
theorem rule_0cf026b22bab_10 (e : Evidence) :
    review check_0cf026b22bab_10 e = .missing ↔ gap check_0cf026b22bab_10 e :=
  gap_iff check_0cf026b22bab_10 e
example : tests check_0cf026b22bab_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

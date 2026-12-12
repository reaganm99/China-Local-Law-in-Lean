import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第三十三条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_e99c62bae113_33 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_e99c62bae113_33 (e : Evidence) :
    review check_e99c62bae113_33 e = .unmet ↔ deficient check_e99c62bae113_33 e :=
  gap_iff check_e99c62bae113_33 e
example : tests check_e99c62bae113_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二十七条（节选）　提出的撤职案，应当写明撤职的对象和理由，
明示记载内容核对
-/
def check_95b0e28bf0f0_27 : Rule := ⟨"提出的撤职案，", .record, none, "写明", "撤职的对象和理由", []⟩
theorem rule_95b0e28bf0f0_27 (e : Evidence) :
    review check_95b0e28bf0f0_27 e = .unmet ↔ deficient check_95b0e28bf0f0_27 e :=
  gap_iff check_95b0e28bf0f0_27 e
example : tests check_95b0e28bf0f0_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三十七条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_69b9fa6a7fff_37 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_69b9fa6a7fff_37 (e : Evidence) :
    review check_69b9fa6a7fff_37 e = .unmet ↔ deficient check_69b9fa6a7fff_37 e :=
  gap_iff check_69b9fa6a7fff_37 e
example : tests check_69b9fa6a7fff_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第十九条（节选）　开展事前绩效评估的项目应当包括重点支出和重大投资项目，
明确事项核对
-/
def check_c1a93b6a9d2c_19 : Rule := ⟨"开展事前绩效评估的项目", .specify, none, "包括", "重点支出和重大投资项目", []⟩
theorem rule_c1a93b6a9d2c_19 (e : Evidence) :
    review check_c1a93b6a9d2c_19 e = .unmet ↔ deficient check_c1a93b6a9d2c_19 e :=
  gap_iff check_c1a93b6a9d2c_19 e
example : tests check_c1a93b6a9d2c_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二十二条（节选）　市级预算草案初步方案应当包括一般公共预算、政府性基金预算、国有资本经营预算和社会保险基金预算的收入预算表、支出预算表和收支平衡表，
明确事项核对
-/
def check_c1a93b6a9d2c_22 : Rule := ⟨"市级预算草案初步方案", .specify, none, "包括", "一般公共预算、政府性基金预算、国有资本经营预算和社会保险基金预算的收入预算表、支出预算表和收支平衡表", []⟩
theorem rule_c1a93b6a9d2c_22 (e : Evidence) :
    review check_c1a93b6a9d2c_22 e = .unmet ↔ deficient check_c1a93b6a9d2c_22 e :=
  gap_iff check_c1a93b6a9d2c_22 e
example : tests check_c1a93b6a9d2c_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第六十七条（节选）　财政经济工作机构（预算工作委员会）应当提出听取和审议政府债务管理情况报告的工作方案，
文书及材料核对
-/
def check_c1a93b6a9d2c_67 : Rule := ⟨"财政经济工作机构（预算工作委员会）", .submit, none, "提出", "听取和审议政府债务管理情况报告的工作方案", []⟩
theorem rule_c1a93b6a9d2c_67 (e : Evidence) :
    review check_c1a93b6a9d2c_67 e = .unmet ↔ deficient check_c1a93b6a9d2c_67 e :=
  gap_iff check_c1a93b6a9d2c_67 e
example : tests check_c1a93b6a9d2c_67 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十八条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_0c0e9e376f6f_48 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_0c0e9e376f6f_48 (e : Evidence) :
    review check_0c0e9e376f6f_48 e = .unmet ↔ deficient check_0c0e9e376f6f_48 e :=
  gap_iff check_0c0e9e376f6f_48 e
example : tests check_0c0e9e376f6f_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第六十条（节选）　有关政府部门编制的权力清单应当明确监管执法事项、依据、主体、权限、内容、方法、程序和处罚措施等内容。
明确事项核对
-/
def check_00d0640f5c72_60 : Rule := ⟨"有关政府部门编制的权力清单", .specify, none, "明确", "监管执法事项、依据、主体、权限、内容、方法、程序和处罚措施等内容", []⟩
theorem rule_00d0640f5c72_60 (e : Evidence) :
    review check_00d0640f5c72_60 e = .unmet ↔ deficient check_00d0640f5c72_60 e :=
  gap_iff check_00d0640f5c72_60 e
example : tests check_00d0640f5c72_60 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十四条（节选）　清算结束，清算组织应当提出清算报告，
文书及材料核对
-/
def check_60370634f57d_54 : Rule := ⟨"清算结束，清算组织", .submit, none, "提出", "清算报告", []⟩
theorem rule_60370634f57d_54 (e : Evidence) :
    review check_60370634f57d_54 e = .unmet ↔ deficient check_60370634f57d_54 e :=
  gap_iff check_60370634f57d_54 e
example : tests check_60370634f57d_54 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第三十六条（节选）　工作方案应当明确检查的重点内容、时间、方法和步骤，
明确事项核对
-/
def check_40a96db71e92_36 : Rule := ⟨"工作方案", .specify, none, "明确", "检查的重点内容、时间、方法和步骤", []⟩
theorem rule_40a96db71e92_36 (e : Evidence) :
    review check_40a96db71e92_36 e = .unmet ↔ deficient check_40a96db71e92_36 e :=
  gap_iff check_40a96db71e92_36 e
example : tests check_40a96db71e92_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七十九条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_40a96db71e92_79 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_40a96db71e92_79 (e : Evidence) :
    review check_40a96db71e92_79 e = .unmet ↔ deficient check_40a96db71e92_79 e :=
  gap_iff check_40a96db71e92_79 e
example : tests check_40a96db71e92_79 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第十一条（节选）　风险评估报告的内容应当包括发生安全事故的可能性、安全风险程度及防范和控制风险的建议等事项。
明确事项核对
-/
def check_6975d7e377d9_11 : Rule := ⟨"风险评估报告的内容", .specify, none, "包括", "发生安全事故的可能性、安全风险程度及防范和控制风险的建议等事项", []⟩
theorem rule_6975d7e377d9_11 (e : Evidence) :
    review check_6975d7e377d9_11 e = .unmet ↔ deficient check_6975d7e377d9_11 e :=
  gap_iff check_6975d7e377d9_11 e
example : tests check_6975d7e377d9_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第十七条（节选）　大型活动方案内容应当包括活动的时间、地点、内容、组织方式。
明确事项核对
-/
def check_6975d7e377d9_17 : Rule := ⟨"大型活动方案内容", .specify, none, "包括", "活动的时间、地点、内容、组织方式", []⟩
theorem rule_6975d7e377d9_17 (e : Evidence) :
    review check_6975d7e377d9_17 e = .unmet ↔ deficient check_6975d7e377d9_17 e :=
  gap_iff check_6975d7e377d9_17 e
example : tests check_6975d7e377d9_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十条（节选）　罢免案应当写明罢免的理由。
明示记载内容核对
-/
def check_c2c574d595ee_20 : Rule := ⟨"罢免案", .record, none, "写明", "罢免的理由", []⟩
theorem rule_c2c574d595ee_20 (e : Evidence) :
    review check_c2c574d595ee_20 e = .unmet ↔ deficient check_c2c574d595ee_20 e :=
  gap_iff check_c2c574d595ee_20 e
example : tests check_c2c574d595ee_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十一条（节选）　提议应当写明调查的对象、内容和要求。
明示记载内容核对
-/
def check_c2c574d595ee_21 : Rule := ⟨"提议", .record, none, "写明", "调查的对象、内容和要求", []⟩
theorem rule_c2c574d595ee_21 (e : Evidence) :
    review check_c2c574d595ee_21 e = .unmet ↔ deficient check_c2c574d595ee_21 e :=
  gap_iff check_c2c574d595ee_21 e
example : tests check_c2c574d595ee_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十一条（节选）　节能规划应当包括编制依据、节能目标、重点任务、保障措施等内容。
明确事项核对
-/
def check_5f0023bddd78_11 : Rule := ⟨"节能规划", .specify, none, "包括", "编制依据、节能目标、重点任务、保障措施等内容", []⟩
theorem rule_5f0023bddd78_11 (e : Evidence) :
    review check_5f0023bddd78_11 e = .unmet ↔ deficient check_5f0023bddd78_11 e :=
  gap_iff check_5f0023bddd78_11 e
example : tests check_5f0023bddd78_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第十八条（节选）　建设、勘察、设计、施工、监理等单位的法定代表人应当签署授权委托书，
签署事项核对
-/
def check_635dcb8af2d1_18 : Rule := ⟨"建设、勘察、设计、施工、监理等单位的法定代表人", .sign, none, "签署", "授权委托书", []⟩
theorem rule_635dcb8af2d1_18 (e : Evidence) :
    review check_635dcb8af2d1_18 e = .unmet ↔ deficient check_635dcb8af2d1_18 e :=
  gap_iff check_635dcb8af2d1_18 e
example : tests check_635dcb8af2d1_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第八条（节选）　应用项目清单应当包括应用事项、业务场景说明、应用场所、用卡形式等内容。
明确事项核对
-/
def check_45d8995b8dcc_8 : Rule := ⟨"应用项目清单", .specify, none, "包括", "应用事项、业务场景说明、应用场所、用卡形式等内容", []⟩
theorem rule_45d8995b8dcc_8 (e : Evidence) :
    review check_45d8995b8dcc_8 e = .unmet ↔ deficient check_45d8995b8dcc_8 e :=
  gap_iff check_45d8995b8dcc_8 e
example : tests check_45d8995b8dcc_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第十三条（节选）　市和区绿地系统规划应当包括各类绿地的功能形态、绿地指标、绿地布局面积和控制原则等内容。
明确事项核对
-/
def check_0073d439641f_13 : Rule := ⟨"市和区绿地系统规划", .specify, none, "包括", "各类绿地的功能形态、绿地指标、绿地布局面积和控制原则等内容", []⟩
theorem rule_0073d439641f_13 (e : Evidence) :
    review check_0073d439641f_13 e = .unmet ↔ deficient check_0073d439641f_13 e :=
  gap_iff check_0073d439641f_13 e
example : tests check_0073d439641f_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第五十一条（节选）　劳动保障行政部门协调处理集体协商争议应当制作协调处理协议书，
文书及材料核对
-/
def check_6c4a53bd9021_51 : Rule := ⟨"劳动保障行政部门协调处理集体协商争议", .submit, none, "制作", "协调处理协议书", []⟩
theorem rule_6c4a53bd9021_51 (e : Evidence) :
    review check_6c4a53bd9021_51 e = .unmet ↔ deficient check_6c4a53bd9021_51 e :=
  gap_iff check_6c4a53bd9021_51 e
example : tests check_6c4a53bd9021_51 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

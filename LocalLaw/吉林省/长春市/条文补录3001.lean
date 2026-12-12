import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第二十三条（节选）　市专利管理部门对专利纠纷进行调解，达成调解协议的，应当制作调解协议书。
文书及材料核对
-/
def check_d78400280e99_23 : Rule := ⟨"市专利管理部门对专利纠纷进行调解，达成调解协议的，", .submit, none, "制作", "调解协议书", []⟩
theorem rule_d78400280e99_23 (e : Evidence) :
    review check_d78400280e99_23 e = .unmet ↔ deficient check_d78400280e99_23 e :=
  gap_iff check_d78400280e99_23 e
example : tests check_d78400280e99_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十条（节选）　向常务委员会提出的议案应当同时提出议案文本和说明，
文书及材料核对
-/
def check_9873515ea450_20 : Rule := ⟨"向常务委员会提出的议案", .submit, some "同时", "提出", "议案文本和说明", []⟩
theorem rule_9873515ea450_20 (e : Evidence) :
    review check_9873515ea450_20 e = .unmet ↔ deficient check_9873515ea450_20 e :=
  gap_iff check_9873515ea450_20 e
example : tests check_9873515ea450_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十二条（节选）　提请人事任免案的机关，应当提供拟任命人员的简历和考核情况，
文书及材料核对
-/
def check_9873515ea450_22 : Rule := ⟨"提请人事任免案的机关，", .submit, none, "提供", "拟任命人员的简历和考核情况", []⟩
theorem rule_9873515ea450_22 (e : Evidence) :
    review check_9873515ea450_22 e = .unmet ↔ deficient check_9873515ea450_22 e :=
  gap_iff check_9873515ea450_22 e
example : tests check_9873515ea450_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第四十一条（节选）　质询案应当写明质询对象、质询的问题和内容，
明示记载内容核对
-/
def check_9873515ea450_41 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_9873515ea450_41 (e : Evidence) :
    review check_9873515ea450_41 e = .unmet ↔ deficient check_9873515ea450_41 e :=
  gap_iff check_9873515ea450_41 e
example : tests check_9873515ea450_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第二十七条（节选）　向市人民代表大会提出的议案，应当写明案由、案据和方案。
明示记载内容核对
-/
def check_ba56b5dabdff_27 : Rule := ⟨"向市人民代表大会提出的议案，", .record, none, "写明", "案由、案据和方案", []⟩
theorem rule_ba56b5dabdff_27 (e : Evidence) :
    review check_ba56b5dabdff_27 e = .unmet ↔ deficient check_ba56b5dabdff_27 e :=
  gap_iff check_ba56b5dabdff_27 e
example : tests check_ba56b5dabdff_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六十条（节选）　质询案应当写明质询对象、质询问题和内容。
明示记载内容核对
-/
def check_ba56b5dabdff_60 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询问题和内容", []⟩
theorem rule_ba56b5dabdff_60 (e : Evidence) :
    review check_ba56b5dabdff_60 e = .unmet ↔ deficient check_ba56b5dabdff_60 e :=
  gap_iff check_ba56b5dabdff_60 e
example : tests check_ba56b5dabdff_60 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第二十条（节选）　供水用水双方应当签订供水用水合同，
签署事项核对
-/
def check_6c3174938729_20 : Rule := ⟨"供水用水双方", .sign, none, "签订", "供水用水合同", []⟩
theorem rule_6c3174938729_20 (e : Evidence) :
    review check_6c3174938729_20 e = .unmet ↔ deficient check_6c3174938729_20 e :=
  gap_iff check_6c3174938729_20 e
example : tests check_6c3174938729_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第十九条（节选）　保护规划中应当明确保护范围，
明确事项核对
-/
def check_f7ea3c4dc2b8_19 : Rule := ⟨"保护规划中", .specify, none, "明确", "保护范围", []⟩
theorem rule_f7ea3c4dc2b8_19 (e : Evidence) :
    review check_f7ea3c4dc2b8_19 e = .unmet ↔ deficient check_f7ea3c4dc2b8_19 e :=
  gap_iff check_f7ea3c4dc2b8_19 e
example : tests check_f7ea3c4dc2b8_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第三十五条（节选）　强制执行申请书应当附具补偿金额和专户存储账号、产权调换房屋和周转用房的地点、面积等材料。
附件内容核对
-/
def check_71d2fef7b361_35 : Rule := ⟨"强制执行申请书", .attach, none, "附具", "补偿金额和专户存储账号、产权调换房屋和周转用房的地点、面积等材料", []⟩
theorem rule_71d2fef7b361_35 (e : Evidence) :
    review check_71d2fef7b361_35 e = .unmet ↔ deficient check_71d2fef7b361_35 e :=
  gap_iff check_71d2fef7b361_35 e
example : tests check_71d2fef7b361_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第二十五条（节选）　年度会计报告内容应当包括经营企业实际执行票价低于运营成本的部分，
明确事项核对
-/
def check_73c706626289_25 : Rule := ⟨"年度会计报告内容", .specify, none, "包括", "经营企业实际执行票价低于运营成本的部分", []⟩
theorem rule_73c706626289_25 (e : Evidence) :
    review check_73c706626289_25 e = .unmet ↔ deficient check_73c706626289_25 e :=
  gap_iff check_73c706626289_25 e
example : tests check_73c706626289_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第十二条（节选）　气象灾害防御规划应当包括气象灾害发生发展规律和现状、防御原则和目标、易发区和易发时段、防御设施建设和管理以及防御措施等内容。
明确事项核对
-/
def check_496f77c7568f_12 : Rule := ⟨"气象灾害防御规划", .specify, none, "包括", "气象灾害发生发展规律和现状、防御原则和目标、易发区和易发时段、防御设施建设和管理以及防御措施等内容", []⟩
theorem rule_496f77c7568f_12 (e : Evidence) :
    review check_496f77c7568f_12 e = .unmet ↔ deficient check_496f77c7568f_12 e :=
  gap_iff check_496f77c7568f_12 e
example : tests check_496f77c7568f_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第十五条（节选）　建设项目水资源论证报告书应当包括取水水源、用水合理性以及对生态与环境的影响等内容。
明确事项核对
-/
def check_16ca5008cc00_15 : Rule := ⟨"建设项目水资源论证报告书", .specify, none, "包括", "取水水源、用水合理性以及对生态与环境的影响等内容", []⟩
theorem rule_16ca5008cc00_15 (e : Evidence) :
    review check_16ca5008cc00_15 e = .unmet ↔ deficient check_16ca5008cc00_15 e :=
  gap_iff check_16ca5008cc00_15 e
example : tests check_16ca5008cc00_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第三十一条（节选）　水行政主管部门进行水统计调查、搜集、索取有关资料和核查与统计资料有关的各种原始记录和凭证，取水人必须提供真实资料和情况。
文书及材料核对
-/
def check_16ca5008cc00_31 : Rule := ⟨"水行政主管部门进行水统计调查、搜集、索取有关资料和核查与统计资料有关的各种原始记录和凭证，取水人", .submit, none, "提供", "真实资料和情况", []⟩
theorem rule_16ca5008cc00_31 (e : Evidence) :
    review check_16ca5008cc00_31 e = .unmet ↔ deficient check_16ca5008cc00_31 e :=
  gap_iff check_16ca5008cc00_31 e
example : tests check_16ca5008cc00_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第十四条（节选）　生活垃圾分类专项规划应当包括生活垃圾产生、收集、运输、处置的现状分析；
明确事项核对
-/
def check_37a5d2476fb6_14 : Rule := ⟨"生活垃圾分类专项规划", .specify, none, "包括", "生活垃圾产生、收集、运输、处置的现状分析", []⟩
theorem rule_37a5d2476fb6_14 (e : Evidence) :
    review check_37a5d2476fb6_14 e = .unmet ↔ deficient check_37a5d2476fb6_14 e :=
  gap_iff check_37a5d2476fb6_14 e
example : tests check_37a5d2476fb6_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第十二条（节选）　计划用水户申请用水计划，应当提供申请文件。
文书及材料核对
-/
def check_3cc866b87cd9_12 : Rule := ⟨"计划用水户申请用水计划，", .submit, none, "提供", "申请文件", []⟩
theorem rule_3cc866b87cd9_12 (e : Evidence) :
    review check_3cc866b87cd9_12 e = .unmet ↔ deficient check_3cc866b87cd9_12 e :=
  gap_iff check_3cc866b87cd9_12 e
example : tests check_3cc866b87cd9_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第二十五条（节选）　市、县（市）区人民政府应当明确家庭暴力司法鉴定机构，
明确事项核对
-/
def check_b285b05dbf89_25 : Rule := ⟨"市、县（市）区人民政府", .specify, none, "明确", "家庭暴力司法鉴定机构", []⟩
theorem rule_b285b05dbf89_25 (e : Evidence) :
    review check_b285b05dbf89_25 e = .unmet ↔ deficient check_b285b05dbf89_25 e :=
  gap_iff check_b285b05dbf89_25 e
example : tests check_b285b05dbf89_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

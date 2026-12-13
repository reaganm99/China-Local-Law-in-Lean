import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第五条（节选）　市财政、监察、审计部门和人民银行分支机构依法对武汉地区住房公积金的管理和使用情况实施监督。
指定主体实际经办的核对
-/
def check_e181b4e11718_5 : Rule :=
  ⟨"市财政、监察、审计部门和人民银行分支机构", "市财政、监察、审计部门和人民银行分支机构", "依法对武汉地区住房公积金的管理和使用情况实施监督", .routine⟩
theorem rule_e181b4e11718_5 (e : Evidence) :
    completed check_e181b4e11718_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e181b4e11718_5.scope = .yes ∧
    e.identity check_e181b4e11718_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e181b4e11718_5.office check_e181b4e11718_5.task = .yes ∧
    e.recorded check_e181b4e11718_5.office check_e181b4e11718_5.task = .yes ∧ routeCheck check_e181b4e11718_5.route e = .yes :=
  completed_iff check_e181b4e11718_5 e
example : tests check_e181b4e11718_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第二十三条（节选）　本市行政区域内发生的假冒他人专利或者冒充专利行为，由市管理专利工作的部门依法查处。
指定主体实际经办的核对
-/
def check_fdfd0380d46d_23 : Rule :=
  ⟨"本市行政区域内发生的假冒他人专利或者冒充专利行为，由", "市管理专利工作的部门", "依法查处", .routine⟩
theorem rule_fdfd0380d46d_23 (e : Evidence) :
    completed check_fdfd0380d46d_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_fdfd0380d46d_23.scope = .yes ∧
    e.identity check_fdfd0380d46d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fdfd0380d46d_23.office check_fdfd0380d46d_23.task = .yes ∧
    e.recorded check_fdfd0380d46d_23.office check_fdfd0380d46d_23.task = .yes ∧ routeCheck check_fdfd0380d46d_23.route e = .yes :=
  completed_iff check_fdfd0380d46d_23 e
example : tests check_fdfd0380d46d_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第五条（节选）　市人民代表大会法制委员会根据市人民政府、市人民代表大会各专门委员会、常务委员会组成人员、代表和有关方面的制定地方性法规的建议，以及本市的实际需要，经过调研论证，提出年度制定地方性法规计划草案，提请常务委员会主任会议讨论决定。
指定主体实际经办的核对
-/
def check_e5f148387d01_5 : Rule :=
  ⟨"市人民代表大会法制委员会", "市人民代表大会法制委员会", "根据市人民政府、市人民代表大会各专门委员会、常务委员会组成人员、代表和有关方面的制定地方性法规的建议，以及本市的实际需要，经过调研论证，提出年度制定地方性法规计划草案，提请常务委员会主任会议讨论决定", .routine⟩
theorem rule_e5f148387d01_5 (e : Evidence) :
    completed check_e5f148387d01_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e5f148387d01_5.scope = .yes ∧
    e.identity check_e5f148387d01_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e5f148387d01_5.office check_e5f148387d01_5.task = .yes ∧
    e.recorded check_e5f148387d01_5.office check_e5f148387d01_5.task = .yes ∧ routeCheck check_e5f148387d01_5.route e = .yes :=
  completed_iff check_e5f148387d01_5 e
example : tests check_e5f148387d01_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第十一条（节选）　市人民代表大会常务委员会主任会议、有关的专门委员会根据需要，听取有关地方性法规草案起草工作的情况汇报，督促起草工作按期完成。
指定主体实际经办的核对
-/
def check_e5f148387d01_11 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议、有关的专门委员会", "市人民代表大会常务委员会主任会议、有关的专门委员会", "根据需要，听取有关地方性法规草案起草工作的情况汇报，督促起草工作按期完成", .routine⟩
theorem rule_e5f148387d01_11 (e : Evidence) :
    completed check_e5f148387d01_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_e5f148387d01_11.scope = .yes ∧
    e.identity check_e5f148387d01_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e5f148387d01_11.office check_e5f148387d01_11.task = .yes ∧
    e.recorded check_e5f148387d01_11.office check_e5f148387d01_11.task = .yes ∧ routeCheck check_e5f148387d01_11.route e = .yes :=
  completed_iff check_e5f148387d01_11 e
example : tests check_e5f148387d01_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十八条（节选）　市人民政府及其相关部门在项目、资金安排上对革命老区给予重点扶持，基础设施和社会事业建设等项目优先安排到革命老区。
指定主体实际经办的核对
-/
def check_c3fad2fc045b_18 : Rule :=
  ⟨"市人民政府及其相关部门", "市人民政府及其相关部门", "在项目、资金安排上对革命老区给予重点扶持，基础设施和社会事业建设等项目优先安排到革命老区", .routine⟩
theorem rule_c3fad2fc045b_18 (e : Evidence) :
    completed check_c3fad2fc045b_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_c3fad2fc045b_18.scope = .yes ∧
    e.identity check_c3fad2fc045b_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c3fad2fc045b_18.office check_c3fad2fc045b_18.task = .yes ∧
    e.recorded check_c3fad2fc045b_18.office check_c3fad2fc045b_18.task = .yes ∧ routeCheck check_c3fad2fc045b_18.route e = .yes :=
  completed_iff check_c3fad2fc045b_18 e
example : tests check_c3fad2fc045b_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第五条（节选）　发展改革主管部门负责拟订并组织实施养老服务体系规划，推动养老服务业发展。
指定主体实际经办的核对
-/
def check_44df46b30abd_5 : Rule :=
  ⟨"发展改革主管部门", "发展改革主管部门", "负责拟订并组织实施养老服务体系规划，推动养老服务业发展", .routine⟩
theorem rule_44df46b30abd_5 (e : Evidence) :
    completed check_44df46b30abd_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_44df46b30abd_5.scope = .yes ∧
    e.identity check_44df46b30abd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_44df46b30abd_5.office check_44df46b30abd_5.task = .yes ∧
    e.recorded check_44df46b30abd_5.office check_44df46b30abd_5.task = .yes ∧ routeCheck check_44df46b30abd_5.route e = .yes :=
  completed_iff check_44df46b30abd_5 e
example : tests check_44df46b30abd_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第五条（节选）　未设立供销合作社的区，由区人民政府确定的管理部门接受区商务行政主管部门的委托，负责再生资源回收行业管理工作。
指定主体实际经办的核对
-/
def check_365204189779_5 : Rule :=
  ⟨"未设立供销合作社的区，由", "区人民政府", "确定的管理部门接受区商务行政主管部门的委托，负责再生资源回收行业管理工作", .routine⟩
theorem rule_365204189779_5 (e : Evidence) :
    completed check_365204189779_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_365204189779_5.scope = .yes ∧
    e.identity check_365204189779_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_365204189779_5.office check_365204189779_5.task = .yes ∧
    e.recorded check_365204189779_5.office check_365204189779_5.task = .yes ∧ routeCheck check_365204189779_5.route e = .yes :=
  completed_iff check_365204189779_5 e
example : tests check_365204189779_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第二十三条（节选）　人民调解组织依法调解民间纠纷，促使当事人在平等协商的基础上自愿达成调解协议。
指定主体实际经办的核对
-/
def check_a15f76180be2_23 : Rule :=
  ⟨"人民调解组织", "人民调解组织", "依法调解民间纠纷，促使当事人在平等协商的基础上自愿达成调解协议", .routine⟩
theorem rule_a15f76180be2_23 (e : Evidence) :
    completed check_a15f76180be2_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_a15f76180be2_23.scope = .yes ∧
    e.identity check_a15f76180be2_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a15f76180be2_23.office check_a15f76180be2_23.task = .yes ∧
    e.recorded check_a15f76180be2_23.office check_a15f76180be2_23.task = .yes ∧ routeCheck check_a15f76180be2_23.route e = .yes :=
  completed_iff check_a15f76180be2_23 e
example : tests check_a15f76180be2_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第三条（节选）　市、区红十字会机构按照规定独立设置，配备专职工作人员。
指定主体实际经办的核对
-/
def check_40b5b63a820c_3 : Rule :=
  ⟨"市、区红十字会机构", "市、区红十字会机构", "按照规定独立设置，配备专职工作人员", .routine⟩
theorem rule_40b5b63a820c_3 (e : Evidence) :
    completed check_40b5b63a820c_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_40b5b63a820c_3.scope = .yes ∧
    e.identity check_40b5b63a820c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_40b5b63a820c_3.office check_40b5b63a820c_3.task = .yes ∧
    e.recorded check_40b5b63a820c_3.office check_40b5b63a820c_3.task = .yes ∧ routeCheck check_40b5b63a820c_3.route e = .yes :=
  completed_iff check_40b5b63a820c_3 e
example : tests check_40b5b63a820c_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第四十四条（节选）　交通运输主管部门依法撤销相关巡游车经营者、网约车平台公司和车辆的许可证件。
指定主体实际经办的核对
-/
def check_4def67cc9945_44 : Rule :=
  ⟨"交通运输主管部门", "交通运输主管部门", "依法撤销相关巡游车经营者、网约车平台公司和车辆的许可证件", .routine⟩
theorem rule_4def67cc9945_44 (e : Evidence) :
    completed check_4def67cc9945_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_4def67cc9945_44.scope = .yes ∧
    e.identity check_4def67cc9945_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4def67cc9945_44.office check_4def67cc9945_44.task = .yes ∧
    e.recorded check_4def67cc9945_44.office check_4def67cc9945_44.task = .yes ∧ routeCheck check_4def67cc9945_44.route e = .yes :=
  completed_iff check_4def67cc9945_44 e
example : tests check_4def67cc9945_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十二条（节选）　司法机关对不通晓汉语、汉文的少数民族诉讼参与人应提供翻译。
指定主体实际经办的核对
-/
def check_99f506cd5744_12 : Rule :=
  ⟨"司法机关", "司法机关", "对不通晓汉语、汉文的少数民族诉讼参与人应提供翻译", .routine⟩
theorem rule_99f506cd5744_12 (e : Evidence) :
    completed check_99f506cd5744_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_99f506cd5744_12.scope = .yes ∧
    e.identity check_99f506cd5744_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_99f506cd5744_12.office check_99f506cd5744_12.task = .yes ∧
    e.recorded check_99f506cd5744_12.office check_99f506cd5744_12.task = .yes ∧ routeCheck check_99f506cd5744_12.route e = .yes :=
  completed_iff check_99f506cd5744_12 e
example : tests check_99f506cd5744_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二十一条（节选）　市、区总工会依法派员参加同级劳动争议仲裁委员会。
指定主体实际经办的核对
-/
def check_045fd4103b9f_21 : Rule :=
  ⟨"市、区总工会", "市、区总工会", "依法派员参加同级劳动争议仲裁委员会", .routine⟩
theorem rule_045fd4103b9f_21 (e : Evidence) :
    completed check_045fd4103b9f_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_045fd4103b9f_21.scope = .yes ∧
    e.identity check_045fd4103b9f_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_045fd4103b9f_21.office check_045fd4103b9f_21.task = .yes ∧
    e.recorded check_045fd4103b9f_21.office check_045fd4103b9f_21.task = .yes ∧ routeCheck check_045fd4103b9f_21.route e = .yes :=
  completed_iff check_045fd4103b9f_21 e
example : tests check_045fd4103b9f_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第十三条（节选）　市、区城市管理主管部门组织实施市容环境卫生责任制，落实市容环境卫生工作，负责市容环境卫生的监督检查。
指定主体实际经办的核对
-/
def check_9ac0f760eb03_13 : Rule :=
  ⟨"市、区城市管理主管部门", "市、区城市管理主管部门", "组织实施市容环境卫生责任制，落实市容环境卫生工作，负责市容环境卫生的监督检查", .routine⟩
theorem rule_9ac0f760eb03_13 (e : Evidence) :
    completed check_9ac0f760eb03_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ac0f760eb03_13.scope = .yes ∧
    e.identity check_9ac0f760eb03_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ac0f760eb03_13.office check_9ac0f760eb03_13.task = .yes ∧
    e.recorded check_9ac0f760eb03_13.office check_9ac0f760eb03_13.task = .yes ∧ routeCheck check_9ac0f760eb03_13.route e = .yes :=
  completed_iff check_9ac0f760eb03_13 e
example : tests check_9ac0f760eb03_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第二十四条（节选）　市、区人民政府建立控制吸烟工作联席会议制度。
指定主体实际经办的核对
-/
def check_a55396d5dbd2_24 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "建立控制吸烟工作联席会议制度", .routine⟩
theorem rule_a55396d5dbd2_24 (e : Evidence) :
    completed check_a55396d5dbd2_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_a55396d5dbd2_24.scope = .yes ∧
    e.identity check_a55396d5dbd2_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a55396d5dbd2_24.office check_a55396d5dbd2_24.task = .yes ∧
    e.recorded check_a55396d5dbd2_24.office check_a55396d5dbd2_24.task = .yes ∧ routeCheck check_a55396d5dbd2_24.route e = .yes :=
  completed_iff check_a55396d5dbd2_24 e
example : tests check_a55396d5dbd2_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第十条（节选）　文化市场管理部门对文化市场的管理，实行目标管理责任制。
指定主体实际经办的核对
-/
def check_1ec5836c191b_10 : Rule :=
  ⟨"文化市场管理部门", "文化市场管理部门", "对文化市场的管理，实行目标管理责任制", .routine⟩
theorem rule_1ec5836c191b_10 (e : Evidence) :
    completed check_1ec5836c191b_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_1ec5836c191b_10.scope = .yes ∧
    e.identity check_1ec5836c191b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1ec5836c191b_10.office check_1ec5836c191b_10.task = .yes ∧
    e.recorded check_1ec5836c191b_10.office check_1ec5836c191b_10.task = .yes ∧ routeCheck check_1ec5836c191b_10.route e = .yes :=
  completed_iff check_1ec5836c191b_10 e
example : tests check_1ec5836c191b_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第九条（节选）　鼓励和支持自然人、法人和非法人组织以捐赠、资助、赞助、依法设立基金会或者专项基金等形式，参与和支持汉剧保护传承发展。
指定主体实际经办的核对
-/
def check_2113465f2545_9 : Rule :=
  ⟨"鼓励和支持自然人、法人和非法人", "鼓励和支持自然人、法人和非法人", "组织以捐赠、资助、赞助、依法设立基金会或者专项基金等形式，参与和支持汉剧保护传承发展", .routine⟩
theorem rule_2113465f2545_9 (e : Evidence) :
    completed check_2113465f2545_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_2113465f2545_9.scope = .yes ∧
    e.identity check_2113465f2545_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2113465f2545_9.office check_2113465f2545_9.task = .yes ∧
    e.recorded check_2113465f2545_9.office check_2113465f2545_9.task = .yes ∧ routeCheck check_2113465f2545_9.route e = .yes :=
  completed_iff check_2113465f2545_9 e
example : tests check_2113465f2545_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第十九条（节选）　法律援助机构对受理法律援助的管辖有争议的，由市司法行政部门指定法律援助机构受理。
指定主体实际经办的核对
-/
def check_f08b8d734dc0_19 : Rule :=
  ⟨"法律援助机构对受理法律援助的管辖有争议的，由", "市司法行政部门", "指定法律援助机构受理", .routine⟩
theorem rule_f08b8d734dc0_19 (e : Evidence) :
    completed check_f08b8d734dc0_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_f08b8d734dc0_19.scope = .yes ∧
    e.identity check_f08b8d734dc0_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f08b8d734dc0_19.office check_f08b8d734dc0_19.task = .yes ∧
    e.recorded check_f08b8d734dc0_19.office check_f08b8d734dc0_19.task = .yes ∧ routeCheck check_f08b8d734dc0_19.route e = .yes :=
  completed_iff check_f08b8d734dc0_19 e
example : tests check_f08b8d734dc0_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文节选
第二条（节选）　本规定由各级人民政府组织实施。
指定主体实际经办的核对
-/
def check_26b473cc0db1_2 : Rule :=
  ⟨"本规定由", "各级人民政府", "组织实施", .routine⟩
theorem rule_26b473cc0db1_2 (e : Evidence) :
    completed check_26b473cc0db1_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_26b473cc0db1_2.scope = .yes ∧
    e.identity check_26b473cc0db1_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_26b473cc0db1_2.office check_26b473cc0db1_2.task = .yes ∧
    e.recorded check_26b473cc0db1_2.office check_26b473cc0db1_2.task = .yes ∧ routeCheck check_26b473cc0db1_2.route e = .yes :=
  completed_iff check_26b473cc0db1_2 e
example : tests check_26b473cc0db1_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三条（节选）　爱国卫生工作遵循政府领导、部门协作、群众动手、社会参与、依法治理、科学指导的原则。
指定主体实际经办的核对
-/
def check_bdb807bda002_3 : Rule :=
  ⟨"爱国卫生工作遵循政府", "爱国卫生工作遵循政府", "领导、部门协作、群众动手、社会参与、依法治理、科学指导的原则", .routine⟩
theorem rule_bdb807bda002_3 (e : Evidence) :
    completed check_bdb807bda002_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_bdb807bda002_3.scope = .yes ∧
    e.identity check_bdb807bda002_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bdb807bda002_3.office check_bdb807bda002_3.task = .yes ∧
    e.recorded check_bdb807bda002_3.office check_bdb807bda002_3.task = .yes ∧ routeCheck check_bdb807bda002_3.route e = .yes :=
  completed_iff check_bdb807bda002_3 e
example : tests check_bdb807bda002_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第二十八条（节选）　专项资金的筹集、使用和管理办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_6e3473c9354e_28 : Rule :=
  ⟨"专项资金的筹集、使用和管理办法由", "市人民政府", "制定", .routine⟩
theorem rule_6e3473c9354e_28 (e : Evidence) :
    completed check_6e3473c9354e_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_6e3473c9354e_28.scope = .yes ∧
    e.identity check_6e3473c9354e_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6e3473c9354e_28.office check_6e3473c9354e_28.task = .yes ∧
    e.recorded check_6e3473c9354e_28.office check_6e3473c9354e_28.task = .yes ∧ routeCheck check_6e3473c9354e_28.route e = .yes :=
  completed_iff check_6e3473c9354e_28 e
example : tests check_6e3473c9354e_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第四十六条（节选）　属于国家级、省级、市级新产品项目计划的新产品，经鉴定投产后，按现行财政体制，由市、区财政按照国家级新产品三年、省、市级新产品二年新增增值税地方留成部分的百分之六十计算给予奖励。
指定主体实际经办的核对
-/
def check_7255433f243b_46 : Rule :=
  ⟨"属于国家级、省级、市级新产品项目计划的新产品，经鉴定投产后，按现行财政体制，由", "市、区财政", "按照国家级新产品三年、省、市级新产品二年新增增值税地方留成部分的百分之六十计算给予奖励", .routine⟩
theorem rule_7255433f243b_46 (e : Evidence) :
    completed check_7255433f243b_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_7255433f243b_46.scope = .yes ∧
    e.identity check_7255433f243b_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7255433f243b_46.office check_7255433f243b_46.task = .yes ∧
    e.recorded check_7255433f243b_46.office check_7255433f243b_46.task = .yes ∧ routeCheck check_7255433f243b_46.route e = .yes :=
  completed_iff check_7255433f243b_46 e
example : tests check_7255433f243b_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第五十条（节选）　精神障碍及重性精神障碍的诊断标准由卫生行政部门按照国家有关规定确定。
指定主体实际经办的核对
-/
def check_61745e5b11f8_50 : Rule :=
  ⟨"精神障碍及重性精神障碍的诊断标准由", "卫生行政部门", "按照国家有关规定确定", .routine⟩
theorem rule_61745e5b11f8_50 (e : Evidence) :
    completed check_61745e5b11f8_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_61745e5b11f8_50.scope = .yes ∧
    e.identity check_61745e5b11f8_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_61745e5b11f8_50.office check_61745e5b11f8_50.task = .yes ∧
    e.recorded check_61745e5b11f8_50.office check_61745e5b11f8_50.task = .yes ∧ routeCheck check_61745e5b11f8_50.route e = .yes :=
  completed_iff check_61745e5b11f8_50 e
example : tests check_61745e5b11f8_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第五条（节选）　市、区平安建设主管机关具体组织实施见义勇为人员的确认、奖励和保护工作。
指定主体实际经办的核对
-/
def check_1de8a7f27c28_5 : Rule :=
  ⟨"市、区平安建设主管机关具体组织", "市、区平安建设主管机关具体组织", "实施见义勇为人员的确认、奖励和保护工作", .routine⟩
theorem rule_1de8a7f27c28_5 (e : Evidence) :
    completed check_1de8a7f27c28_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1de8a7f27c28_5.scope = .yes ∧
    e.identity check_1de8a7f27c28_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1de8a7f27c28_5.office check_1de8a7f27c28_5.task = .yes ∧
    e.recorded check_1de8a7f27c28_5.office check_1de8a7f27c28_5.task = .yes ∧ routeCheck check_1de8a7f27c28_5.route e = .yes :=
  completed_iff check_1de8a7f27c28_5 e
example : tests check_1de8a7f27c28_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第三条（节选）　武汉经济技术开发区范围内的防洪日常管理工作由该开发区管理委员会负责。
指定主体实际经办的核对
-/
def check_2c2158b685c1_3 : Rule :=
  ⟨"武汉经济技术开发区范围内的防洪日常管理工作由", "该开发区管理委员会", "负责", .routine⟩
theorem rule_2c2158b685c1_3 (e : Evidence) :
    completed check_2c2158b685c1_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_2c2158b685c1_3.scope = .yes ∧
    e.identity check_2c2158b685c1_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2c2158b685c1_3.office check_2c2158b685c1_3.task = .yes ∧
    e.recorded check_2c2158b685c1_3.office check_2c2158b685c1_3.task = .yes ∧ routeCheck check_2c2158b685c1_3.route e = .yes :=
  completed_iff check_2c2158b685c1_3 e
example : tests check_2c2158b685c1_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第三十三条（节选）　外商投资企业在开发区自建或购置的自用新建房屋，自建成或购置的月份起，免征房产税3年。
指定主体实际经办的核对
-/
def check_159c8e3f5e67_33 : Rule :=
  ⟨"外商投资企业", "外商投资企业", "在开发区自建或购置的自用新建房屋，自建成或购置的月份起，免征房产税3年", .routine⟩
theorem rule_159c8e3f5e67_33 (e : Evidence) :
    completed check_159c8e3f5e67_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_159c8e3f5e67_33.scope = .yes ∧
    e.identity check_159c8e3f5e67_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_159c8e3f5e67_33.office check_159c8e3f5e67_33.task = .yes ∧
    e.recorded check_159c8e3f5e67_33.office check_159c8e3f5e67_33.task = .yes ∧ routeCheck check_159c8e3f5e67_33.route e = .yes :=
  completed_iff check_159c8e3f5e67_33 e
example : tests check_159c8e3f5e67_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

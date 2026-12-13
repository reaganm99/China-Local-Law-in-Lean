import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第八条（节选）　省人民政府编制全省乡村振兴总体规划。
指定主体实际经办的核对
-/
def check_e980e999d395_8 : Rule :=
  ⟨"省人民政府", "省人民政府", "编制全省乡村振兴总体规划", .routine⟩
theorem rule_e980e999d395_8 (e : Evidence) :
    completed check_e980e999d395_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_e980e999d395_8.scope = .yes ∧
    e.identity check_e980e999d395_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e980e999d395_8.office check_e980e999d395_8.task = .yes ∧
    e.recorded check_e980e999d395_8.office check_e980e999d395_8.task = .yes ∧ routeCheck check_e980e999d395_8.route e = .yes :=
  completed_iff check_e980e999d395_8 e
example : tests check_e980e999d395_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第九条（节选）　代表约见国家机关负责人由组织约见活动的人大常委会或者其相关工作机构负责人主持。
指定主体实际经办的核对
-/
def check_72a3a43f4e28_9 : Rule :=
  ⟨"代表约见国家机关负责人由", "组织约见活动的人大常委会或者其相关工作机构负责人", "主持", .routine⟩
theorem rule_72a3a43f4e28_9 (e : Evidence) :
    completed check_72a3a43f4e28_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_72a3a43f4e28_9.scope = .yes ∧
    e.identity check_72a3a43f4e28_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_72a3a43f4e28_9.office check_72a3a43f4e28_9.task = .yes ∧
    e.recorded check_72a3a43f4e28_9.office check_72a3a43f4e28_9.task = .yes ∧ routeCheck check_72a3a43f4e28_9.route e = .yes :=
  completed_iff check_72a3a43f4e28_9 e
example : tests check_72a3a43f4e28_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第十二条（节选）　国家出资企业根据公司章程，自主决定企业的日常经营管理，组织实施企业的经营计划，决定企业内部机构设置、人员聘用，制定公司基本管理制度。
指定主体实际经办的核对
-/
def check_1607f82761db_12 : Rule :=
  ⟨"国家出资企业", "国家出资企业", "根据公司章程，自主决定企业的日常经营管理，组织实施企业的经营计划，决定企业内部机构设置、人员聘用，制定公司基本管理制度", .routine⟩
theorem rule_1607f82761db_12 (e : Evidence) :
    completed check_1607f82761db_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_1607f82761db_12.scope = .yes ∧
    e.identity check_1607f82761db_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1607f82761db_12.office check_1607f82761db_12.task = .yes ∧
    e.recorded check_1607f82761db_12.office check_1607f82761db_12.task = .yes ∧ routeCheck check_1607f82761db_12.route e = .yes :=
  completed_iff check_1607f82761db_12 e
example : tests check_1607f82761db_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第五条（节选）　审计机关对内部审计工作实施统一指导和监督。
指定主体实际经办的核对
-/
def check_2db6416b9e89_5 : Rule :=
  ⟨"审计机关", "审计机关", "对内部审计工作实施统一指导和监督", .routine⟩
theorem rule_2db6416b9e89_5 (e : Evidence) :
    completed check_2db6416b9e89_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2db6416b9e89_5.scope = .yes ∧
    e.identity check_2db6416b9e89_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2db6416b9e89_5.office check_2db6416b9e89_5.task = .yes ∧
    e.recorded check_2db6416b9e89_5.office check_2db6416b9e89_5.task = .yes ∧ routeCheck check_2db6416b9e89_5.route e = .yes :=
  completed_iff check_2db6416b9e89_5 e
example : tests check_2db6416b9e89_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第六十五条（节选）　规模化生产农户，指具备一定农业生产规模的农户，如家庭农场、种养大户等，具体标准由省人民政府农业农村主管部门制定。
指定主体实际经办的核对
-/
def check_c543ab12af9d_65 : Rule :=
  ⟨"规模化生产农户，指具备一定农业生产规模的农户，如家庭农场、种养大户等，具体标准由", "省人民政府农业农村主管部门", "制定", .routine⟩
theorem rule_c543ab12af9d_65 (e : Evidence) :
    completed check_c543ab12af9d_65 e = true ↔ e.sameMatter = true ∧ e.conditions check_c543ab12af9d_65.scope = .yes ∧
    e.identity check_c543ab12af9d_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c543ab12af9d_65.office check_c543ab12af9d_65.task = .yes ∧
    e.recorded check_c543ab12af9d_65.office check_c543ab12af9d_65.task = .yes ∧ routeCheck check_c543ab12af9d_65.route e = .yes :=
  completed_iff check_c543ab12af9d_65 e
example : tests check_c543ab12af9d_65 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二十四条（节选）　分洪区管理部门在每年汛期前应制订分洪转移工作方案，并报省、市防汛指挥部门批准。
指定主体实际经办的核对
-/
def check_65e679f0a48d_24 : Rule :=
  ⟨"分洪区管理部门", "分洪区管理部门", "在每年汛期前应制订分洪转移工作方案，并报省、市防汛指挥部门批准", .routine⟩
theorem rule_65e679f0a48d_24 (e : Evidence) :
    completed check_65e679f0a48d_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_65e679f0a48d_24.scope = .yes ∧
    e.identity check_65e679f0a48d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65e679f0a48d_24.office check_65e679f0a48d_24.task = .yes ∧
    e.recorded check_65e679f0a48d_24.office check_65e679f0a48d_24.task = .yes ∧ routeCheck check_65e679f0a48d_24.route e = .yes :=
  completed_iff check_65e679f0a48d_24 e
example : tests check_65e679f0a48d_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十三条（节选）　主任会议审议人事任免议案，听取提请机关或者有关部门负责人介绍相关人选的情况，人事任免工作机构报告对人事任免议案的审查情况。
指定主体实际经办的核对
-/
def check_6d0701d9bc1f_33 : Rule :=
  ⟨"主任会议", "主任会议", "审议人事任免议案，听取提请机关或者有关部门负责人介绍相关人选的情况，人事任免工作机构报告对人事任免议案的审查情况", .routine⟩
theorem rule_6d0701d9bc1f_33 (e : Evidence) :
    completed check_6d0701d9bc1f_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_6d0701d9bc1f_33.scope = .yes ∧
    e.identity check_6d0701d9bc1f_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6d0701d9bc1f_33.office check_6d0701d9bc1f_33.task = .yes ∧
    e.recorded check_6d0701d9bc1f_33.office check_6d0701d9bc1f_33.task = .yes ∧ routeCheck check_6d0701d9bc1f_33.route e = .yes :=
  completed_iff check_6d0701d9bc1f_33 e
example : tests check_6d0701d9bc1f_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第六条（节选）　县级以上人民政府有关部门的大气污染防治职责清单由本级人民政府依法制定。
指定主体实际经办的核对
-/
def check_5be3f7717b57_6 : Rule :=
  ⟨"县级以上人民政府有关部门的大气污染防治职责清单由", "本级人民政府", "依法制定", .routine⟩
theorem rule_5be3f7717b57_6 (e : Evidence) :
    completed check_5be3f7717b57_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_5be3f7717b57_6.scope = .yes ∧
    e.identity check_5be3f7717b57_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5be3f7717b57_6.office check_5be3f7717b57_6.task = .yes ∧
    e.recorded check_5be3f7717b57_6.office check_5be3f7717b57_6.task = .yes ∧ routeCheck check_5be3f7717b57_6.route e = .yes :=
  completed_iff check_5be3f7717b57_6 e
example : tests check_5be3f7717b57_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第十四条（节选）　省人民政府根据国家大气环境质量标准、大气污染物排放标准，结合本省大气环境质量状况和经济、技术条件，制定严于国家标准的地方标准或者对国家标准中未作规定的项目制定地方标准，并报国务院生态环境主管部门备案。
指定主体实际经办的核对
-/
def check_5be3f7717b57_14 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据国家大气环境质量标准、大气污染物排放标准，结合本省大气环境质量状况和经济、技术条件，制定严于国家标准的地方标准或者对国家标准中未作规定的项目制定地方标准，并报国务院生态环境主管部门备案", .routine⟩
theorem rule_5be3f7717b57_14 (e : Evidence) :
    completed check_5be3f7717b57_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_5be3f7717b57_14.scope = .yes ∧
    e.identity check_5be3f7717b57_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5be3f7717b57_14.office check_5be3f7717b57_14.task = .yes ∧
    e.recorded check_5be3f7717b57_14.office check_5be3f7717b57_14.task = .yes ∧ routeCheck check_5be3f7717b57_14.route e = .yes :=
  completed_iff check_5be3f7717b57_14 e
example : tests check_5be3f7717b57_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第二条（节选）　居民委员会依法进行自治活动。
指定主体实际经办的核对
-/
def check_8fce6ce59e44_2 : Rule :=
  ⟨"居民委员会", "居民委员会", "依法进行自治活动", .routine⟩
theorem rule_8fce6ce59e44_2 (e : Evidence) :
    completed check_8fce6ce59e44_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_8fce6ce59e44_2.scope = .yes ∧
    e.identity check_8fce6ce59e44_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8fce6ce59e44_2.office check_8fce6ce59e44_2.task = .yes ∧
    e.recorded check_8fce6ce59e44_2.office check_8fce6ce59e44_2.task = .yes ∧ routeCheck check_8fce6ce59e44_2.route e = .yes :=
  completed_iff check_8fce6ce59e44_2 e
example : tests check_8fce6ce59e44_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第三条（节选）　各级人民政府负责本行政区域内的文物保护工作，并将其纳入国民经济和社会发展规划，制定文物保护及文物事业发展的任务、目标和措施。
指定主体实际经办的核对
-/
def check_803b2cd5f430_3 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "负责本行政区域内的文物保护工作，并将其纳入国民经济和社会发展规划，制定文物保护及文物事业发展的任务、目标和措施", .routine⟩
theorem rule_803b2cd5f430_3 (e : Evidence) :
    completed check_803b2cd5f430_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_803b2cd5f430_3.scope = .yes ∧
    e.identity check_803b2cd5f430_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_803b2cd5f430_3.office check_803b2cd5f430_3.task = .yes ∧
    e.recorded check_803b2cd5f430_3.office check_803b2cd5f430_3.task = .yes ∧ routeCheck check_803b2cd5f430_3.route e = .yes :=
  completed_iff check_803b2cd5f430_3 e
example : tests check_803b2cd5f430_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第二十九条（节选）　民族自治地方的自治机关根据《中华人民共和国人口与计划生育法》和省有关规定，结合本地方的实际情况，制定人口与计划生育的具体规定。
指定主体实际经办的核对
-/
def check_b8a9cbb76102_29 : Rule :=
  ⟨"民族自治地方的自治机关", "民族自治地方的自治机关", "根据《中华人民共和国人口与计划生育法》和省有关规定，结合本地方的实际情况，制定人口与计划生育的具体规定", .routine⟩
theorem rule_b8a9cbb76102_29 (e : Evidence) :
    completed check_b8a9cbb76102_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_b8a9cbb76102_29.scope = .yes ∧
    e.identity check_b8a9cbb76102_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b8a9cbb76102_29.office check_b8a9cbb76102_29.task = .yes ∧
    e.recorded check_b8a9cbb76102_29.office check_b8a9cbb76102_29.task = .yes ∧ routeCheck check_b8a9cbb76102_29.route e = .yes :=
  completed_iff check_b8a9cbb76102_29 e
example : tests check_b8a9cbb76102_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第八条（节选）　属于财政拨补事业费的单位，由人民政府按照有关规定纳入本级财政统筹安排。
指定主体实际经办的核对
-/
def check_464f23542bda_8 : Rule :=
  ⟨"属于财政拨补事业费的单位，由", "人民政府", "按照有关规定纳入本级财政统筹安排", .routine⟩
theorem rule_464f23542bda_8 (e : Evidence) :
    completed check_464f23542bda_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_464f23542bda_8.scope = .yes ∧
    e.identity check_464f23542bda_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_464f23542bda_8.office check_464f23542bda_8.task = .yes ∧
    e.recorded check_464f23542bda_8.office check_464f23542bda_8.task = .yes ∧ routeCheck check_464f23542bda_8.route e = .yes :=
  completed_iff check_464f23542bda_8 e
example : tests check_464f23542bda_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二十条（节选）　安全生产监督管理部门对安全技术措施专项费用使用情况实施监督。
指定主体实际经办的核对
-/
def check_1b9e4bea41df_20 : Rule :=
  ⟨"安全生产监督管理部门", "安全生产监督管理部门", "对安全技术措施专项费用使用情况实施监督", .routine⟩
theorem rule_1b9e4bea41df_20 (e : Evidence) :
    completed check_1b9e4bea41df_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_1b9e4bea41df_20.scope = .yes ∧
    e.identity check_1b9e4bea41df_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1b9e4bea41df_20.office check_1b9e4bea41df_20.task = .yes ∧
    e.recorded check_1b9e4bea41df_20.office check_1b9e4bea41df_20.task = .yes ∧ routeCheck check_1b9e4bea41df_20.route e = .yes :=
  completed_iff check_1b9e4bea41df_20 e
example : tests check_1b9e4bea41df_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第八条（节选）　各级人民政府及相关部门对在维护老年人合法权益、发展老龄事业和敬老、爱老、养老、助老方面作出显著成绩的组织、家庭或者个人，以及参与社会发展作出突出贡献的老年人，予以表彰或者奖励。
指定主体实际经办的核对
-/
def check_ae7d3f2562ee_8 : Rule :=
  ⟨"各级人民政府及相关部门", "各级人民政府及相关部门", "对在维护老年人合法权益、发展老龄事业和敬老、爱老、养老、助老方面作出显著成绩的组织、家庭或者个人，以及参与社会发展作出突出贡献的老年人，予以表彰或者奖励", .routine⟩
theorem rule_ae7d3f2562ee_8 (e : Evidence) :
    completed check_ae7d3f2562ee_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_ae7d3f2562ee_8.scope = .yes ∧
    e.identity check_ae7d3f2562ee_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ae7d3f2562ee_8.office check_ae7d3f2562ee_8.task = .yes ∧
    e.recorded check_ae7d3f2562ee_8.office check_ae7d3f2562ee_8.task = .yes ∧ routeCheck check_ae7d3f2562ee_8.route e = .yes :=
  completed_iff check_ae7d3f2562ee_8 e
example : tests check_ae7d3f2562ee_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第十七条（节选）　省人民政府统计部门会同节能行政主管部门及有关部门，做好能源消费和利用状况的统计工作，每年定期向社会公布各市（州）单位生产总值耗能以及主要耗能行业、重点用能单位的能耗情况等信息。
指定主体共同办理的核对
-/
def check_60eb3371f326_17 : Rule :=
  ⟨"省人民政府统计部门", "省人民政府统计部门", "会同节能行政主管部门及有关部门，做好能源消费和利用状况的统计工作，每年定期向社会公布各市（州）单位生产总值耗能以及主要耗能行业、重点用能单位的能耗情况等信息", .coordination⟩
theorem rule_60eb3371f326_17 (e : Evidence) :
    completed check_60eb3371f326_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_60eb3371f326_17.scope = .yes ∧
    e.identity check_60eb3371f326_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_60eb3371f326_17.office check_60eb3371f326_17.task = .yes ∧
    e.recorded check_60eb3371f326_17.office check_60eb3371f326_17.task = .yes ∧ routeCheck check_60eb3371f326_17.route e = .yes :=
  completed_iff check_60eb3371f326_17 e
example : tests check_60eb3371f326_17 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四十三条（节选）　被批准服现役的应征公民，是机关、团体、企业事业单位工作人员的，由原单位发给截至离职当月的全部工资、奖金及各种补贴。
指定主体实际经办的核对
-/
def check_968c326561c4_43 : Rule :=
  ⟨"被批准服现役的应征公民，是机关、团体、企业事业单位工作人员的，由", "原单位", "发给截至离职当月的全部工资、奖金及各种补贴", .routine⟩
theorem rule_968c326561c4_43 (e : Evidence) :
    completed check_968c326561c4_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_968c326561c4_43.scope = .yes ∧
    e.identity check_968c326561c4_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_968c326561c4_43.office check_968c326561c4_43.task = .yes ∧
    e.recorded check_968c326561c4_43.office check_968c326561c4_43.task = .yes ∧ routeCheck check_968c326561c4_43.route e = .yes :=
  completed_iff check_968c326561c4_43 e
example : tests check_968c326561c4_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第二十一条（节选）　省人民政府对具有旅游资源优势的民族自治地方、革命老区、集中连片贫困地区、库区以及旅游资源丰富的县、镇、传统村落的建设，给予资金和政策扶持。
指定主体实际经办的核对
-/
def check_f1ee77ccddae_21 : Rule :=
  ⟨"省人民政府", "省人民政府", "对具有旅游资源优势的民族自治地方、革命老区、集中连片贫困地区、库区以及旅游资源丰富的县、镇、传统村落的建设，给予资金和政策扶持", .routine⟩
theorem rule_f1ee77ccddae_21 (e : Evidence) :
    completed check_f1ee77ccddae_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_f1ee77ccddae_21.scope = .yes ∧
    e.identity check_f1ee77ccddae_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f1ee77ccddae_21.office check_f1ee77ccddae_21.task = .yes ∧
    e.recorded check_f1ee77ccddae_21.office check_f1ee77ccddae_21.task = .yes ∧ routeCheck check_f1ee77ccddae_21.route e = .yes :=
  completed_iff check_f1ee77ccddae_21 e
example : tests check_f1ee77ccddae_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第三条（节选）　长江、汉江干堤及其重要支堤的禁脚林地、城市规划区内的城市绿地和风景林地等，分别由水利、建设部门按其职责进行管理。
指定主体实际经办的核对
-/
def check_c5379a1fe1a7_3 : Rule :=
  ⟨"长江、汉江干堤及其重要支堤的禁脚林地、城市规划区内的城市绿地和风景林地等，分别由", "水利、建设部门", "按其职责进行管理", .routine⟩
theorem rule_c5379a1fe1a7_3 (e : Evidence) :
    completed check_c5379a1fe1a7_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_c5379a1fe1a7_3.scope = .yes ∧
    e.identity check_c5379a1fe1a7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c5379a1fe1a7_3.office check_c5379a1fe1a7_3.task = .yes ∧
    e.recorded check_c5379a1fe1a7_3.office check_c5379a1fe1a7_3.task = .yes ∧ routeCheck check_c5379a1fe1a7_3.route e = .yes :=
  completed_iff check_c5379a1fe1a7_3 e
example : tests check_c5379a1fe1a7_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第四十一条（节选）　县级人民政府根据流动人口服务管理的实际需要，按照省有关规定，聘用流动人口协管员，实时采集信息、代办综合服务，协助有关部门开展流动人口服务管理工作。
指定主体实际经办的核对
-/
def check_176346ce7c47_41 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "根据流动人口服务管理的实际需要，按照省有关规定，聘用流动人口协管员，实时采集信息、代办综合服务，协助有关部门开展流动人口服务管理工作", .routine⟩
theorem rule_176346ce7c47_41 (e : Evidence) :
    completed check_176346ce7c47_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_176346ce7c47_41.scope = .yes ∧
    e.identity check_176346ce7c47_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_176346ce7c47_41.office check_176346ce7c47_41.task = .yes ∧
    e.recorded check_176346ce7c47_41.office check_176346ce7c47_41.task = .yes ∧ routeCheck check_176346ce7c47_41.route e = .yes :=
  completed_iff check_176346ce7c47_41 e
example : tests check_176346ce7c47_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第四十九条（节选）　居住证管理办法由省人民政府另行制定。
指定主体实际经办的核对
-/
def check_176346ce7c47_49 : Rule :=
  ⟨"居住证管理办法由", "省人民政府", "另行制定", .routine⟩
theorem rule_176346ce7c47_49 (e : Evidence) :
    completed check_176346ce7c47_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_176346ce7c47_49.scope = .yes ∧
    e.identity check_176346ce7c47_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_176346ce7c47_49.office check_176346ce7c47_49.task = .yes ∧
    e.recorded check_176346ce7c47_49.office check_176346ce7c47_49.task = .yes ∧ routeCheck check_176346ce7c47_49.route e = .yes :=
  completed_iff check_176346ce7c47_49 e
example : tests check_176346ce7c47_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第四条（节选）　爱国卫生工作实行政府组织、属地管理、单位负责、全民参与、科学治理、社会监督的原则。
指定主体实际经办的核对
-/
def check_9b9720f8ac2b_4 : Rule :=
  ⟨"爱国卫生工作实行政府组织、属地管理、单位", "爱国卫生工作实行政府组织、属地管理、单位", "负责、全民参与、科学治理、社会监督的原则", .routine⟩
theorem rule_9b9720f8ac2b_4 (e : Evidence) :
    completed check_9b9720f8ac2b_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_9b9720f8ac2b_4.scope = .yes ∧
    e.identity check_9b9720f8ac2b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9b9720f8ac2b_4.office check_9b9720f8ac2b_4.task = .yes ∧
    e.recorded check_9b9720f8ac2b_4.office check_9b9720f8ac2b_4.task = .yes ∧ routeCheck check_9b9720f8ac2b_4.route e = .yes :=
  completed_iff check_9b9720f8ac2b_4 e
example : tests check_9b9720f8ac2b_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第七条（节选）　专门教育指导委员会负责研究确定专门学校教学、管理等相关工作，组织开展专门学校学生入学、转回普通学校就读等事项的评估。
指定主体实际经办的核对
-/
def check_cfc90dae5a2f_7 : Rule :=
  ⟨"专门教育指导委员会", "专门教育指导委员会", "负责研究确定专门学校教学、管理等相关工作，组织开展专门学校学生入学、转回普通学校就读等事项的评估", .routine⟩
theorem rule_cfc90dae5a2f_7 (e : Evidence) :
    completed check_cfc90dae5a2f_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_cfc90dae5a2f_7.scope = .yes ∧
    e.identity check_cfc90dae5a2f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cfc90dae5a2f_7.office check_cfc90dae5a2f_7.task = .yes ∧
    e.recorded check_cfc90dae5a2f_7.office check_cfc90dae5a2f_7.task = .yes ∧ routeCheck check_cfc90dae5a2f_7.route e = .yes :=
  completed_iff check_cfc90dae5a2f_7 e
example : tests check_cfc90dae5a2f_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

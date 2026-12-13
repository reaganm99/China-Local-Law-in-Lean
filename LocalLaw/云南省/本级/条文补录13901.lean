import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第十七条（节选）　人事行政部门对各系统、各行业和无主管部门的企业、事业单位实施继续教育情况进行评估和监督。
指定主体实际经办的核对
-/
def check_8d91c83b2b61_17 : Rule :=
  ⟨"人事行政部门", "人事行政部门", "对各系统、各行业和无主管部门的企业、事业单位实施继续教育情况进行评估和监督", .routine⟩
theorem rule_8d91c83b2b61_17 (e : Evidence) :
    completed check_8d91c83b2b61_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d91c83b2b61_17.scope = .yes ∧
    e.identity check_8d91c83b2b61_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d91c83b2b61_17.office check_8d91c83b2b61_17.task = .yes ∧
    e.recorded check_8d91c83b2b61_17.office check_8d91c83b2b61_17.task = .yes ∧ routeCheck check_8d91c83b2b61_17.route e = .yes :=
  completed_iff check_8d91c83b2b61_17 e
example : tests check_8d91c83b2b61_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第二十六条（节选）　省人民政府管理专利工作的部门依法处理、调解和查处本行政区域内有重大影响的、涉外的专利纠纷和假冒专利行为。
指定主体实际经办的核对
-/
def check_8db0bf5a8a17_26 : Rule :=
  ⟨"省人民政府", "省人民政府", "管理专利工作的部门依法处理、调解和查处本行政区域内有重大影响的、涉外的专利纠纷和假冒专利行为", .routine⟩
theorem rule_8db0bf5a8a17_26 (e : Evidence) :
    completed check_8db0bf5a8a17_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_8db0bf5a8a17_26.scope = .yes ∧
    e.identity check_8db0bf5a8a17_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8db0bf5a8a17_26.office check_8db0bf5a8a17_26.task = .yes ∧
    e.recorded check_8db0bf5a8a17_26.office check_8db0bf5a8a17_26.task = .yes ∧ routeCheck check_8db0bf5a8a17_26.route e = .yes :=
  completed_iff check_8db0bf5a8a17_26 e
example : tests check_8db0bf5a8a17_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第七条（节选）　所需经费不足部分由丽江市人民政府给予补助。
指定主体实际经办的核对
-/
def check_94c6a4fb732b_7 : Rule :=
  ⟨"所需经费不足部分由", "丽江市人民政府", "给予补助", .routine⟩
theorem rule_94c6a4fb732b_7 (e : Evidence) :
    completed check_94c6a4fb732b_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_94c6a4fb732b_7.scope = .yes ∧
    e.identity check_94c6a4fb732b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_94c6a4fb732b_7.office check_94c6a4fb732b_7.task = .yes ∧
    e.recorded check_94c6a4fb732b_7.office check_94c6a4fb732b_7.task = .yes ∧ routeCheck check_94c6a4fb732b_7.route e = .yes :=
  completed_iff check_94c6a4fb732b_7 e
example : tests check_94c6a4fb732b_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第十一条（节选）　乡、民族乡、镇的人民代表大会主席团设立办公室，并配备相应的工作人员。
指定主体实际经办的核对
-/
def check_d5ca48b12460_11 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会主席团", "乡、民族乡、镇的人民代表大会主席团", "设立办公室，并配备相应的工作人员", .routine⟩
theorem rule_d5ca48b12460_11 (e : Evidence) :
    completed check_d5ca48b12460_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_d5ca48b12460_11.scope = .yes ∧
    e.identity check_d5ca48b12460_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d5ca48b12460_11.office check_d5ca48b12460_11.task = .yes ∧
    e.recorded check_d5ca48b12460_11.office check_d5ca48b12460_11.task = .yes ∧ routeCheck check_d5ca48b12460_11.route e = .yes :=
  completed_iff check_d5ca48b12460_11 e
example : tests check_d5ca48b12460_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第十二条（节选）　省人民代表大会专门委员会、常务委员会工作委员会依法行使审议、研究地方性法规案的职权。
指定主体实际经办的核对
-/
def check_97c3cc85b930_12 : Rule :=
  ⟨"省人民代表大会专门委员会、常务委员会工作委员会", "省人民代表大会专门委员会、常务委员会工作委员会", "依法行使审议、研究地方性法规案的职权", .routine⟩
theorem rule_97c3cc85b930_12 (e : Evidence) :
    completed check_97c3cc85b930_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_97c3cc85b930_12.scope = .yes ∧
    e.identity check_97c3cc85b930_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97c3cc85b930_12.office check_97c3cc85b930_12.task = .yes ∧
    e.recorded check_97c3cc85b930_12.office check_97c3cc85b930_12.task = .yes ∧ routeCheck check_97c3cc85b930_12.route e = .yes :=
  completed_iff check_97c3cc85b930_12 e
example : tests check_97c3cc85b930_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六十八条（节选）　法制工作委员会编制本省地方立法技术规范。
指定主体实际经办的核对
-/
def check_97c3cc85b930_68 : Rule :=
  ⟨"法制工作委员会", "法制工作委员会", "编制本省地方立法技术规范", .routine⟩
theorem rule_97c3cc85b930_68 (e : Evidence) :
    completed check_97c3cc85b930_68 e = true ↔ e.sameMatter = true ∧ e.conditions check_97c3cc85b930_68.scope = .yes ∧
    e.identity check_97c3cc85b930_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97c3cc85b930_68.office check_97c3cc85b930_68.task = .yes ∧
    e.recorded check_97c3cc85b930_68.office check_97c3cc85b930_68.task = .yes ∧ routeCheck check_97c3cc85b930_68.route e = .yes :=
  completed_iff check_97c3cc85b930_68 e
example : tests check_97c3cc85b930_68 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第四条（节选）　省人大常委会承担任免工作的机构负责有关任免事项的具体工作。
指定主体实际经办的核对
-/
def check_07c036b9f43e_4 : Rule :=
  ⟨"省人大常委会", "省人大常委会", "承担任免工作的机构负责有关任免事项的具体工作", .routine⟩
theorem rule_07c036b9f43e_4 (e : Evidence) :
    completed check_07c036b9f43e_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_07c036b9f43e_4.scope = .yes ∧
    e.identity check_07c036b9f43e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07c036b9f43e_4.office check_07c036b9f43e_4.task = .yes ∧
    e.recorded check_07c036b9f43e_4.office check_07c036b9f43e_4.task = .yes ∧ routeCheck check_07c036b9f43e_4.route e = .yes :=
  completed_iff check_07c036b9f43e_4 e
example : tests check_07c036b9f43e_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_3160e2171dd0_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_3160e2171dd0_4 (e : Evidence) :
    completed check_3160e2171dd0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_3160e2171dd0_4.scope = .yes ∧
    e.identity check_3160e2171dd0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3160e2171dd0_4.office check_3160e2171dd0_4.task = .yes ∧
    e.recorded check_3160e2171dd0_4.office check_3160e2171dd0_4.task = .yes ∧ routeCheck check_3160e2171dd0_4.route e = .yes :=
  completed_iff check_3160e2171dd0_4 e
example : tests check_3160e2171dd0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十一条（节选）　省人民代表大会设立大会秘书处。
指定主体实际经办的核对
-/
def check_b8a7c30951b7_21 : Rule :=
  ⟨"省人民代表大会", "省人民代表大会", "设立大会秘书处", .routine⟩
theorem rule_b8a7c30951b7_21 (e : Evidence) :
    completed check_b8a7c30951b7_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_b8a7c30951b7_21.scope = .yes ∧
    e.identity check_b8a7c30951b7_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b8a7c30951b7_21.office check_b8a7c30951b7_21.task = .yes ∧
    e.recorded check_b8a7c30951b7_21.office check_b8a7c30951b7_21.task = .yes ∧ routeCheck check_b8a7c30951b7_21.route e = .yes :=
  completed_iff check_b8a7c30951b7_21 e
example : tests check_b8a7c30951b7_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第七条（节选）　企业代表组织对企业开展工资集体协商进行督促、帮助和指导。
指定主体实际经办的核对
-/
def check_0cffaca70271_7 : Rule :=
  ⟨"企业代表组织", "企业代表组织", "对企业开展工资集体协商进行督促、帮助和指导", .routine⟩
theorem rule_0cffaca70271_7 (e : Evidence) :
    completed check_0cffaca70271_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cffaca70271_7.scope = .yes ∧
    e.identity check_0cffaca70271_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cffaca70271_7.office check_0cffaca70271_7.task = .yes ∧
    e.recorded check_0cffaca70271_7.office check_0cffaca70271_7.task = .yes ∧ routeCheck check_0cffaca70271_7.route e = .yes :=
  completed_iff check_0cffaca70271_7 e
example : tests check_0cffaca70271_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第十二条（节选）　发挥中小投资者服务机构在持股行权、纠纷调解等方面的职能作用，提升中小投资者维护合法权益的便利度。
指定主体实际经办的核对
-/
def check_dbcf27b4b922_12 : Rule :=
  ⟨"发挥中小投资者服务机构", "发挥中小投资者服务机构", "在持股行权、纠纷调解等方面的职能作用，提升中小投资者维护合法权益的便利度", .routine⟩
theorem rule_dbcf27b4b922_12 (e : Evidence) :
    completed check_dbcf27b4b922_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_dbcf27b4b922_12.scope = .yes ∧
    e.identity check_dbcf27b4b922_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dbcf27b4b922_12.office check_dbcf27b4b922_12.task = .yes ∧
    e.recorded check_dbcf27b4b922_12.office check_dbcf27b4b922_12.task = .yes ∧ routeCheck check_dbcf27b4b922_12.route e = .yes :=
  completed_iff check_dbcf27b4b922_12 e
example : tests check_dbcf27b4b922_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第四十八条（节选）　省设科技进步特殊贡献奖，其奖金由省财政和受益地区财政共同承担。
指定主体共同办理的核对
-/
def check_7a5747c9611a_48 : Rule :=
  ⟨"省设科技进步特殊贡献奖，其奖金由", "省财政和受益地区财政", "共同承担", .coordination⟩
theorem rule_7a5747c9611a_48 (e : Evidence) :
    completed check_7a5747c9611a_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_7a5747c9611a_48.scope = .yes ∧
    e.identity check_7a5747c9611a_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7a5747c9611a_48.office check_7a5747c9611a_48.task = .yes ∧
    e.recorded check_7a5747c9611a_48.office check_7a5747c9611a_48.task = .yes ∧ routeCheck check_7a5747c9611a_48.route e = .yes :=
  completed_iff check_7a5747c9611a_48 e
example : tests check_7a5747c9611a_48 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第五条（节选）　省人民政府根据国家基本公共文化服务指导标准和本省经济社会发展水平，结合财政能力和文化特色，制定公布、适时调整省基本公共文化服务实施标准并组织实施。
指定主体实际经办的核对
-/
def check_e2cb45fe740c_5 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据国家基本公共文化服务指导标准和本省经济社会发展水平，结合财政能力和文化特色，制定公布、适时调整省基本公共文化服务实施标准并组织实施", .routine⟩
theorem rule_e2cb45fe740c_5 (e : Evidence) :
    completed check_e2cb45fe740c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e2cb45fe740c_5.scope = .yes ∧
    e.identity check_e2cb45fe740c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e2cb45fe740c_5.office check_e2cb45fe740c_5.task = .yes ∧
    e.recorded check_e2cb45fe740c_5.office check_e2cb45fe740c_5.task = .yes ∧ routeCheck check_e2cb45fe740c_5.route e = .yes :=
  completed_iff check_e2cb45fe740c_5 e
example : tests check_e2cb45fe740c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第四条（节选）　各级人民政府对本行政区域内的农业环境质量负责，把农业环境保护的目标和措施纳入国民经济和社会发展长远规划和年度计划，建立健全农业环境保护机构，将农业环境保护所需经费列入同级财政预算，并逐年增加对农业环境保护的投入。
指定主体实际经办的核对
-/
def check_5daa6db1bd0f_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对本行政区域内的农业环境质量负责，把农业环境保护的目标和措施纳入国民经济和社会发展长远规划和年度计划，建立健全农业环境保护机构，将农业环境保护所需经费列入同级财政预算，并逐年增加对农业环境保护的投入", .routine⟩
theorem rule_5daa6db1bd0f_4 (e : Evidence) :
    completed check_5daa6db1bd0f_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_5daa6db1bd0f_4.scope = .yes ∧
    e.identity check_5daa6db1bd0f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5daa6db1bd0f_4.office check_5daa6db1bd0f_4.task = .yes ∧
    e.recorded check_5daa6db1bd0f_4.office check_5daa6db1bd0f_4.task = .yes ∧ routeCheck check_5daa6db1bd0f_4.route e = .yes :=
  completed_iff check_5daa6db1bd0f_4 e
example : tests check_5daa6db1bd0f_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第五条（节选）　县（市、区）人民政府交通运输主管部门承担本行政区域内农村公路工作，并指导乡（镇）人民政府做好农村公路工作。
指定主体实际经办的核对
-/
def check_d68e3d3cfcfe_5 : Rule :=
  ⟨"县（市、区）人民政府交通运输主管部门", "县（市、区）人民政府交通运输主管部门", "承担本行政区域内农村公路工作，并指导乡（镇）人民政府做好农村公路工作", .routine⟩
theorem rule_d68e3d3cfcfe_5 (e : Evidence) :
    completed check_d68e3d3cfcfe_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d68e3d3cfcfe_5.scope = .yes ∧
    e.identity check_d68e3d3cfcfe_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d68e3d3cfcfe_5.office check_d68e3d3cfcfe_5.task = .yes ∧
    e.recorded check_d68e3d3cfcfe_5.office check_d68e3d3cfcfe_5.task = .yes ∧ routeCheck check_d68e3d3cfcfe_5.route e = .yes :=
  completed_iff check_d68e3d3cfcfe_5 e
example : tests check_d68e3d3cfcfe_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第十五条（节选）　经省教育行政部门审定或者组织审定的中、小学教材以及教学用书目录以内的教辅读物，由省新闻出版行政部门依据出版社业务范围以及印刷企业的资质，确定出版、印刷单位。
指定主体实际经办的核对
-/
def check_2599469c35d0_15 : Rule :=
  ⟨"经省教育行政部门审定或者组织审定的中、小学教材以及教学用书目录以内的教辅读物，由", "省新闻出版行政部门", "依据出版社业务范围以及印刷企业的资质，确定出版、印刷单位", .routine⟩
theorem rule_2599469c35d0_15 (e : Evidence) :
    completed check_2599469c35d0_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_2599469c35d0_15.scope = .yes ∧
    e.identity check_2599469c35d0_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2599469c35d0_15.office check_2599469c35d0_15.task = .yes ∧
    e.recorded check_2599469c35d0_15.office check_2599469c35d0_15.task = .yes ∧ routeCheck check_2599469c35d0_15.route e = .yes :=
  completed_iff check_2599469c35d0_15 e
example : tests check_2599469c35d0_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第四条（节选）　省人民政府人力资源社会保障行政部门主管全省劳动监察工作。
指定主体实际经办的核对
-/
def check_3721f41a2614_4 : Rule :=
  ⟨"省人民政府人力资源社会保障行政部门", "省人民政府人力资源社会保障行政部门", "主管全省劳动监察工作", .routine⟩
theorem rule_3721f41a2614_4 (e : Evidence) :
    completed check_3721f41a2614_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_3721f41a2614_4.scope = .yes ∧
    e.identity check_3721f41a2614_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3721f41a2614_4.office check_3721f41a2614_4.task = .yes ∧
    e.recorded check_3721f41a2614_4.office check_3721f41a2614_4.task = .yes ∧ routeCheck check_3721f41a2614_4.route e = .yes :=
  completed_iff check_3721f41a2614_4 e
example : tests check_3721f41a2614_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第十五条（节选）　县乡两级人大代表名额，由县乡两级选举委员会根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各乡（镇）或者各村（居）民委员会（社区）、各民族、各方面都有适当数量代表的要求进行分配。
指定主体实际经办的核对
-/
def check_dbd3652ddcc7_15 : Rule :=
  ⟨"县乡两级人大代表名额，由", "县乡两级选举委员会", "根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各乡（镇）或者各村（居）民委员会（社区）、各民族、各方面都有适当数量代表的要求进行分配", .routine⟩
theorem rule_dbd3652ddcc7_15 (e : Evidence) :
    completed check_dbd3652ddcc7_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_dbd3652ddcc7_15.scope = .yes ∧
    e.identity check_dbd3652ddcc7_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dbd3652ddcc7_15.office check_dbd3652ddcc7_15.task = .yes ∧
    e.recorded check_dbd3652ddcc7_15.office check_dbd3652ddcc7_15.task = .yes ∧ routeCheck check_dbd3652ddcc7_15.route e = .yes :=
  completed_iff check_dbd3652ddcc7_15 e
example : tests check_dbd3652ddcc7_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第五十六条（节选）　表决罢免代表要求的日期、主持选区罢免代表工作的负责人员，分别由县级人大常委会主任会议和乡级人大主席团根据具体情况确定。
指定主体实际经办的核对
-/
def check_dbd3652ddcc7_56 : Rule :=
  ⟨"表决罢免代表要求的日期、主持选区罢免代表工作的负责人员，分别由", "县级人大常委会主任会议和乡级人大主席团", "根据具体情况确定", .routine⟩
theorem rule_dbd3652ddcc7_56 (e : Evidence) :
    completed check_dbd3652ddcc7_56 e = true ↔ e.sameMatter = true ∧ e.conditions check_dbd3652ddcc7_56.scope = .yes ∧
    e.identity check_dbd3652ddcc7_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dbd3652ddcc7_56.office check_dbd3652ddcc7_56.task = .yes ∧
    e.recorded check_dbd3652ddcc7_56.office check_dbd3652ddcc7_56.task = .yes ∧ routeCheck check_dbd3652ddcc7_56.route e = .yes :=
  completed_iff check_dbd3652ddcc7_56 e
example : tests check_dbd3652ddcc7_56 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第十九条（节选）　省人民政府统计部门会同省人民政府经济合作管理部门和商务部门共同做好外来投资统计工作，建立健全外来投资的统计制度和评价办法。
指定主体共同办理的核对
-/
def check_29ddc9b31494_19 : Rule :=
  ⟨"省人民政府统计部门", "省人民政府统计部门", "会同省人民政府经济合作管理部门和商务部门共同做好外来投资统计工作，建立健全外来投资的统计制度和评价办法", .coordination⟩
theorem rule_29ddc9b31494_19 (e : Evidence) :
    completed check_29ddc9b31494_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_29ddc9b31494_19.scope = .yes ∧
    e.identity check_29ddc9b31494_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_29ddc9b31494_19.office check_29ddc9b31494_19.task = .yes ∧
    e.recorded check_29ddc9b31494_19.office check_29ddc9b31494_19.task = .yes ∧ routeCheck check_29ddc9b31494_19.route e = .yes :=
  completed_iff check_29ddc9b31494_19 e
example : tests check_29ddc9b31494_19 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第十二条（节选）　省、州（市）人民政府生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息。
指定主体实际经办的核对
-/
def check_7174976d2d29_12 : Rule :=
  ⟨"省、州（市）人民政府生态环境主管部门", "省、州（市）人民政府生态环境主管部门", "负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息", .routine⟩
theorem rule_7174976d2d29_12 (e : Evidence) :
    completed check_7174976d2d29_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_7174976d2d29_12.scope = .yes ∧
    e.identity check_7174976d2d29_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7174976d2d29_12.office check_7174976d2d29_12.task = .yes ∧
    e.recorded check_7174976d2d29_12.office check_7174976d2d29_12.task = .yes ∧ routeCheck check_7174976d2d29_12.route e = .yes :=
  completed_iff check_7174976d2d29_12 e
example : tests check_7174976d2d29_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第十九条（节选）　价格主管部门会同教育、财政部门根据城乡经济社会发展水平，制定公办学前教育机构收费标准。
指定主体共同办理的核对
-/
def check_f8a63c1ff232_19 : Rule :=
  ⟨"价格主管部门", "价格主管部门", "会同教育、财政部门根据城乡经济社会发展水平，制定公办学前教育机构收费标准", .coordination⟩
theorem rule_f8a63c1ff232_19 (e : Evidence) :
    completed check_f8a63c1ff232_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_f8a63c1ff232_19.scope = .yes ∧
    e.identity check_f8a63c1ff232_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f8a63c1ff232_19.office check_f8a63c1ff232_19.task = .yes ∧
    e.recorded check_f8a63c1ff232_19.office check_f8a63c1ff232_19.task = .yes ∧ routeCheck check_f8a63c1ff232_19.route e = .yes :=
  completed_iff check_f8a63c1ff232_19 e
example : tests check_f8a63c1ff232_19 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第五条（节选）　其他负责人对职责范围内的安全生产工作负责。
指定主体实际经办的核对
-/
def check_2f23ad7f1a9c_5 : Rule :=
  ⟨"其他负责人", "其他负责人", "对职责范围内的安全生产工作负责", .routine⟩
theorem rule_2f23ad7f1a9c_5 (e : Evidence) :
    completed check_2f23ad7f1a9c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f23ad7f1a9c_5.scope = .yes ∧
    e.identity check_2f23ad7f1a9c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f23ad7f1a9c_5.office check_2f23ad7f1a9c_5.task = .yes ∧
    e.recorded check_2f23ad7f1a9c_5.office check_2f23ad7f1a9c_5.task = .yes ∧ routeCheck check_2f23ad7f1a9c_5.route e = .yes :=
  completed_iff check_2f23ad7f1a9c_5 e
example : tests check_2f23ad7f1a9c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第二十四条（节选）　常务委员会根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《云南省预算审查监督条例》、云南省人民代表大会常务委员会的有关决定，确定对决算草案和预算执行情况报告的重点审查内容，按照有关时间要求开展监督工作。
指定主体实际经办的核对
-/
def check_3bc990566fe4_24 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《云南省预算审查监督条例》、云南省人民代表大会常务委员会的有关决定，确定对决算草案和预算执行情况报告的重点审查内容，按照有关时间要求开展监督工作", .routine⟩
theorem rule_3bc990566fe4_24 (e : Evidence) :
    completed check_3bc990566fe4_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_3bc990566fe4_24.scope = .yes ∧
    e.identity check_3bc990566fe4_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3bc990566fe4_24.office check_3bc990566fe4_24.task = .yes ∧
    e.recorded check_3bc990566fe4_24.office check_3bc990566fe4_24.task = .yes ∧ routeCheck check_3bc990566fe4_24.route e = .yes :=
  completed_iff check_3bc990566fe4_24 e
example : tests check_3bc990566fe4_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第七十二条（节选）　有关委员会和常务委员会办事机构按照规定的职责和程序，承担监督公开的具体工作。
指定主体实际经办的核对
-/
def check_3bc990566fe4_72 : Rule :=
  ⟨"有关委员会和常务委员会办事机构", "有关委员会和常务委员会办事机构", "按照规定的职责和程序，承担监督公开的具体工作", .routine⟩
theorem rule_3bc990566fe4_72 (e : Evidence) :
    completed check_3bc990566fe4_72 e = true ↔ e.sameMatter = true ∧ e.conditions check_3bc990566fe4_72.scope = .yes ∧
    e.identity check_3bc990566fe4_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3bc990566fe4_72.office check_3bc990566fe4_72.task = .yes ∧
    e.recorded check_3bc990566fe4_72.office check_3bc990566fe4_72.task = .yes ∧ routeCheck check_3bc990566fe4_72.route e = .yes :=
  completed_iff check_3bc990566fe4_72 e
example : tests check_3bc990566fe4_72 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第八条（节选）　居民小组的划分和小组长的工作职责由居民委员会确定。
指定主体实际经办的核对
-/
def check_ec663dc1983d_8 : Rule :=
  ⟨"居民小组的划分和小组长的工作职责由", "居民委员会", "确定", .routine⟩
theorem rule_ec663dc1983d_8 (e : Evidence) :
    completed check_ec663dc1983d_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_ec663dc1983d_8.scope = .yes ∧
    e.identity check_ec663dc1983d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ec663dc1983d_8.office check_ec663dc1983d_8.task = .yes ∧
    e.recorded check_ec663dc1983d_8.office check_ec663dc1983d_8.task = .yes ∧ routeCheck check_ec663dc1983d_8.route e = .yes :=
  completed_iff check_ec663dc1983d_8 e
example : tests check_ec663dc1983d_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第十一条（节选）　民族自治地方执行国家调整工资、津贴等政策增加的财政支出，由上级财政给予补助。
指定主体实际经办的核对
-/
def check_f6470282491c_11 : Rule :=
  ⟨"民族自治地方执行国家调整工资、津贴等政策增加的财政支出，由", "上级财政", "给予补助", .routine⟩
theorem rule_f6470282491c_11 (e : Evidence) :
    completed check_f6470282491c_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_f6470282491c_11.scope = .yes ∧
    e.identity check_f6470282491c_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f6470282491c_11.office check_f6470282491c_11.task = .yes ∧
    e.recorded check_f6470282491c_11.office check_f6470282491c_11.task = .yes ∧ routeCheck check_f6470282491c_11.route e = .yes :=
  completed_iff check_f6470282491c_11 e
example : tests check_f6470282491c_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处依法做好辖区内家庭教育促进相关工作。
指定主体实际经办的核对
-/
def check_d0a85bb772f3_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "依法做好辖区内家庭教育促进相关工作", .routine⟩
theorem rule_d0a85bb772f3_6 (e : Evidence) :
    completed check_d0a85bb772f3_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d0a85bb772f3_6.scope = .yes ∧
    e.identity check_d0a85bb772f3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d0a85bb772f3_6.office check_d0a85bb772f3_6.task = .yes ∧
    e.recorded check_d0a85bb772f3_6.office check_d0a85bb772f3_6.task = .yes ∧ routeCheck check_d0a85bb772f3_6.route e = .yes :=
  completed_iff check_d0a85bb772f3_6 e
example : tests check_d0a85bb772f3_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第六条（节选）　中国共产党在农村的基层组织依法领导和支持村民委员会进行换届选举，保障选举工作顺利进行。
指定主体实际经办的核对
-/
def check_b17795a7fa49_6 : Rule :=
  ⟨"中国共产党在农村的基层组织", "中国共产党在农村的基层组织", "依法领导和支持村民委员会进行换届选举，保障选举工作顺利进行", .routine⟩
theorem rule_b17795a7fa49_6 (e : Evidence) :
    completed check_b17795a7fa49_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b17795a7fa49_6.scope = .yes ∧
    e.identity check_b17795a7fa49_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b17795a7fa49_6.office check_b17795a7fa49_6.task = .yes ∧
    e.recorded check_b17795a7fa49_6.office check_b17795a7fa49_6.task = .yes ∧ routeCheck check_b17795a7fa49_6.route e = .yes :=
  completed_iff check_b17795a7fa49_6 e
example : tests check_b17795a7fa49_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第六十二条（节选）　玉溪市、通海县人民政府建立联合执法协作机制。
指定主体实际经办的核对
-/
def check_3987c82b6028_62 : Rule :=
  ⟨"玉溪市、通海县人民政府", "玉溪市、通海县人民政府", "建立联合执法协作机制", .routine⟩
theorem rule_3987c82b6028_62 (e : Evidence) :
    completed check_3987c82b6028_62 e = true ↔ e.sameMatter = true ∧ e.conditions check_3987c82b6028_62.scope = .yes ∧
    e.identity check_3987c82b6028_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3987c82b6028_62.office check_3987c82b6028_62.task = .yes ∧
    e.recorded check_3987c82b6028_62.office check_3987c82b6028_62.task = .yes ∧ routeCheck check_3987c82b6028_62.route e = .yes :=
  completed_iff check_3987c82b6028_62 e
example : tests check_3987c82b6028_62 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第十七条（节选）　民办学校在水电气供给价格、建设规费减免等方面与公办学校享受同等待遇。
指定主体实际经办的核对
-/
def check_3235798723b2_17 : Rule :=
  ⟨"民办学校", "民办学校", "在水电气供给价格、建设规费减免等方面与公办学校享受同等待遇", .routine⟩
theorem rule_3235798723b2_17 (e : Evidence) :
    completed check_3235798723b2_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_3235798723b2_17.scope = .yes ∧
    e.identity check_3235798723b2_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3235798723b2_17.office check_3235798723b2_17.task = .yes ∧
    e.recorded check_3235798723b2_17.office check_3235798723b2_17.task = .yes ∧ routeCheck check_3235798723b2_17.route e = .yes :=
  completed_iff check_3235798723b2_17 e
example : tests check_3235798723b2_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处负责辖区内的矛盾纠纷化解工作，健全矛盾纠纷源头发现和预防化解机制，组织协调辖区内相关单位、基层群众性自治组织、调解组织和个人等，开展矛盾纠纷预防、排查和化解工作。
指定主体实际经办的核对
-/
def check_107e7062defb_11 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "负责辖区内的矛盾纠纷化解工作，健全矛盾纠纷源头发现和预防化解机制，组织协调辖区内相关单位、基层群众性自治组织、调解组织和个人等，开展矛盾纠纷预防、排查和化解工作", .routine⟩
theorem rule_107e7062defb_11 (e : Evidence) :
    completed check_107e7062defb_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_107e7062defb_11.scope = .yes ∧
    e.identity check_107e7062defb_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_107e7062defb_11.office check_107e7062defb_11.task = .yes ∧
    e.recorded check_107e7062defb_11.office check_107e7062defb_11.task = .yes ∧ routeCheck check_107e7062defb_11.route e = .yes :=
  completed_iff check_107e7062defb_11 e
example : tests check_107e7062defb_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二十条（节选）　乡（镇）人民政府、街道办事处、村（居）民委员会依法设立的人民调解委员会调解民间纠纷，健全调解工作制度，及时、就地化解矛盾纠纷。
指定主体实际经办的核对
-/
def check_107e7062defb_20 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、村（居）民委员会", "乡（镇）人民政府、街道办事处、村（居）民委员会", "依法设立的人民调解委员会调解民间纠纷，健全调解工作制度，及时、就地化解矛盾纠纷", .routine⟩
theorem rule_107e7062defb_20 (e : Evidence) :
    completed check_107e7062defb_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_107e7062defb_20.scope = .yes ∧
    e.identity check_107e7062defb_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_107e7062defb_20.office check_107e7062defb_20.task = .yes ∧
    e.recorded check_107e7062defb_20.office check_107e7062defb_20.task = .yes ∧ routeCheck check_107e7062defb_20.route e = .yes :=
  completed_iff check_107e7062defb_20 e
example : tests check_107e7062defb_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第十一条（节选）　法人和非法人组织公共信用信息的归集以统一社会信用代码作为关联匹配的唯一标识。
指定主体实际经办的核对
-/
def check_646339c1cae0_11 : Rule :=
  ⟨"法人和非法人", "法人和非法人", "组织公共信用信息的归集以统一社会信用代码作为关联匹配的唯一标识", .routine⟩
theorem rule_646339c1cae0_11 (e : Evidence) :
    completed check_646339c1cae0_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_646339c1cae0_11.scope = .yes ∧
    e.identity check_646339c1cae0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_646339c1cae0_11.office check_646339c1cae0_11.task = .yes ∧
    e.recorded check_646339c1cae0_11.office check_646339c1cae0_11.task = .yes ∧ routeCheck check_646339c1cae0_11.route e = .yes :=
  completed_iff check_646339c1cae0_11 e
example : tests check_646339c1cae0_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第六条（节选）　上级工会对企业、事业单位职工代表大会工作进行指导和帮助，支持职工代表大会依法行使职权，协助同级人民政府有关部门做好本条例执行情况的监督、检查。
指定主体实际经办的核对
-/
def check_70e25de10976_6 : Rule :=
  ⟨"上级工会", "上级工会", "对企业、事业单位职工代表大会工作进行指导和帮助，支持职工代表大会依法行使职权，协助同级人民政府有关部门做好本条例执行情况的监督、检查", .routine⟩
theorem rule_70e25de10976_6 (e : Evidence) :
    completed check_70e25de10976_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_70e25de10976_6.scope = .yes ∧
    e.identity check_70e25de10976_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_70e25de10976_6.office check_70e25de10976_6.task = .yes ∧
    e.recorded check_70e25de10976_6.office check_70e25de10976_6.task = .yes ∧ routeCheck check_70e25de10976_6.route e = .yes :=
  completed_iff check_70e25de10976_6 e
example : tests check_70e25de10976_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处按照职责，做好艾滋病防治工作。
指定主体实际经办的核对
-/
def check_e18947a3f914_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "按照职责，做好艾滋病防治工作", .routine⟩
theorem rule_e18947a3f914_5 (e : Evidence) :
    completed check_e18947a3f914_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e18947a3f914_5.scope = .yes ∧
    e.identity check_e18947a3f914_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e18947a3f914_5.office check_e18947a3f914_5.task = .yes ∧
    e.recorded check_e18947a3f914_5.office check_e18947a3f914_5.task = .yes ∧ routeCheck check_e18947a3f914_5.route e = .yes :=
  completed_iff check_e18947a3f914_5 e
example : tests check_e18947a3f914_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第十三条（节选）　拖拉机教练车的号牌由农业部门负责核发。
指定主体实际经办的核对
-/
def check_3448b42a8954_13 : Rule :=
  ⟨"拖拉机教练车的号牌由", "农业部门", "负责核发", .routine⟩
theorem rule_3448b42a8954_13 (e : Evidence) :
    completed check_3448b42a8954_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_3448b42a8954_13.scope = .yes ∧
    e.identity check_3448b42a8954_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3448b42a8954_13.office check_3448b42a8954_13.task = .yes ∧
    e.recorded check_3448b42a8954_13.office check_3448b42a8954_13.task = .yes ∧ routeCheck check_3448b42a8954_13.route e = .yes :=
  completed_iff check_3448b42a8954_13 e
example : tests check_3448b42a8954_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第九十九条（节选）　道路交通安全协管员的管理规定，由省人民政府制定。
指定主体实际经办的核对
-/
def check_3448b42a8954_99 : Rule :=
  ⟨"道路交通安全协管员的管理规定，由", "省人民政府", "制定", .routine⟩
theorem rule_3448b42a8954_99 (e : Evidence) :
    completed check_3448b42a8954_99 e = true ↔ e.sameMatter = true ∧ e.conditions check_3448b42a8954_99.scope = .yes ∧
    e.identity check_3448b42a8954_99.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3448b42a8954_99.office check_3448b42a8954_99.task = .yes ∧
    e.recorded check_3448b42a8954_99.office check_3448b42a8954_99.task = .yes ∧ routeCheck check_3448b42a8954_99.route e = .yes :=
  completed_iff check_3448b42a8954_99 e
example : tests check_3448b42a8954_99 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第五条（节选）　县（市、区）人大常委会对本级预算草案初步方案及上一年预算执行情况进行初步审查，提出初步审查意见。
指定主体实际经办的核对
-/
def check_e7cdf2e70fbc_5 : Rule :=
  ⟨"县（市、区）人大常委会", "县（市、区）人大常委会", "对本级预算草案初步方案及上一年预算执行情况进行初步审查，提出初步审查意见", .routine⟩
theorem rule_e7cdf2e70fbc_5 (e : Evidence) :
    completed check_e7cdf2e70fbc_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7cdf2e70fbc_5.scope = .yes ∧
    e.identity check_e7cdf2e70fbc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7cdf2e70fbc_5.office check_e7cdf2e70fbc_5.task = .yes ∧
    e.recorded check_e7cdf2e70fbc_5.office check_e7cdf2e70fbc_5.task = .yes ∧ routeCheck check_e7cdf2e70fbc_5.route e = .yes :=
  completed_iff check_e7cdf2e70fbc_5 e
example : tests check_e7cdf2e70fbc_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

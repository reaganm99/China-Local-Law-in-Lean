import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第三十七条（节选）　市、县（区）人民政府应当组织编制东圳库区突发环境事件应急预案，配备应急救援设施设备，建立专业应急救援队伍。
并列三项任务
-/
def check_e06f906e2bcf_37 : Rule := ⟨"市、县（区）人民政府", "组织编制东圳库区突发环境事件应急预案", "配备应急救援设施设备", ["建立专业应急救援队伍"]⟩
theorem rule_e06f906e2bcf_37 (x : Record) :
    review check_e06f906e2bcf_37 x = .missing ↔ gap check_e06f906e2bcf_37 x :=
  missing_iff check_e06f906e2bcf_37 x
example : tests check_e06f906e2bcf_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第二十五条（节选）　教育主管部门应当建立健全校舍维护管理、保障维护经费、监督检查等相关制度，督促学校履行对校舍进行检查、维护的主体责任。
并列两项任务
-/
def check_cd641ea89486_25 : Rule := ⟨"教育主管部门", "建立健全校舍维护管理、保障维护经费、监督检查等相关制度", "督促学校履行对校舍进行检查、维护的主体责任", []⟩
theorem rule_cd641ea89486_25 (x : Record) :
    review check_cd641ea89486_25 x = .missing ↔ gap check_cd641ea89486_25 x :=
  missing_iff check_cd641ea89486_25 x
example : tests check_cd641ea89486_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当完善立法机制，加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列三项任务
-/
def check_2653133ec44d_5 : Rule := ⟨"市人民代表大会及其常务委员会", "完善立法机制", "加强对地方立法工作的组织协调", ["发挥在地方立法工作中的主导作用"]⟩
theorem rule_2653133ec44d_5 (x : Record) :
    review check_2653133ec44d_5 x = .missing ↔ gap check_2653133ec44d_5 x :=
  missing_iff check_2653133ec44d_5 x
example : tests check_2653133ec44d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市分级诊疗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
原文节选
第十七条（节选）　市、县（区）人民政府应当深化公立医疗卫生机构薪酬制度改革，完善内部薪酬体系和分配办法，建立健全适应医疗卫生行业特点的薪酬制度。
并列三项任务
-/
def check_ead69f0e87cd_17 : Rule := ⟨"市、县（区）人民政府", "深化公立医疗卫生机构薪酬制度改革", "完善内部薪酬体系和分配办法", ["建立健全适应医疗卫生行业特点的薪酬制度"]⟩
theorem rule_ead69f0e87cd_17 (x : Record) :
    review check_ead69f0e87cd_17 x = .missing ↔ gap check_ead69f0e87cd_17 x :=
  missing_iff check_ead69f0e87cd_17 x
example : tests check_ead69f0e87cd_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二十八条（节选）　市、县（区）人民政府应当加强历史文化名城保护专业人才队伍培育，组织开展基层管理人员、修缮技艺传承人和工匠培训，支持、引导高等院校、职业学校开设相关课程培养专业技术人才。
并列三项任务
-/
def check_13d559671429_28 : Rule := ⟨"市、县（区）人民政府", "加强历史文化名城保护专业人才队伍培育", "组织开展基层管理人员、修缮技艺传承人和工匠培训", ["支持、引导高等院校、职业学校开设相关课程培养专业技术人才"]⟩
theorem rule_13d559671429_28 (x : Record) :
    review check_13d559671429_28 x = .missing ↔ gap check_13d559671429_28 x :=
  missing_iff check_13d559671429_28 x
example : tests check_13d559671429_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第二十七条（节选）　市园林绿化主管部门应当建立园林绿化信息系统，制定分级管理清单，明确临时占用园林绿地、砍伐移植树木、修剪树木等事项的管理层级。
并列三项任务
-/
def check_11ff289ebeb2_27 : Rule := ⟨"市园林绿化主管部门", "建立园林绿化信息系统", "制定分级管理清单", ["明确临时占用园林绿地、砍伐移植树木、修剪树木等事项的管理层级"]⟩
theorem rule_11ff289ebeb2_27 (x : Record) :
    review check_11ff289ebeb2_27 x = .missing ↔ gap check_11ff289ebeb2_27 x :=
  missing_iff check_11ff289ebeb2_27 x
example : tests check_11ff289ebeb2_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第二十一条（节选）　农业农村、林业、海洋与渔业主管部门应当维护绿心生物多样性和特有性，加强外来物种的监控和管理，保护绿心生态平衡。
并列三项任务
-/
def check_f705b891eeef_21 : Rule := ⟨"农业农村、林业、海洋与渔业主管部门", "维护绿心生物多样性和特有性", "加强外来物种的监控和管理", ["保护绿心生态平衡"]⟩
theorem rule_f705b891eeef_21 (x : Record) :
    review check_f705b891eeef_21 x = .missing ↔ gap check_f705b891eeef_21 x :=
  missing_iff check_f705b891eeef_21 x
example : tests check_f705b891eeef_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第二十三条（节选）　应急管理、自然资源主管部门应当加强山体保护和自然灾害预防的监测工作，编制自然灾害、山体损害等突发事件应急预案。
并列两项任务
-/
def check_d4e72af1d765_23 : Rule := ⟨"应急管理、自然资源主管部门", "加强山体保护和自然灾害预防的监测工作", "编制自然灾害、山体损害等突发事件应急预案", []⟩
theorem rule_d4e72af1d765_23 (x : Record) :
    review check_d4e72af1d765_23 x = .missing ↔ gap check_d4e72af1d765_23 x :=
  missing_iff check_d4e72af1d765_23 x
example : tests check_d4e72af1d765_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十二条（节选）　市场监管主管部门应当组织开展企业信用信息公示工作，推进市场主体信用体系建设，引导市场主体文明诚信经营。
并列三项任务
-/
def check_cbbd90c03a4a_12 : Rule := ⟨"市场监管主管部门", "组织开展企业信用信息公示工作", "推进市场主体信用体系建设", ["引导市场主体文明诚信经营"]⟩
theorem rule_cbbd90c03a4a_12 (x : Record) :
    review check_cbbd90c03a4a_12 x = .missing ↔ gap check_cbbd90c03a4a_12 x :=
  missing_iff check_cbbd90c03a4a_12 x
example : tests check_cbbd90c03a4a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第二十一条（节选）　市、县（区）人民政府应当采取措施，引导公共服务机构等对有良好志愿服务记录的志愿者予以优待。
并列两项任务
-/
def check_cbbd90c03a4a_21 : Rule := ⟨"市、县（区）人民政府", "采取措施", "引导公共服务机构等对有良好志愿服务记录的志愿者予以优待", []⟩
theorem rule_cbbd90c03a4a_21 (x : Record) :
    review check_cbbd90c03a4a_21 x = .missing ↔ gap check_cbbd90c03a4a_21 x :=
  missing_iff check_cbbd90c03a4a_21 x
example : tests check_cbbd90c03a4a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第十四条（节选）　市、县（区）人民政府应当建立流域用水效率控制制度，确定流域节水目标，推进农业、工业、服务业和生活等领域节水工程建设。
并列三项任务
-/
def check_e0ba4add2a02_14 : Rule := ⟨"市、县（区）人民政府", "建立流域用水效率控制制度", "确定流域节水目标", ["推进农业、工业、服务业和生活等领域节水工程建设"]⟩
theorem rule_e0ba4add2a02_14 (x : Record) :
    review check_e0ba4add2a02_14 x = .missing ↔ gap check_e0ba4add2a02_14 x :=
  missing_iff check_e0ba4add2a02_14 x
example : tests check_e0ba4add2a02_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第四十一条（节选）　市、县（区）人民政府及有关主管部门应当组织开展跨行政区域、重点生态区位和生态环境违法案件高发区域的联合执法，加强流域水污染联合防治。
并列两项任务
-/
def check_e0ba4add2a02_41 : Rule := ⟨"市、县（区）人民政府及有关主管部门", "组织开展跨行政区域、重点生态区位和生态环境违法案件高发区域的联合执法", "加强流域水污染联合防治", []⟩
theorem rule_e0ba4add2a02_41 (x : Record) :
    review check_e0ba4add2a02_41 x = .missing ↔ gap check_e0ba4add2a02_41 x :=
  missing_iff check_e0ba4add2a02_41 x
example : tests check_e0ba4add2a02_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第十六条（节选）　市、县（区）人民政府应当推动莆仙戏对外合作和交流，支持莆仙戏演出院团、项目保护单位和代表性传承人开展国内外巡演、展演。
并列两项任务
-/
def check_17ec0f94fb37_16 : Rule := ⟨"市、县（区）人民政府", "推动莆仙戏对外合作和交流", "支持莆仙戏演出院团、项目保护单位和代表性传承人开展国内外巡演、展演", []⟩
theorem rule_17ec0f94fb37_16 (x : Record) :
    review check_17ec0f94fb37_16 x = .missing ↔ gap check_17ec0f94fb37_16 x :=
  missing_iff check_17ec0f94fb37_16 x
example : tests check_17ec0f94fb37_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

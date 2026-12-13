import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第六条（节选）　克孜勒苏柯尔克孜自治州人民政府根据授权，负责开发区伊尔克什坦口岸园区的建设与管理，享有与开发区管委会同等管理权。
指定主体实际经办的核对
-/
def check_71aceb39468a_6 : Rule :=
  ⟨"克孜勒苏柯尔克孜自治州人民政府", "克孜勒苏柯尔克孜自治州人民政府", "根据授权，负责开发区伊尔克什坦口岸园区的建设与管理，享有与开发区管委会同等管理权", .routine⟩
theorem rule_71aceb39468a_6 (e : Evidence) :
    completed check_71aceb39468a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_71aceb39468a_6.scope = .yes ∧
    e.identity check_71aceb39468a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_71aceb39468a_6.office check_71aceb39468a_6.task = .yes ∧
    e.recorded check_71aceb39468a_6.office check_71aceb39468a_6.task = .yes ∧ routeCheck check_71aceb39468a_6.route e = .yes :=
  completed_iff check_71aceb39468a_6 e
example : tests check_71aceb39468a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第四十条（节选）　开发区鼓励企业依法建立行业协会、商会等自律性组织，维护本行业的合法权益。
指定主体实际经办的核对
-/
def check_71aceb39468a_40 : Rule :=
  ⟨"开发区鼓励企业", "开发区鼓励企业", "依法建立行业协会、商会等自律性组织，维护本行业的合法权益", .routine⟩
theorem rule_71aceb39468a_40 (e : Evidence) :
    completed check_71aceb39468a_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_71aceb39468a_40.scope = .yes ∧
    e.identity check_71aceb39468a_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_71aceb39468a_40.office check_71aceb39468a_40.task = .yes ∧
    e.recorded check_71aceb39468a_40.office check_71aceb39468a_40.task = .yes ∧ routeCheck check_71aceb39468a_40.route e = .yes :=
  completed_iff check_71aceb39468a_40 e
example : tests check_71aceb39468a_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第十五条（节选）　支持金融机构在经开区设立分支机构，创新金融产品，采用多种投融资方式，为企业提供多元化金融服务。
指定主体实际经办的核对
-/
def check_97bf0be8645e_15 : Rule :=
  ⟨"支持金融机构", "支持金融机构", "在经开区设立分支机构，创新金融产品，采用多种投融资方式，为企业提供多元化金融服务", .routine⟩
theorem rule_97bf0be8645e_15 (e : Evidence) :
    completed check_97bf0be8645e_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_97bf0be8645e_15.scope = .yes ∧
    e.identity check_97bf0be8645e_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97bf0be8645e_15.office check_97bf0be8645e_15.task = .yes ∧
    e.recorded check_97bf0be8645e_15.office check_97bf0be8645e_15.task = .yes ∧ routeCheck check_97bf0be8645e_15.route e = .yes :=
  completed_iff check_97bf0be8645e_15 e
example : tests check_97bf0be8645e_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第七条（节选）　自治区人民政府人力资源和社会保障主管部门会同有关行业主管部门和行业组织，建立健全继续教育公共服务体系，搭建继续教育公共信息综合服务平台，发布继续教育公需科目指南和专业科目指南。
指定主体共同办理的核对
-/
def check_57e0f1838940_7 : Rule :=
  ⟨"自治区人民政府人力资源和社会保障主管部门", "自治区人民政府人力资源和社会保障主管部门", "会同有关行业主管部门和行业组织，建立健全继续教育公共服务体系，搭建继续教育公共信息综合服务平台，发布继续教育公需科目指南和专业科目指南", .coordination⟩
theorem rule_57e0f1838940_7 (e : Evidence) :
    completed check_57e0f1838940_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_57e0f1838940_7.scope = .yes ∧
    e.identity check_57e0f1838940_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_57e0f1838940_7.office check_57e0f1838940_7.task = .yes ∧
    e.recorded check_57e0f1838940_7.office check_57e0f1838940_7.task = .yes ∧ routeCheck check_57e0f1838940_7.route e = .yes :=
  completed_iff check_57e0f1838940_7 e
example : tests check_57e0f1838940_7 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第十六条（节选）　高等院校、科研院所、专业协会（学会）、大中型企业的培训机构和其他培训机构按照国家和自治区有关规定，面向社会开展继续教育服务，申请认定继续教育基地。
指定主体实际经办的核对
-/
def check_57e0f1838940_16 : Rule :=
  ⟨"高等院校、科研院所、专业协会（学会）、大中型企业的培训机构和其他培训机构", "高等院校、科研院所、专业协会（学会）、大中型企业的培训机构和其他培训机构", "按照国家和自治区有关规定，面向社会开展继续教育服务，申请认定继续教育基地", .routine⟩
theorem rule_57e0f1838940_16 (e : Evidence) :
    completed check_57e0f1838940_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_57e0f1838940_16.scope = .yes ∧
    e.identity check_57e0f1838940_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_57e0f1838940_16.office check_57e0f1838940_16.task = .yes ∧
    e.recorded check_57e0f1838940_16.office check_57e0f1838940_16.task = .yes ∧ routeCheck check_57e0f1838940_16.route e = .yes :=
  completed_iff check_57e0f1838940_16 e
example : tests check_57e0f1838940_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第十条（节选）　鼓励企业事业单位建立内部专利人才绩效评价和激励机制。
指定主体实际经办的核对
-/
def check_eed0a35e25bf_10 : Rule :=
  ⟨"鼓励企业事业单位", "鼓励企业事业单位", "建立内部专利人才绩效评价和激励机制", .routine⟩
theorem rule_eed0a35e25bf_10 (e : Evidence) :
    completed check_eed0a35e25bf_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_eed0a35e25bf_10.scope = .yes ∧
    e.identity check_eed0a35e25bf_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eed0a35e25bf_10.office check_eed0a35e25bf_10.task = .yes ∧
    e.recorded check_eed0a35e25bf_10.office check_eed0a35e25bf_10.task = .yes ∧ routeCheck check_eed0a35e25bf_10.route e = .yes :=
  completed_iff check_eed0a35e25bf_10 e
example : tests check_eed0a35e25bf_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第十六条（节选）　鼓励和支持高等学校、科研机构和企业开展合作，共同研究开发和实施专利技术，推进专利产业化。
指定主体实际经办的核对
-/
def check_eed0a35e25bf_16 : Rule :=
  ⟨"鼓励和支持高等学校、科研机构和企业", "鼓励和支持高等学校、科研机构和企业", "开展合作，共同研究开发和实施专利技术，推进专利产业化", .routine⟩
theorem rule_eed0a35e25bf_16 (e : Evidence) :
    completed check_eed0a35e25bf_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_eed0a35e25bf_16.scope = .yes ∧
    e.identity check_eed0a35e25bf_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eed0a35e25bf_16.office check_eed0a35e25bf_16.task = .yes ∧
    e.recorded check_eed0a35e25bf_16.office check_eed0a35e25bf_16.task = .yes ∧ routeCheck check_eed0a35e25bf_16.route e = .yes :=
  completed_iff check_eed0a35e25bf_16 e
example : tests check_eed0a35e25bf_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第十八条（节选）　鼓励金融机构开展专利权质押贷款等业务，增加对专利技术产业化项目的信贷投入。
指定主体实际经办的核对
-/
def check_eed0a35e25bf_18 : Rule :=
  ⟨"鼓励金融机构", "鼓励金融机构", "开展专利权质押贷款等业务，增加对专利技术产业化项目的信贷投入", .routine⟩
theorem rule_eed0a35e25bf_18 (e : Evidence) :
    completed check_eed0a35e25bf_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_eed0a35e25bf_18.scope = .yes ∧
    e.identity check_eed0a35e25bf_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eed0a35e25bf_18.office check_eed0a35e25bf_18.task = .yes ∧
    e.recorded check_eed0a35e25bf_18.office check_eed0a35e25bf_18.task = .yes ∧ routeCheck check_eed0a35e25bf_18.route e = .yes :=
  completed_iff check_eed0a35e25bf_18 e
example : tests check_eed0a35e25bf_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二十条（节选）　鼓励企业事业单位在创新活动中，推广应用国家及地方专利管理相关标准，提高创新质量。
指定主体实际经办的核对
-/
def check_eed0a35e25bf_20 : Rule :=
  ⟨"鼓励企业事业单位", "鼓励企业事业单位", "在创新活动中，推广应用国家及地方专利管理相关标准，提高创新质量", .routine⟩
theorem rule_eed0a35e25bf_20 (e : Evidence) :
    completed check_eed0a35e25bf_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_eed0a35e25bf_20.scope = .yes ∧
    e.identity check_eed0a35e25bf_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eed0a35e25bf_20.office check_eed0a35e25bf_20.task = .yes ∧
    e.recorded check_eed0a35e25bf_20.office check_eed0a35e25bf_20.task = .yes ∧ routeCheck check_eed0a35e25bf_20.route e = .yes :=
  completed_iff check_eed0a35e25bf_20 e
example : tests check_eed0a35e25bf_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二十二条（节选）　自治区专利工作部门负责调解和处理在自治区内有重大影响和跨地区的专利纠纷，查处有重大影响的假冒专利行为。
指定主体实际经办的核对
-/
def check_eed0a35e25bf_22 : Rule :=
  ⟨"自治区专利工作部门", "自治区专利工作部门", "负责调解和处理在自治区内有重大影响和跨地区的专利纠纷，查处有重大影响的假冒专利行为", .routine⟩
theorem rule_eed0a35e25bf_22 (e : Evidence) :
    completed check_eed0a35e25bf_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_eed0a35e25bf_22.scope = .yes ∧
    e.identity check_eed0a35e25bf_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eed0a35e25bf_22.office check_eed0a35e25bf_22.task = .yes ∧
    e.recorded check_eed0a35e25bf_22.office check_eed0a35e25bf_22.task = .yes ∧ routeCheck check_eed0a35e25bf_22.route e = .yes :=
  completed_iff check_eed0a35e25bf_22 e
example : tests check_eed0a35e25bf_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十五条（节选）　自治区专利、商务等部门及贸易促进委员会等群团组织按照各自职责分工，提供海外专利纠纷应对指导、维权援助等服务，提升企业应对海外专利纠纷的能力。
指定主体实际经办的核对
-/
def check_eed0a35e25bf_35 : Rule :=
  ⟨"自治区专利、商务等部门及贸易促进委员会等群团组织", "自治区专利、商务等部门及贸易促进委员会等群团组织", "按照各自职责分工，提供海外专利纠纷应对指导、维权援助等服务，提升企业应对海外专利纠纷的能力", .routine⟩
theorem rule_eed0a35e25bf_35 (e : Evidence) :
    completed check_eed0a35e25bf_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_eed0a35e25bf_35.scope = .yes ∧
    e.identity check_eed0a35e25bf_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eed0a35e25bf_35.office check_eed0a35e25bf_35.task = .yes ∧
    e.recorded check_eed0a35e25bf_35.office check_eed0a35e25bf_35.task = .yes ∧ routeCheck check_eed0a35e25bf_35.route e = .yes :=
  completed_iff check_eed0a35e25bf_35 e
example : tests check_eed0a35e25bf_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第十条（节选）　乡、民族乡、镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的两个月内，由上次人民代表大会主席团召集。
指定主体实际经办的核对
-/
def check_6407868738d0_10 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的两个月内，由", "上次人民代表大会主席团", "召集", .routine⟩
theorem rule_6407868738d0_10 (e : Evidence) :
    completed check_6407868738d0_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_6407868738d0_10.scope = .yes ∧
    e.identity check_6407868738d0_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6407868738d0_10.office check_6407868738d0_10.task = .yes ∧
    e.recorded check_6407868738d0_10.office check_6407868738d0_10.task = .yes ∧ routeCheck check_6407868738d0_10.route e = .yes :=
  completed_iff check_6407868738d0_10 e
example : tests check_6407868738d0_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十五条（节选）　乡、民族乡、镇人民代表大会主席、副主席的代表职务被罢免或者代表资格终止的，其主席、副主席职务相应撤销或者终止，由主席团予以公告。
指定主体实际经办的核对
-/
def check_6407868738d0_35 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席、副主席的代表职务被罢免或者代表资格终止的，其主席、副主席职务相应撤销或者终止，由", "主席团", "予以公告", .routine⟩
theorem rule_6407868738d0_35 (e : Evidence) :
    completed check_6407868738d0_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_6407868738d0_35.scope = .yes ∧
    e.identity check_6407868738d0_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6407868738d0_35.office check_6407868738d0_35.task = .yes ∧
    e.recorded check_6407868738d0_35.office check_6407868738d0_35.task = .yes ∧ routeCheck check_6407868738d0_35.route e = .yes :=
  completed_iff check_6407868738d0_35 e
example : tests check_6407868738d0_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十六条（节选）　乡、民族乡、镇人民代表大会设立代表资格审查委员会，负责对补选的本届人民代表大会代表和当选的下届人民代表大会代表的代表资格进行审查。
指定主体实际经办的核对
-/
def check_6407868738d0_36 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", "乡、民族乡、镇人民代表大会", "设立代表资格审查委员会，负责对补选的本届人民代表大会代表和当选的下届人民代表大会代表的代表资格进行审查", .routine⟩
theorem rule_6407868738d0_36 (e : Evidence) :
    completed check_6407868738d0_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_6407868738d0_36.scope = .yes ∧
    e.identity check_6407868738d0_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6407868738d0_36.office check_6407868738d0_36.task = .yes ∧
    e.recorded check_6407868738d0_36.office check_6407868738d0_36.task = .yes ∧ routeCheck check_6407868738d0_36.route e = .yes :=
  completed_iff check_6407868738d0_36 e
example : tests check_6407868738d0_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第十条（节选）　代表在闭会期间提出的代表建议，由自治区人民代表大会常务委员会代表工作机构受理。
指定主体实际经办的核对
-/
def check_2f7eb99c2b52_10 : Rule :=
  ⟨"代表在闭会期间提出的代表建议，由", "自治区人民代表大会常务委员会代表工作机构", "受理", .routine⟩
theorem rule_2f7eb99c2b52_10 (e : Evidence) :
    completed check_2f7eb99c2b52_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f7eb99c2b52_10.scope = .yes ∧
    e.identity check_2f7eb99c2b52_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f7eb99c2b52_10.office check_2f7eb99c2b52_10.task = .yes ∧
    e.recorded check_2f7eb99c2b52_10.office check_2f7eb99c2b52_10.task = .yes ∧ routeCheck check_2f7eb99c2b52_10.route e = .yes :=
  completed_iff check_2f7eb99c2b52_10 e
example : tests check_2f7eb99c2b52_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第十三条（节选）　自治区人民代表大会常务委员会代表工作机构会同代表建议承办单位，做好自治区党委、政府领导干部领衔督办代表建议的协调服务工作。
指定主体共同办理的核对
-/
def check_2f7eb99c2b52_13 : Rule :=
  ⟨"自治区人民代表大会常务委员会代表工作机构", "自治区人民代表大会常务委员会代表工作机构", "会同代表建议承办单位，做好自治区党委、政府领导干部领衔督办代表建议的协调服务工作", .coordination⟩
theorem rule_2f7eb99c2b52_13 (e : Evidence) :
    completed check_2f7eb99c2b52_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f7eb99c2b52_13.scope = .yes ∧
    e.identity check_2f7eb99c2b52_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f7eb99c2b52_13.office check_2f7eb99c2b52_13.task = .yes ∧
    e.recorded check_2f7eb99c2b52_13.office check_2f7eb99c2b52_13.task = .yes ∧ routeCheck check_2f7eb99c2b52_13.route e = .yes :=
  completed_iff check_2f7eb99c2b52_13 e
example : tests check_2f7eb99c2b52_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第十条（节选）　自治州、市和地区所辖县市人民检察院检察长，在自治州、市和县市人民代表大会选出或者罢免后，由自治区人民检察院检察长提请自治区人大常委会批准。
指定主体作出批准的核对
-/
def check_0a61a79d654c_10 : Rule :=
  ⟨"自治州、市和地区所辖县市人民检察院检察长，在自治州、市和县市人民代表大会选出或者罢免后，由", "自治区人民检察院检察长提请自治区人大常委会", "批准", .approval⟩
theorem rule_0a61a79d654c_10 (e : Evidence) :
    completed check_0a61a79d654c_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a61a79d654c_10.scope = .yes ∧
    e.identity check_0a61a79d654c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a61a79d654c_10.office check_0a61a79d654c_10.task = .yes ∧
    e.recorded check_0a61a79d654c_10.office check_0a61a79d654c_10.task = .yes ∧ routeCheck check_0a61a79d654c_10.route e = .yes :=
  completed_iff check_0a61a79d654c_10 e
example : tests check_0a61a79d654c_10 =
    [true, false, false, false, false, false, false, true, false, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第十八条（节选）　自治区人大常委会组成人员对个别拟任免人选意见不一致时，由主任会议决定可暂不交付表决。
指定主体作出决定的核对
-/
def check_0a61a79d654c_18 : Rule :=
  ⟨"自治区人大常委会组成人员对个别拟任免人选意见不一致时，由", "主任会议", "决定可暂不交付表决", .decision⟩
theorem rule_0a61a79d654c_18 (e : Evidence) :
    completed check_0a61a79d654c_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a61a79d654c_18.scope = .yes ∧
    e.identity check_0a61a79d654c_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a61a79d654c_18.office check_0a61a79d654c_18.task = .yes ∧
    e.recorded check_0a61a79d654c_18.office check_0a61a79d654c_18.task = .yes ∧ routeCheck check_0a61a79d654c_18.route e = .yes :=
  completed_iff check_0a61a79d654c_18 e
example : tests check_0a61a79d654c_18 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十二条（节选）　自治区人大常委会向被任命的地方国家机关工作人员颁发任命书。
指定主体实际经办的核对
-/
def check_0a61a79d654c_22 : Rule :=
  ⟨"自治区人大常委会", "自治区人大常委会", "向被任命的地方国家机关工作人员颁发任命书", .routine⟩
theorem rule_0a61a79d654c_22 (e : Evidence) :
    completed check_0a61a79d654c_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a61a79d654c_22.scope = .yes ∧
    e.identity check_0a61a79d654c_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a61a79d654c_22.office check_0a61a79d654c_22.task = .yes ∧
    e.recorded check_0a61a79d654c_22.office check_0a61a79d654c_22.task = .yes ∧ routeCheck check_0a61a79d654c_22.route e = .yes :=
  completed_iff check_0a61a79d654c_22 e
example : tests check_0a61a79d654c_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十七条（节选）　在任职期间逝世的，由原提请任命的机关及时报常委会备案。
指定主体实际经办的核对
-/
def check_0a61a79d654c_27 : Rule :=
  ⟨"在任职期间逝世的，由", "原提请任命的机关", "及时报常委会备案", .routine⟩
theorem rule_0a61a79d654c_27 (e : Evidence) :
    completed check_0a61a79d654c_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a61a79d654c_27.scope = .yes ∧
    e.identity check_0a61a79d654c_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a61a79d654c_27.office check_0a61a79d654c_27.task = .yes ∧
    e.recorded check_0a61a79d654c_27.office check_0a61a79d654c_27.task = .yes ∧ routeCheck check_0a61a79d654c_27.route e = .yes :=
  completed_iff check_0a61a79d654c_27 e
example : tests check_0a61a79d654c_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
原文节选
第九条（节选）　地区人大工作委员会根据工作需要，设立办事机构。
指定主体实际经办的核对
-/
def check_949dfec127d7_9 : Rule :=
  ⟨"地区人大工作委员会", "地区人大工作委员会", "根据工作需要，设立办事机构", .routine⟩
theorem rule_949dfec127d7_9 (e : Evidence) :
    completed check_949dfec127d7_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_949dfec127d7_9.scope = .yes ∧
    e.identity check_949dfec127d7_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_949dfec127d7_9.office check_949dfec127d7_9.task = .yes ∧
    e.recorded check_949dfec127d7_9.office check_949dfec127d7_9.task = .yes ∧ routeCheck check_949dfec127d7_9.route e = .yes :=
  completed_iff check_949dfec127d7_9 e
example : tests check_949dfec127d7_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第八条（节选）　工作计划需要个别调整的，或者未列入工作计划临时需要提请常务委员会讨论决定的，由常务委员会办事机构报主任会议决定。
指定主体实际经办的核对
-/
def check_0985764f5aa9_8 : Rule :=
  ⟨"工作计划需要个别调整的，或者未列入工作计划临时需要提请常务委员会讨论决定的，由", "常务委员会办事机构", "报主任会议决定", .routine⟩
theorem rule_0985764f5aa9_8 (e : Evidence) :
    completed check_0985764f5aa9_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_0985764f5aa9_8.scope = .yes ∧
    e.identity check_0985764f5aa9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0985764f5aa9_8.office check_0985764f5aa9_8.task = .yes ∧
    e.recorded check_0985764f5aa9_8.office check_0985764f5aa9_8.task = .yes ∧ routeCheck check_0985764f5aa9_8.route e = .yes :=
  completed_iff check_0985764f5aa9_8 e
example : tests check_0985764f5aa9_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四条（节选）　常务委员会审议议案和报告、决定问题和事项，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_f9fdba8a2601_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案和报告、决定问题和事项，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_f9fdba8a2601_4 (e : Evidence) :
    completed check_f9fdba8a2601_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9fdba8a2601_4.scope = .yes ∧
    e.identity check_f9fdba8a2601_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9fdba8a2601_4.office check_f9fdba8a2601_4.task = .yes ∧
    e.recorded check_f9fdba8a2601_4.office check_f9fdba8a2601_4.task = .yes ∧ routeCheck check_f9fdba8a2601_4.route e = .yes :=
  completed_iff check_f9fdba8a2601_4 e
example : tests check_f9fdba8a2601_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第六条（节选）　常务委员会会议召开的日期和会议日程，由主任会议决定。
指定主体作出决定的核对
-/
def check_f9fdba8a2601_6 : Rule :=
  ⟨"常务委员会会议召开的日期和会议日程，由", "主任会议", "决定", .decision⟩
theorem rule_f9fdba8a2601_6 (e : Evidence) :
    completed check_f9fdba8a2601_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9fdba8a2601_6.scope = .yes ∧
    e.identity check_f9fdba8a2601_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9fdba8a2601_6.office check_f9fdba8a2601_6.task = .yes ∧
    e.recorded check_f9fdba8a2601_6.office check_f9fdba8a2601_6.task = .yes ∧ routeCheck check_f9fdba8a2601_6.route e = .yes :=
  completed_iff check_f9fdba8a2601_6 e
example : tests check_f9fdba8a2601_6 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第十条（节选）　常务委员会会议议程草案由主任会议提请常务委员会全体会议通过。
指定主体实际经办的核对
-/
def check_f9fdba8a2601_10 : Rule :=
  ⟨"常务委员会会议议程草案由", "主任会议", "提请常务委员会全体会议通过", .routine⟩
theorem rule_f9fdba8a2601_10 (e : Evidence) :
    completed check_f9fdba8a2601_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9fdba8a2601_10.scope = .yes ∧
    e.identity check_f9fdba8a2601_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9fdba8a2601_10.office check_f9fdba8a2601_10.task = .yes ∧
    e.recorded check_f9fdba8a2601_10.office check_f9fdba8a2601_10.task = .yes ∧ routeCheck check_f9fdba8a2601_10.route e = .yes :=
  completed_iff check_f9fdba8a2601_10 e
example : tests check_f9fdba8a2601_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十九条（节选）　常务委员会会议通过和批准的地方性法规、自治条例、单行条例及其作出的法规性决议、决定，由常务委员会办事机构报全国人民代表大会常务委员会、国务院备案。
指定主体实际经办的核对
-/
def check_f9fdba8a2601_49 : Rule :=
  ⟨"常务委员会会议通过和批准的地方性法规、自治条例、单行条例及其作出的法规性决议、决定，由", "常务委员会办事机构", "报全国人民代表大会常务委员会、国务院备案", .routine⟩
theorem rule_f9fdba8a2601_49 (e : Evidence) :
    completed check_f9fdba8a2601_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9fdba8a2601_49.scope = .yes ∧
    e.identity check_f9fdba8a2601_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9fdba8a2601_49.office check_f9fdba8a2601_49.task = .yes ∧
    e.recorded check_f9fdba8a2601_49.office check_f9fdba8a2601_49.task = .yes ∧ routeCheck check_f9fdba8a2601_49.route e = .yes :=
  completed_iff check_f9fdba8a2601_49 e
example : tests check_f9fdba8a2601_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二十六条（节选）　民间纠纷一般由纠纷发生地或者当事人所在地（所在单位）的人民调解委员会受理。
指定主体实际经办的核对
-/
def check_9d83558788e6_26 : Rule :=
  ⟨"民间纠纷一般由", "纠纷发生地或者当事人所在地（所在单位）的人民调解委员会", "受理", .routine⟩
theorem rule_9d83558788e6_26 (e : Evidence) :
    completed check_9d83558788e6_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_9d83558788e6_26.scope = .yes ∧
    e.identity check_9d83558788e6_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9d83558788e6_26.office check_9d83558788e6_26.task = .yes ∧
    e.recorded check_9d83558788e6_26.office check_9d83558788e6_26.task = .yes ∧ routeCheck check_9d83558788e6_26.route e = .yes :=
  completed_iff check_9d83558788e6_26 e
example : tests check_9d83558788e6_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第六条（节选）　各级人民政府及有关部门在法治框架内积极探索原创性、差异化的优化营商环境具体措施，推动改革探索、创新应用和经验推广。
指定主体实际经办的核对
-/
def check_a23cba3fdac8_6 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "在法治框架内积极探索原创性、差异化的优化营商环境具体措施，推动改革探索、创新应用和经验推广", .routine⟩
theorem rule_a23cba3fdac8_6 (e : Evidence) :
    completed check_a23cba3fdac8_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a23cba3fdac8_6.scope = .yes ∧
    e.identity check_a23cba3fdac8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a23cba3fdac8_6.office check_a23cba3fdac8_6.task = .yes ∧
    e.recorded check_a23cba3fdac8_6.office check_a23cba3fdac8_6.task = .yes ∧ routeCheck check_a23cba3fdac8_6.route e = .yes :=
  completed_iff check_a23cba3fdac8_6 e
example : tests check_a23cba3fdac8_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十一条（节选）　州、市（地）和县（市、区）的综合性运动会，由本级人民政府体育行政部门组织管理。
指定主体实际经办的核对
-/
def check_bd907d978046_21 : Rule :=
  ⟨"州、市（地）和县（市、区）的综合性运动会，由", "本级人民政府体育行政部门", "组织管理", .routine⟩
theorem rule_bd907d978046_21 (e : Evidence) :
    completed check_bd907d978046_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_bd907d978046_21.scope = .yes ∧
    e.identity check_bd907d978046_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bd907d978046_21.office check_bd907d978046_21.task = .yes ∧
    e.recorded check_bd907d978046_21.office check_bd907d978046_21.task = .yes ∧ routeCheck check_bd907d978046_21.route e = .yes :=
  completed_iff check_bd907d978046_21 e
example : tests check_bd907d978046_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第九条（节选）　具体工作由政务服务管理机构负责。
指定主体实际经办的核对
-/
def check_cd4ddf46377b_9 : Rule :=
  ⟨"具体工作由", "政务服务管理机构", "负责", .routine⟩
theorem rule_cd4ddf46377b_9 (e : Evidence) :
    completed check_cd4ddf46377b_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_cd4ddf46377b_9.scope = .yes ∧
    e.identity check_cd4ddf46377b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cd4ddf46377b_9.office check_cd4ddf46377b_9.task = .yes ∧
    e.recorded check_cd4ddf46377b_9.office check_cd4ddf46377b_9.task = .yes ∧ routeCheck check_cd4ddf46377b_9.route e = .yes :=
  completed_iff check_cd4ddf46377b_9 e
example : tests check_cd4ddf46377b_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第十条（节选）　自治区政务服务管理机构组织编制和调整本级公共服务事项基本目录。
指定主体实际经办的核对
-/
def check_cd4ddf46377b_10 : Rule :=
  ⟨"自治区政务服务管理机构", "自治区政务服务管理机构", "组织编制和调整本级公共服务事项基本目录", .routine⟩
theorem rule_cd4ddf46377b_10 (e : Evidence) :
    completed check_cd4ddf46377b_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_cd4ddf46377b_10.scope = .yes ∧
    e.identity check_cd4ddf46377b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cd4ddf46377b_10.office check_cd4ddf46377b_10.task = .yes ∧
    e.recorded check_cd4ddf46377b_10.office check_cd4ddf46377b_10.task = .yes ∧ routeCheck check_cd4ddf46377b_10.route e = .yes :=
  completed_iff check_cd4ddf46377b_10 e
example : tests check_cd4ddf46377b_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第十四条（节选）　行政机关对同一政务服务事项实行无差别受理、同标准办理，为群众和企业提供线上线下统一、服务标准统一、服务品质统一的政务服务。
指定主体实际经办的核对
-/
def check_cd4ddf46377b_14 : Rule :=
  ⟨"行政机关", "行政机关", "对同一政务服务事项实行无差别受理、同标准办理，为群众和企业提供线上线下统一、服务标准统一、服务品质统一的政务服务", .routine⟩
theorem rule_cd4ddf46377b_14 (e : Evidence) :
    completed check_cd4ddf46377b_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_cd4ddf46377b_14.scope = .yes ∧
    e.identity check_cd4ddf46377b_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cd4ddf46377b_14.office check_cd4ddf46377b_14.task = .yes ∧
    e.recorded check_cd4ddf46377b_14.office check_cd4ddf46377b_14.task = .yes ∧ routeCheck check_cd4ddf46377b_14.route e = .yes :=
  completed_iff check_cd4ddf46377b_14 e
example : tests check_cd4ddf46377b_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十八条（节选）　通办事项由自治区政务服务管理机构会同有关单位梳理、公布并进行动态调整。
指定主体共同办理的核对
-/
def check_cd4ddf46377b_38 : Rule :=
  ⟨"通办事项由", "自治区政务服务管理机构", "会同有关单位梳理、公布并进行动态调整", .coordination⟩
theorem rule_cd4ddf46377b_38 (e : Evidence) :
    completed check_cd4ddf46377b_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_cd4ddf46377b_38.scope = .yes ∧
    e.identity check_cd4ddf46377b_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cd4ddf46377b_38.office check_cd4ddf46377b_38.task = .yes ∧
    e.recorded check_cd4ddf46377b_38.office check_cd4ddf46377b_38.task = .yes ∧ routeCheck check_cd4ddf46377b_38.route e = .yes :=
  completed_iff check_cd4ddf46377b_38 e
example : tests check_cd4ddf46377b_38 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第九条（节选）　自治区住房和城乡建设主管部门会同有关部门根据国家产业政策，结合实际情况，确定并公布自治区新型墙体材料的产品目录。
指定主体共同办理的核对
-/
def check_81bfcdd69b4b_9 : Rule :=
  ⟨"自治区住房和城乡建设主管部门", "自治区住房和城乡建设主管部门", "会同有关部门根据国家产业政策，结合实际情况，确定并公布自治区新型墙体材料的产品目录", .coordination⟩
theorem rule_81bfcdd69b4b_9 (e : Evidence) :
    completed check_81bfcdd69b4b_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_81bfcdd69b4b_9.scope = .yes ∧
    e.identity check_81bfcdd69b4b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81bfcdd69b4b_9.office check_81bfcdd69b4b_9.task = .yes ∧
    e.recorded check_81bfcdd69b4b_9.office check_81bfcdd69b4b_9.task = .yes ∧ routeCheck check_81bfcdd69b4b_9.route e = .yes :=
  completed_iff check_81bfcdd69b4b_9 e
example : tests check_81bfcdd69b4b_9 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十一条（节选）　淘汰、报废的农业机械，由县（市）农业机械化主管部门办理注销登记，收回号牌和行驶证。
指定主体实际经办的核对
-/
def check_1feeab2ab626_21 : Rule :=
  ⟨"淘汰、报废的农业机械，由", "县（市）农业机械化主管部门", "办理注销登记，收回号牌和行驶证", .routine⟩
theorem rule_1feeab2ab626_21 (e : Evidence) :
    completed check_1feeab2ab626_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_1feeab2ab626_21.scope = .yes ∧
    e.identity check_1feeab2ab626_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1feeab2ab626_21.office check_1feeab2ab626_21.task = .yes ∧
    e.recorded check_1feeab2ab626_21.office check_1feeab2ab626_21.task = .yes ∧ routeCheck check_1feeab2ab626_21.route e = .yes :=
  completed_iff check_1feeab2ab626_21 e
example : tests check_1feeab2ab626_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十五条（节选）　自治区农业机械化主管部门根据农业机械使用者的投诉情况和农业生产的实际需要，组织对在用的特定种类农业机械产品适用性、安全性、可靠性和售后服务状况进行调查，并公布调查结果。
指定主体实际经办的核对
-/
def check_1feeab2ab626_25 : Rule :=
  ⟨"自治区农业机械化主管部门", "自治区农业机械化主管部门", "根据农业机械使用者的投诉情况和农业生产的实际需要，组织对在用的特定种类农业机械产品适用性、安全性、可靠性和售后服务状况进行调查，并公布调查结果", .routine⟩
theorem rule_1feeab2ab626_25 (e : Evidence) :
    completed check_1feeab2ab626_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_1feeab2ab626_25.scope = .yes ∧
    e.identity check_1feeab2ab626_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1feeab2ab626_25.office check_1feeab2ab626_25.task = .yes ∧
    e.recorded check_1feeab2ab626_25.office check_1feeab2ab626_25.task = .yes ∧ routeCheck check_1feeab2ab626_25.route e = .yes :=
  completed_iff check_1feeab2ab626_25 e
example : tests check_1feeab2ab626_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二十二条（节选）　具体办法由自治区人民政府另行制定。
指定主体实际经办的核对
-/
def check_b1ab13f06661_22 : Rule :=
  ⟨"具体办法由", "自治区人民政府", "另行制定", .routine⟩
theorem rule_b1ab13f06661_22 (e : Evidence) :
    completed check_b1ab13f06661_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_b1ab13f06661_22.scope = .yes ∧
    e.identity check_b1ab13f06661_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b1ab13f06661_22.office check_b1ab13f06661_22.task = .yes ∧
    e.recorded check_b1ab13f06661_22.office check_b1ab13f06661_22.task = .yes ∧ routeCheck check_b1ab13f06661_22.route e = .yes :=
  completed_iff check_b1ab13f06661_22 e
example : tests check_b1ab13f06661_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第五条（节选）　自治区、州、市（地）人民政府（行政公署）交通运输主管部门负责本行政区域内农村公路工作的指导和监督管理。
指定主体实际经办的核对
-/
def check_2cee74f49287_5 : Rule :=
  ⟨"自治区、州、市（地）人民政府（行政公署）交通运输主管部门", "自治区、州、市（地）人民政府（行政公署）交通运输主管部门", "负责本行政区域内农村公路工作的指导和监督管理", .routine⟩
theorem rule_2cee74f49287_5 (e : Evidence) :
    completed check_2cee74f49287_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2cee74f49287_5.scope = .yes ∧
    e.identity check_2cee74f49287_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2cee74f49287_5.office check_2cee74f49287_5.task = .yes ∧
    e.recorded check_2cee74f49287_5.office check_2cee74f49287_5.task = .yes ∧ routeCheck check_2cee74f49287_5.route e = .yes :=
  completed_iff check_2cee74f49287_5 e
example : tests check_2cee74f49287_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第十条（节选）　经批准的村道规划需要修改的，由原编制机关提出修改方案，并按照原程序批准和备案。
指定主体实际经办的核对
-/
def check_2cee74f49287_10 : Rule :=
  ⟨"经批准的村道规划需要修改的，由", "原编制机关", "提出修改方案，并按照原程序批准和备案", .routine⟩
theorem rule_2cee74f49287_10 (e : Evidence) :
    completed check_2cee74f49287_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_2cee74f49287_10.scope = .yes ∧
    e.identity check_2cee74f49287_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2cee74f49287_10.office check_2cee74f49287_10.task = .yes ∧
    e.recorded check_2cee74f49287_10.office check_2cee74f49287_10.task = .yes ∧ routeCheck check_2cee74f49287_10.route e = .yes :=
  completed_iff check_2cee74f49287_10 e
example : tests check_2cee74f49287_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第十一条（节选）　县道、乡道的命名和编号由自治区人民政府交通运输主管部门按照国务院交通运输主管部门有关规定确定。
指定主体实际经办的核对
-/
def check_2cee74f49287_11 : Rule :=
  ⟨"县道、乡道的命名和编号由", "自治区人民政府交通运输主管部门", "按照国务院交通运输主管部门有关规定确定", .routine⟩
theorem rule_2cee74f49287_11 (e : Evidence) :
    completed check_2cee74f49287_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_2cee74f49287_11.scope = .yes ∧
    e.identity check_2cee74f49287_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2cee74f49287_11.office check_2cee74f49287_11.task = .yes ∧
    e.recorded check_2cee74f49287_11.office check_2cee74f49287_11.task = .yes ∧ routeCheck check_2cee74f49287_11.route e = .yes :=
  completed_iff check_2cee74f49287_11 e
example : tests check_2cee74f49287_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十二条（节选）　农村公路养护工程及县道的日常养护由县（市、区）人民政府交通运输主管部门组织实施。
指定主体实际经办的核对
-/
def check_2cee74f49287_22 : Rule :=
  ⟨"农村公路养护工程及县道的日常养护由", "县（市、区）人民政府交通运输主管部门", "组织实施", .routine⟩
theorem rule_2cee74f49287_22 (e : Evidence) :
    completed check_2cee74f49287_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_2cee74f49287_22.scope = .yes ∧
    e.identity check_2cee74f49287_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2cee74f49287_22.office check_2cee74f49287_22.task = .yes ∧
    e.recorded check_2cee74f49287_22.office check_2cee74f49287_22.task = .yes ∧ routeCheck check_2cee74f49287_22.route e = .yes :=
  completed_iff check_2cee74f49287_22 e
example : tests check_2cee74f49287_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三十九条（节选）　县（市、区）人民政府组织商务、交通运输、发展和改革、农业农村等部门建立完善县、乡、村三级物流网络节点体系，整合农村物流资源，促进商贸、客货运输、邮政快递、供销等融合发展。
指定主体实际经办的核对
-/
def check_2cee74f49287_39 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "组织商务、交通运输、发展和改革、农业农村等部门建立完善县、乡、村三级物流网络节点体系，整合农村物流资源，促进商贸、客货运输、邮政快递、供销等融合发展", .routine⟩
theorem rule_2cee74f49287_39 (e : Evidence) :
    completed check_2cee74f49287_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_2cee74f49287_39.scope = .yes ∧
    e.identity check_2cee74f49287_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2cee74f49287_39.office check_2cee74f49287_39.task = .yes ∧
    e.recorded check_2cee74f49287_39.office check_2cee74f49287_39.task = .yes ∧ routeCheck check_2cee74f49287_39.route e = .yes :=
  completed_iff check_2cee74f49287_39 e
example : tests check_2cee74f49287_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第十二条（节选）　评估工作由县（市）农村经济经营管理机构负责组织。
指定主体实际经办的核对
-/
def check_381786643e01_12 : Rule :=
  ⟨"评估工作由", "县（市）农村经济经营管理机构", "负责组织", .routine⟩
theorem rule_381786643e01_12 (e : Evidence) :
    completed check_381786643e01_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_381786643e01_12.scope = .yes ∧
    e.identity check_381786643e01_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_381786643e01_12.office check_381786643e01_12.task = .yes ∧
    e.recorded check_381786643e01_12.office check_381786643e01_12.task = .yes ∧ routeCheck check_381786643e01_12.route e = .yes :=
  completed_iff check_381786643e01_12 e
example : tests check_381786643e01_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第二十六条（节选）　本条例具体应用中的问题由自治区农业行政主管部门解释。
指定主体实际经办的核对
-/
def check_381786643e01_26 : Rule :=
  ⟨"本条例具体应用中的问题由", "自治区农业行政主管部门", "解释", .routine⟩
theorem rule_381786643e01_26 (e : Evidence) :
    completed check_381786643e01_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_381786643e01_26.scope = .yes ∧
    e.identity check_381786643e01_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_381786643e01_26.office check_381786643e01_26.task = .yes ∧
    e.recorded check_381786643e01_26.office check_381786643e01_26.task = .yes ∧ routeCheck check_381786643e01_26.route e = .yes :=
  completed_iff check_381786643e01_26 e
example : tests check_381786643e01_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十六条（节选）　自治区人民政府教育督导机构对南疆地区高中阶段教育情况定期组织督导评估。
指定主体实际经办的核对
-/
def check_b0c8c12349de_26 : Rule :=
  ⟨"自治区人民政府教育督导机构", "自治区人民政府教育督导机构", "对南疆地区高中阶段教育情况定期组织督导评估", .routine⟩
theorem rule_b0c8c12349de_26 (e : Evidence) :
    completed check_b0c8c12349de_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0c8c12349de_26.scope = .yes ∧
    e.identity check_b0c8c12349de_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0c8c12349de_26.office check_b0c8c12349de_26.task = .yes ∧
    e.recorded check_b0c8c12349de_26.office check_b0c8c12349de_26.task = .yes ∧ routeCheck check_b0c8c12349de_26.route e = .yes :=
  completed_iff check_b0c8c12349de_26 e
example : tests check_b0c8c12349de_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第五条（节选）　鼓励和支持公民、法人和其他组织依法从事历史文化名城、街区、历史建筑的保护与科学研究活动。
指定主体实际经办的核对
-/
def check_db524b3a98be_5 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织", "鼓励和支持公民、法人和其他组织", "依法从事历史文化名城、街区、历史建筑的保护与科学研究活动", .routine⟩
theorem rule_db524b3a98be_5 (e : Evidence) :
    completed check_db524b3a98be_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_db524b3a98be_5.scope = .yes ∧
    e.identity check_db524b3a98be_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db524b3a98be_5.office check_db524b3a98be_5.task = .yes ∧
    e.recorded check_db524b3a98be_5.office check_db524b3a98be_5.task = .yes ∧ routeCheck check_db524b3a98be_5.route e = .yes :=
  completed_iff check_db524b3a98be_5 e
example : tests check_db524b3a98be_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第三十二条（节选）　历史建筑的价值，由城市、县人民政府住房城乡建设主管部门会同文物等有关部门组织专家论证，予以确定。
指定主体共同办理的核对
-/
def check_db524b3a98be_32 : Rule :=
  ⟨"历史建筑的价值，由", "城市、县人民政府住房城乡建设主管部门", "会同文物等有关部门组织专家论证，予以确定", .coordination⟩
theorem rule_db524b3a98be_32 (e : Evidence) :
    completed check_db524b3a98be_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_db524b3a98be_32.scope = .yes ∧
    e.identity check_db524b3a98be_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db524b3a98be_32.office check_db524b3a98be_32.task = .yes ∧
    e.recorded check_db524b3a98be_32.office check_db524b3a98be_32.task = .yes ∧ routeCheck check_db524b3a98be_32.route e = .yes :=
  completed_iff check_db524b3a98be_32 e
example : tests check_db524b3a98be_32 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第六条（节选）　县、自治县、不设区的市、市辖区、乡、民族乡、镇选举结合进行时，由县、自治县、不设区的市、市辖区选举委员会统一领导选举工作。
指定主体实际经办的核对
-/
def check_2661f2031802_6 : Rule :=
  ⟨"县、自治县、不设区的市、市辖区、乡、民族乡、镇选举结合进行时，由", "县、自治县、不设区的市、市辖区选举委员会", "统一领导选举工作", .routine⟩
theorem rule_2661f2031802_6 (e : Evidence) :
    completed check_2661f2031802_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_2661f2031802_6.scope = .yes ∧
    e.identity check_2661f2031802_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2661f2031802_6.office check_2661f2031802_6.task = .yes ∧
    e.recorded check_2661f2031802_6.office check_2661f2031802_6.task = .yes ∧ routeCheck check_2661f2031802_6.route e = .yes :=
  completed_iff check_2661f2031802_6 e
example : tests check_2661f2031802_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第九条（节选）　领导小组成员由选举委员会决定。
指定主体作出决定的核对
-/
def check_2661f2031802_9 : Rule :=
  ⟨"领导小组成员由", "选举委员会", "决定", .decision⟩
theorem rule_2661f2031802_9 (e : Evidence) :
    completed check_2661f2031802_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_2661f2031802_9.scope = .yes ∧
    e.identity check_2661f2031802_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2661f2031802_9.office check_2661f2031802_9.task = .yes ∧
    e.recorded check_2661f2031802_9.office check_2661f2031802_9.task = .yes ∧ routeCheck check_2661f2031802_9.route e = .yes :=
  completed_iff check_2661f2031802_9 e
example : tests check_2661f2031802_9 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第十八条（节选）　县、自治县、不设区的市、市辖区、乡、民族乡、镇人民代表大会少数民族代表候选人名单，由选举委员会根据较多数选民意见、当地民族构成情况和各民族都能有适当数量代表的原则确定。
指定主体实际经办的核对
-/
def check_2661f2031802_18 : Rule :=
  ⟨"县、自治县、不设区的市、市辖区、乡、民族乡、镇人民代表大会少数民族代表候选人名单，由", "选举委员会", "根据较多数选民意见、当地民族构成情况和各民族都能有适当数量代表的原则确定", .routine⟩
theorem rule_2661f2031802_18 (e : Evidence) :
    completed check_2661f2031802_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_2661f2031802_18.scope = .yes ∧
    e.identity check_2661f2031802_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2661f2031802_18.office check_2661f2031802_18.task = .yes ∧
    e.recorded check_2661f2031802_18.office check_2661f2031802_18.task = .yes ∧ routeCheck check_2661f2031802_18.route e = .yes :=
  completed_iff check_2661f2031802_18 e
example : tests check_2661f2031802_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十六条（节选）　主体功能区规划由自治区人民政府发展和改革部门组织有关部门编制。
指定主体实际经办的核对
-/
def check_5d7268523e8a_16 : Rule :=
  ⟨"主体功能区规划由", "自治区人民政府发展和改革部门", "组织有关部门编制", .routine⟩
theorem rule_5d7268523e8a_16 (e : Evidence) :
    completed check_5d7268523e8a_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_5d7268523e8a_16.scope = .yes ∧
    e.identity check_5d7268523e8a_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5d7268523e8a_16.office check_5d7268523e8a_16.task = .yes ∧
    e.recorded check_5d7268523e8a_16.office check_5d7268523e8a_16.task = .yes ∧ routeCheck check_5d7268523e8a_16.route e = .yes :=
  completed_iff check_5d7268523e8a_16 e
example : tests check_5d7268523e8a_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十八条（节选）　区域规划由区域规划所在地的共同上一级人民政府发展和改革部门组织有关部门和区域内县级以上人民政府编制。
指定主体实际经办的核对
-/
def check_5d7268523e8a_18 : Rule :=
  ⟨"区域规划由", "区域规划所在地的共同上一级人民政府发展和改革部门", "组织有关部门和区域内县级以上人民政府编制", .routine⟩
theorem rule_5d7268523e8a_18 (e : Evidence) :
    completed check_5d7268523e8a_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_5d7268523e8a_18.scope = .yes ∧
    e.identity check_5d7268523e8a_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5d7268523e8a_18.office check_5d7268523e8a_18.task = .yes ∧
    e.recorded check_5d7268523e8a_18.office check_5d7268523e8a_18.task = .yes ∧ routeCheck check_5d7268523e8a_18.route e = .yes :=
  completed_iff check_5d7268523e8a_18 e
example : tests check_5d7268523e8a_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第二十二条（节选）　发展规划草案在衔接中不能达成一致意见的，视不同情况，由同级人民政府、上一级人民政府发展和改革部门或者上一级人民政府予以协调。
指定主体实际经办的核对
-/
def check_5d7268523e8a_22 : Rule :=
  ⟨"发展规划草案在衔接中不能达成一致意见的，视不同情况，由", "同级人民政府、上一级人民政府发展和改革部门或者上一级人民政府", "予以协调", .routine⟩
theorem rule_5d7268523e8a_22 (e : Evidence) :
    completed check_5d7268523e8a_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_5d7268523e8a_22.scope = .yes ∧
    e.identity check_5d7268523e8a_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5d7268523e8a_22.office check_5d7268523e8a_22.task = .yes ∧
    e.recorded check_5d7268523e8a_22.office check_5d7268523e8a_22.task = .yes ∧ routeCheck check_5d7268523e8a_22.route e = .yes :=
  completed_iff check_5d7268523e8a_22 e
example : tests check_5d7268523e8a_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第二十八条（节选）　主体功能区规划由自治区发展和改革部门报送自治区人民政府批准。
指定主体实际经办的核对
-/
def check_5d7268523e8a_28 : Rule :=
  ⟨"主体功能区规划由", "自治区发展和改革部门", "报送自治区人民政府批准", .routine⟩
theorem rule_5d7268523e8a_28 (e : Evidence) :
    completed check_5d7268523e8a_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_5d7268523e8a_28.scope = .yes ∧
    e.identity check_5d7268523e8a_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5d7268523e8a_28.office check_5d7268523e8a_28.task = .yes ∧
    e.recorded check_5d7268523e8a_28.office check_5d7268523e8a_28.task = .yes ∧ routeCheck check_5d7268523e8a_28.route e = .yes :=
  completed_iff check_5d7268523e8a_28 e
example : tests check_5d7268523e8a_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第五条（节选）　财政、商务、自然资源、交通运输、文化和旅游、市场监督管理等部门按照各自职责，负责口岸经济发展促进相关工作。
指定主体实际经办的核对
-/
def check_a60e4d438bfa_5 : Rule :=
  ⟨"财政、商务、自然资源、交通运输、文化和旅游、市场监督管理等部门", "财政、商务、自然资源、交通运输、文化和旅游、市场监督管理等部门", "按照各自职责，负责口岸经济发展促进相关工作", .routine⟩
theorem rule_a60e4d438bfa_5 (e : Evidence) :
    completed check_a60e4d438bfa_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a60e4d438bfa_5.scope = .yes ∧
    e.identity check_a60e4d438bfa_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a60e4d438bfa_5.office check_a60e4d438bfa_5.task = .yes ∧
    e.recorded check_a60e4d438bfa_5.office check_a60e4d438bfa_5.task = .yes ∧ routeCheck check_a60e4d438bfa_5.route e = .yes :=
  completed_iff check_a60e4d438bfa_5 e
example : tests check_a60e4d438bfa_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十六条（节选）　鼓励金融机构根据国家有关规定，开展口岸经济相关金融产品、业务和风险防控等方面的创新，加强面向共建“一带一路”国家的跨境结算和投融资服务，推进人民币跨境使用，为企业提供金融支持。
指定主体实际经办的核对
-/
def check_a60e4d438bfa_36 : Rule :=
  ⟨"鼓励金融机构", "鼓励金融机构", "根据国家有关规定，开展口岸经济相关金融产品、业务和风险防控等方面的创新，加强面向共建“一带一路”国家的跨境结算和投融资服务，推进人民币跨境使用，为企业提供金融支持", .routine⟩
theorem rule_a60e4d438bfa_36 (e : Evidence) :
    completed check_a60e4d438bfa_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_a60e4d438bfa_36.scope = .yes ∧
    e.identity check_a60e4d438bfa_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a60e4d438bfa_36.office check_a60e4d438bfa_36.task = .yes ∧
    e.recorded check_a60e4d438bfa_36.office check_a60e4d438bfa_36.task = .yes ∧ routeCheck check_a60e4d438bfa_36.route e = .yes :=
  completed_iff check_a60e4d438bfa_36 e
example : tests check_a60e4d438bfa_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五条（节选）　自治区人民政府司法行政部门负责全区司法鉴定机构、司法鉴定人的登记管理以及司法鉴定活动的指导和监督。
指定主体实际经办的核对
-/
def check_4a59f2d6ac94_5 : Rule :=
  ⟨"自治区人民政府司法行政部门", "自治区人民政府司法行政部门", "负责全区司法鉴定机构、司法鉴定人的登记管理以及司法鉴定活动的指导和监督", .routine⟩
theorem rule_4a59f2d6ac94_5 (e : Evidence) :
    completed check_4a59f2d6ac94_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a59f2d6ac94_5.scope = .yes ∧
    e.identity check_4a59f2d6ac94_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a59f2d6ac94_5.office check_4a59f2d6ac94_5.task = .yes ∧
    e.recorded check_4a59f2d6ac94_5.office check_4a59f2d6ac94_5.task = .yes ∧ routeCheck check_4a59f2d6ac94_5.route e = .yes :=
  completed_iff check_4a59f2d6ac94_5 e
example : tests check_4a59f2d6ac94_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十二条（节选）　鉴定人从事司法鉴定业务，由所在的司法鉴定机构统一接受委托。
指定主体实际经办的核对
-/
def check_4a59f2d6ac94_32 : Rule :=
  ⟨"鉴定人从事司法鉴定业务，由", "所在的司法鉴定机构", "统一接受委托", .routine⟩
theorem rule_4a59f2d6ac94_32 (e : Evidence) :
    completed check_4a59f2d6ac94_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a59f2d6ac94_32.scope = .yes ∧
    e.identity check_4a59f2d6ac94_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a59f2d6ac94_32.office check_4a59f2d6ac94_32.task = .yes ∧
    e.recorded check_4a59f2d6ac94_32.office check_4a59f2d6ac94_32.task = .yes ∧ routeCheck check_4a59f2d6ac94_32.route e = .yes :=
  completed_iff check_4a59f2d6ac94_32 e
example : tests check_4a59f2d6ac94_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五十四条（节选）　自治区人民政府司法行政部门建立健全司法鉴定机构和司法鉴定人的考核评价机制，定期对司法鉴定机构、司法鉴定人的执业情况以及诚信状况等进行考核评价，并将结果向社会公开。
指定主体实际经办的核对
-/
def check_4a59f2d6ac94_54 : Rule :=
  ⟨"自治区人民政府司法行政部门", "自治区人民政府司法行政部门", "建立健全司法鉴定机构和司法鉴定人的考核评价机制，定期对司法鉴定机构、司法鉴定人的执业情况以及诚信状况等进行考核评价，并将结果向社会公开", .routine⟩
theorem rule_4a59f2d6ac94_54 (e : Evidence) :
    completed check_4a59f2d6ac94_54 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a59f2d6ac94_54.scope = .yes ∧
    e.identity check_4a59f2d6ac94_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a59f2d6ac94_54.office check_4a59f2d6ac94_54.task = .yes ∧
    e.recorded check_4a59f2d6ac94_54.office check_4a59f2d6ac94_54.task = .yes ∧ routeCheck check_4a59f2d6ac94_54.route e = .yes :=
  completed_iff check_4a59f2d6ac94_54 e
example : tests check_4a59f2d6ac94_54 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六十四条（节选）　其他国家机关和社会组织工作人员干预、阻挠司法鉴定机构和司法鉴定人依法开展司法鉴定活动，由其所在单位或者主管部门依法给予处理。
指定主体实际经办的核对
-/
def check_4a59f2d6ac94_64 : Rule :=
  ⟨"其他国家机关和社会组织工作人员干预、阻挠司法鉴定机构和司法鉴定人依法开展司法鉴定活动，由", "其所在单位或者主管部门", "依法给予处理", .routine⟩
theorem rule_4a59f2d6ac94_64 (e : Evidence) :
    completed check_4a59f2d6ac94_64 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a59f2d6ac94_64.scope = .yes ∧
    e.identity check_4a59f2d6ac94_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a59f2d6ac94_64.office check_4a59f2d6ac94_64.task = .yes ∧
    e.recorded check_4a59f2d6ac94_64.office check_4a59f2d6ac94_64.task = .yes ∧ routeCheck check_4a59f2d6ac94_64.route e = .yes :=
  completed_iff check_4a59f2d6ac94_64 e
example : tests check_4a59f2d6ac94_64 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第五条（节选）　自治区人民政府文物主管部门负责对交河故城遗址保护工作实施监督管理。
指定主体实际经办的核对
-/
def check_06d78f834f30_5 : Rule :=
  ⟨"自治区人民政府文物主管部门", "自治区人民政府文物主管部门", "负责对交河故城遗址保护工作实施监督管理", .routine⟩
theorem rule_06d78f834f30_5 (e : Evidence) :
    completed check_06d78f834f30_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_06d78f834f30_5.scope = .yes ∧
    e.identity check_06d78f834f30_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_06d78f834f30_5.office check_06d78f834f30_5.task = .yes ∧
    e.recorded check_06d78f834f30_5.office check_06d78f834f30_5.task = .yes ∧ routeCheck check_06d78f834f30_5.route e = .yes :=
  completed_iff check_06d78f834f30_5 e
example : tests check_06d78f834f30_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十七条（节选）　喀什市人民政府组织有关部门制定喀什古城保护范围内交通安全管理方案，交通运输主管部门、住房和城乡建设主管部门、喀什古城保护管理机构负责完善公共交通服务设施，共同为居民、游客、经营户、驻地单位等提供交通便民服务。
指定主体实际经办的核对
-/
def check_57cd084872b5_17 : Rule :=
  ⟨"喀什市人民政府", "喀什市人民政府", "组织有关部门制定喀什古城保护范围内交通安全管理方案，交通运输主管部门、住房和城乡建设主管部门、喀什古城保护管理机构负责完善公共交通服务设施，共同为居民、游客、经营户、驻地单位等提供交通便民服务", .routine⟩
theorem rule_57cd084872b5_17 (e : Evidence) :
    completed check_57cd084872b5_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_57cd084872b5_17.scope = .yes ∧
    e.identity check_57cd084872b5_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_57cd084872b5_17.office check_57cd084872b5_17.task = .yes ∧
    e.recorded check_57cd084872b5_17.office check_57cd084872b5_17.task = .yes ∧ routeCheck check_57cd084872b5_17.route e = .yes :=
  completed_iff check_57cd084872b5_17 e
example : tests check_57cd084872b5_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二十条（节选）　鼓励和支持各类协会制定喀什古城民宿客栈、旅拍（美拍）、饭店餐厅、文化演艺、文创旅游商品商店的服务公约，规范经营行为。
指定主体实际经办的核对
-/
def check_57cd084872b5_20 : Rule :=
  ⟨"鼓励和支持各类协会", "鼓励和支持各类协会", "制定喀什古城民宿客栈、旅拍（美拍）、饭店餐厅、文化演艺、文创旅游商品商店的服务公约，规范经营行为", .routine⟩
theorem rule_57cd084872b5_20 (e : Evidence) :
    completed check_57cd084872b5_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_57cd084872b5_20.scope = .yes ∧
    e.identity check_57cd084872b5_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_57cd084872b5_20.office check_57cd084872b5_20.task = .yes ∧
    e.recorded check_57cd084872b5_20.office check_57cd084872b5_20.task = .yes ∧ routeCheck check_57cd084872b5_20.route e = .yes :=
  completed_iff check_57cd084872b5_20 e
example : tests check_57cd084872b5_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十五条（节选）　因工程建设等人为活动引发的地质灾害，由责任单位承担治理责任。
指定主体实际经办的核对
-/
def check_0f91cdb3f4e2_25 : Rule :=
  ⟨"因工程建设等人为活动引发的地质灾害，由", "责任单位", "承担治理责任", .routine⟩
theorem rule_0f91cdb3f4e2_25 (e : Evidence) :
    completed check_0f91cdb3f4e2_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_0f91cdb3f4e2_25.scope = .yes ∧
    e.identity check_0f91cdb3f4e2_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0f91cdb3f4e2_25.office check_0f91cdb3f4e2_25.task = .yes ∧
    e.recorded check_0f91cdb3f4e2_25.office check_0f91cdb3f4e2_25.task = .yes ∧ routeCheck check_0f91cdb3f4e2_25.route e = .yes :=
  completed_iff check_0f91cdb3f4e2_25 e
example : tests check_0f91cdb3f4e2_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十四条（节选）　自治区人民政府自然资源主管部门根据监测资料编制地质环境状况报告，纳入自治区生态环境状况公报。
指定主体实际经办的核对
-/
def check_5338eb723ebe_14 : Rule :=
  ⟨"自治区人民政府自然资源主管部门", "自治区人民政府自然资源主管部门", "根据监测资料编制地质环境状况报告，纳入自治区生态环境状况公报", .routine⟩
theorem rule_5338eb723ebe_14 (e : Evidence) :
    completed check_5338eb723ebe_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_5338eb723ebe_14.scope = .yes ∧
    e.identity check_5338eb723ebe_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5338eb723ebe_14.office check_5338eb723ebe_14.task = .yes ∧
    e.recorded check_5338eb723ebe_14.office check_5338eb723ebe_14.task = .yes ∧ routeCheck check_5338eb723ebe_14.route e = .yes :=
  completed_iff check_5338eb723ebe_14 e
example : tests check_5338eb723ebe_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二十九条（节选）　具体收费标准由自治区人民政府价格主管部门制定、调整。
指定主体实际经办的核对
-/
def check_9305dbd0e8f0_29 : Rule :=
  ⟨"具体收费标准由", "自治区人民政府价格主管部门", "制定、调整", .routine⟩
theorem rule_9305dbd0e8f0_29 (e : Evidence) :
    completed check_9305dbd0e8f0_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_9305dbd0e8f0_29.scope = .yes ∧
    e.identity check_9305dbd0e8f0_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9305dbd0e8f0_29.office check_9305dbd0e8f0_29.task = .yes ∧
    e.recorded check_9305dbd0e8f0_29.office check_9305dbd0e8f0_29.task = .yes ∧ routeCheck check_9305dbd0e8f0_29.route e = .yes :=
  completed_iff check_9305dbd0e8f0_29 e
example : tests check_9305dbd0e8f0_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十五条（节选）　因异议登记对房屋权利人产生的不利后果，由异议登记申请人承担。
指定主体实际经办的核对
-/
def check_9305dbd0e8f0_55 : Rule :=
  ⟨"因异议登记对房屋权利人产生的不利后果，由", "异议登记申请人", "承担", .routine⟩
theorem rule_9305dbd0e8f0_55 (e : Evidence) :
    completed check_9305dbd0e8f0_55 e = true ↔ e.sameMatter = true ∧ e.conditions check_9305dbd0e8f0_55.scope = .yes ∧
    e.identity check_9305dbd0e8f0_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9305dbd0e8f0_55.office check_9305dbd0e8f0_55.task = .yes ∧
    e.recorded check_9305dbd0e8f0_55.office check_9305dbd0e8f0_55.task = .yes ∧ routeCheck check_9305dbd0e8f0_55.route e = .yes :=
  completed_iff check_9305dbd0e8f0_55 e
example : tests check_9305dbd0e8f0_55 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十五条（节选）　接管期间，因保障正常供热所产生的费用，由被接管单位承担。
指定主体实际经办的核对
-/
def check_ce80f8961a30_35 : Rule :=
  ⟨"接管期间，因保障正常供热所产生的费用，由", "被接管单位", "承担", .routine⟩
theorem rule_ce80f8961a30_35 (e : Evidence) :
    completed check_ce80f8961a30_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_ce80f8961a30_35.scope = .yes ∧
    e.identity check_ce80f8961a30_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ce80f8961a30_35.office check_ce80f8961a30_35.task = .yes ∧
    e.recorded check_ce80f8961a30_35.office check_ce80f8961a30_35.task = .yes ∧ routeCheck check_ce80f8961a30_35.route e = .yes :=
  completed_iff check_ce80f8961a30_35 e
example : tests check_ce80f8961a30_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第五条（节选）　自治区人民政府住房城乡建设主管部门负责全区城镇生活垃圾的监督管理工作。
指定主体实际经办的核对
-/
def check_75d4392dc205_5 : Rule :=
  ⟨"自治区人民政府住房城乡建设主管部门", "自治区人民政府住房城乡建设主管部门", "负责全区城镇生活垃圾的监督管理工作", .routine⟩
theorem rule_75d4392dc205_5 (e : Evidence) :
    completed check_75d4392dc205_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_75d4392dc205_5.scope = .yes ∧
    e.identity check_75d4392dc205_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_75d4392dc205_5.office check_75d4392dc205_5.task = .yes ∧
    e.recorded check_75d4392dc205_5.office check_75d4392dc205_5.task = .yes ∧ routeCheck check_75d4392dc205_5.route e = .yes :=
  completed_iff check_75d4392dc205_5 e
example : tests check_75d4392dc205_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十条（节选）　不能确定管理责任人的，由所在地镇人民政府、街道办事处确定，并在责任区域公示。
指定主体实际经办的核对
-/
def check_75d4392dc205_30 : Rule :=
  ⟨"不能确定管理责任人的，由", "所在地镇人民政府、街道办事处", "确定，并在责任区域公示", .routine⟩
theorem rule_75d4392dc205_30 (e : Evidence) :
    completed check_75d4392dc205_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_75d4392dc205_30.scope = .yes ∧
    e.identity check_75d4392dc205_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_75d4392dc205_30.office check_75d4392dc205_30.task = .yes ∧
    e.recorded check_75d4392dc205_30.office check_75d4392dc205_30.task = .yes ∧ routeCheck check_75d4392dc205_30.route e = .yes :=
  completed_iff check_75d4392dc205_30 e
example : tests check_75d4392dc205_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十五条（节选）　塔里木河干流和主要源流水量调度，由塔管局组织实施。
指定主体实际经办的核对
-/
def check_8786994bacf9_25 : Rule :=
  ⟨"塔里木河干流和主要源流水量调度，由", "塔管局组织", "实施", .routine⟩
theorem rule_8786994bacf9_25 (e : Evidence) :
    completed check_8786994bacf9_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_8786994bacf9_25.scope = .yes ∧
    e.identity check_8786994bacf9_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8786994bacf9_25.office check_8786994bacf9_25.task = .yes ∧
    e.recorded check_8786994bacf9_25.office check_8786994bacf9_25.task = .yes ∧ routeCheck check_8786994bacf9_25.route e = .yes :=
  completed_iff check_8786994bacf9_25 e
example : tests check_8786994bacf9_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十九条（节选）　在塔里木河干流和主要源流取用水（含火力发电、旅游开发、水产养殖、育苇等）的，由塔管局及其直属流域管理机构按照分工权限实施取水许可，征收水资源费。
指定主体实际经办的核对
-/
def check_8786994bacf9_29 : Rule :=
  ⟨"在塔里木河干流和主要源流取用水（含火力发电、旅游开发、水产养殖、育苇等）的，由", "塔管局及其直属流域管理机构", "按照分工权限实施取水许可，征收水资源费", .routine⟩
theorem rule_8786994bacf9_29 (e : Evidence) :
    completed check_8786994bacf9_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_8786994bacf9_29.scope = .yes ∧
    e.identity check_8786994bacf9_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8786994bacf9_29.office check_8786994bacf9_29.task = .yes ∧
    e.recorded check_8786994bacf9_29.office check_8786994bacf9_29.task = .yes ∧ routeCheck check_8786994bacf9_29.route e = .yes :=
  completed_iff check_8786994bacf9_29 e
example : tests check_8786994bacf9_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十二条（节选）　塔里木河干流和主要源流的水域纳污能力，由塔管局组织核定。
指定主体实际经办的核对
-/
def check_8786994bacf9_32 : Rule :=
  ⟨"塔里木河干流和主要源流的水域纳污能力，由", "塔管局组织", "核定", .routine⟩
theorem rule_8786994bacf9_32 (e : Evidence) :
    completed check_8786994bacf9_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_8786994bacf9_32.scope = .yes ∧
    e.identity check_8786994bacf9_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8786994bacf9_32.office check_8786994bacf9_32.task = .yes ∧
    e.recorded check_8786994bacf9_32.office check_8786994bacf9_32.task = .yes ∧ routeCheck check_8786994bacf9_32.route e = .yes :=
  completed_iff check_8786994bacf9_32 e
example : tests check_8786994bacf9_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十七条（节选）　在其他源流的河道管理和保护范围内建设工程的，工程建设方案和洪水影响评价报告由有关水行政主管部门或者流域管理机构审查同意。
指定主体实际经办的核对
-/
def check_8786994bacf9_37 : Rule :=
  ⟨"在其他源流的河道管理和保护范围内建设工程的，工程建设方案和洪水影响评价报告由", "有关水行政主管部门或者流域管理机构", "审查同意", .routine⟩
theorem rule_8786994bacf9_37 (e : Evidence) :
    completed check_8786994bacf9_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_8786994bacf9_37.scope = .yes ∧
    e.identity check_8786994bacf9_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8786994bacf9_37.office check_8786994bacf9_37.task = .yes ∧
    e.recorded check_8786994bacf9_37.office check_8786994bacf9_37.task = .yes ∧ routeCheck check_8786994bacf9_37.route e = .yes :=
  completed_iff check_8786994bacf9_37 e
example : tests check_8786994bacf9_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十九条（节选）　其他源流上开办生产建设项目的水土保持方案，由流域内水行政主管部门按照有关规定审批。
指定主体实际经办的核对
-/
def check_8786994bacf9_39 : Rule :=
  ⟨"其他源流上开办生产建设项目的水土保持方案，由", "流域内水行政主管部门", "按照有关规定审批", .routine⟩
theorem rule_8786994bacf9_39 (e : Evidence) :
    completed check_8786994bacf9_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_8786994bacf9_39.scope = .yes ∧
    e.identity check_8786994bacf9_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8786994bacf9_39.office check_8786994bacf9_39.task = .yes ∧
    e.recorded check_8786994bacf9_39.office check_8786994bacf9_39.task = .yes ∧ routeCheck check_8786994bacf9_39.route e = .yes :=
  completed_iff check_8786994bacf9_39 e
example : tests check_8786994bacf9_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第十三条（节选）　自治区人民政府按照国家规定，控制或者削减自治区的重点大气污染物排放总量。
指定主体实际经办的核对
-/
def check_651d17aa03ad_13 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "按照国家规定，控制或者削减自治区的重点大气污染物排放总量", .routine⟩
theorem rule_651d17aa03ad_13 (e : Evidence) :
    completed check_651d17aa03ad_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_651d17aa03ad_13.scope = .yes ∧
    e.identity check_651d17aa03ad_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_651d17aa03ad_13.office check_651d17aa03ad_13.task = .yes ∧
    e.recorded check_651d17aa03ad_13.office check_651d17aa03ad_13.task = .yes ∧ routeCheck check_651d17aa03ad_13.route e = .yes :=
  completed_iff check_651d17aa03ad_13 e
example : tests check_651d17aa03ad_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二十五条（节选）　城市人民政府根据大气环境质量改善要求，划定并公布高污染燃料禁燃区，并逐步扩大高污染燃料禁燃区范围。
指定主体实际经办的核对
-/
def check_651d17aa03ad_25 : Rule :=
  ⟨"城市人民政府", "城市人民政府", "根据大气环境质量改善要求，划定并公布高污染燃料禁燃区，并逐步扩大高污染燃料禁燃区范围", .routine⟩
theorem rule_651d17aa03ad_25 (e : Evidence) :
    completed check_651d17aa03ad_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_651d17aa03ad_25.scope = .yes ∧
    e.identity check_651d17aa03ad_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_651d17aa03ad_25.office check_651d17aa03ad_25.task = .yes ∧
    e.recorded check_651d17aa03ad_25.office check_651d17aa03ad_25.task = .yes ∧ routeCheck check_651d17aa03ad_25.route e = .yes :=
  completed_iff check_651d17aa03ad_25 e
example : tests check_651d17aa03ad_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十五条（节选）　自治区人民政府根据重点区域经济社会发展和大气环境承载力，制定重点区域大气污染联防联控防治行动计划，明确控制目标，优化产业结构和布局，强化大气污染物综合治理，推广清洁能源，发展绿色交通，提出重点防治任务和措施，促进重点区域大气环境质量改善。
指定主体实际经办的核对
-/
def check_651d17aa03ad_55 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "根据重点区域经济社会发展和大气环境承载力，制定重点区域大气污染联防联控防治行动计划，明确控制目标，优化产业结构和布局，强化大气污染物综合治理，推广清洁能源，发展绿色交通，提出重点防治任务和措施，促进重点区域大气环境质量改善", .routine⟩
theorem rule_651d17aa03ad_55 (e : Evidence) :
    completed check_651d17aa03ad_55 e = true ↔ e.sameMatter = true ∧ e.conditions check_651d17aa03ad_55.scope = .yes ∧
    e.identity check_651d17aa03ad_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_651d17aa03ad_55.office check_651d17aa03ad_55.task = .yes ∧
    e.recorded check_651d17aa03ad_55.office check_651d17aa03ad_55.task = .yes ∧ routeCheck check_651d17aa03ad_55.route e = .yes :=
  completed_iff check_651d17aa03ad_55 e
example : tests check_651d17aa03ad_55 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第五条（节选）　自治区人民政府对天山自然遗产地保护与管理工作实行统一领导，具体工作由自治区林业和草原行政主管部门组织实施。
指定主体实际经办的核对
-/
def check_9ad033b7f82c_5 : Rule :=
  ⟨"自治区人民政府对天山自然遗产地保护与管理工作实行统一领导，具体工作由", "自治区林业和草原行政主管部门", "组织实施", .routine⟩
theorem rule_9ad033b7f82c_5 (e : Evidence) :
    completed check_9ad033b7f82c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ad033b7f82c_5.scope = .yes ∧
    e.identity check_9ad033b7f82c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ad033b7f82c_5.office check_9ad033b7f82c_5.task = .yes ∧
    e.recorded check_9ad033b7f82c_5.office check_9ad033b7f82c_5.task = .yes ∧ routeCheck check_9ad033b7f82c_5.route e = .yes :=
  completed_iff check_9ad033b7f82c_5 e
example : tests check_9ad033b7f82c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第八条（节选）　其他有关部门在各自职责范围内对有关行业、领域的安全生产工作实施监督管理。
指定主体实际经办的核对
-/
def check_f852ae56985f_8 : Rule :=
  ⟨"其他有关部门", "其他有关部门", "在各自职责范围内对有关行业、领域的安全生产工作实施监督管理", .routine⟩
theorem rule_f852ae56985f_8 (e : Evidence) :
    completed check_f852ae56985f_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_f852ae56985f_8.scope = .yes ∧
    e.identity check_f852ae56985f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f852ae56985f_8.office check_f852ae56985f_8.task = .yes ∧
    e.recorded check_f852ae56985f_8.office check_f852ae56985f_8.task = .yes ∧ routeCheck check_f852ae56985f_8.route e = .yes :=
  completed_iff check_f852ae56985f_8 e
example : tests check_f852ae56985f_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第九条（节选）　生产经营单位的工会依法组织职工参加本单位安全生产工作的民主管理和民主监督。
指定主体实际经办的核对
-/
def check_f852ae56985f_9 : Rule :=
  ⟨"生产经营单位的工会", "生产经营单位的工会", "依法组织职工参加本单位安全生产工作的民主管理和民主监督", .routine⟩
theorem rule_f852ae56985f_9 (e : Evidence) :
    completed check_f852ae56985f_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_f852ae56985f_9.scope = .yes ∧
    e.identity check_f852ae56985f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f852ae56985f_9.office check_f852ae56985f_9.task = .yes ∧
    e.recorded check_f852ae56985f_9.office check_f852ae56985f_9.task = .yes ∧ routeCheck check_f852ae56985f_9.route e = .yes :=
  completed_iff check_f852ae56985f_9 e
example : tests check_f852ae56985f_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十条（节选）　生产经营单位主要负责人对年度安全生产报告情况的真实性负责。
指定主体实际经办的核对
-/
def check_f852ae56985f_30 : Rule :=
  ⟨"生产经营单位主要负责人", "生产经营单位主要负责人", "对年度安全生产报告情况的真实性负责", .routine⟩
theorem rule_f852ae56985f_30 (e : Evidence) :
    completed check_f852ae56985f_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_f852ae56985f_30.scope = .yes ∧
    e.identity check_f852ae56985f_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f852ae56985f_30.office check_f852ae56985f_30.task = .yes ∧
    e.recorded check_f852ae56985f_30.office check_f852ae56985f_30.task = .yes ∧ routeCheck check_f852ae56985f_30.route e = .yes :=
  completed_iff check_f852ae56985f_30 e
example : tests check_f852ae56985f_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第七条（节选）　自治区人民政府统计机构会同有关部门建立健全中小企业统计监测和分析制度，为中小企业扶持政策的制定与调整提供决策参考。
指定主体共同办理的核对
-/
def check_161f631e2ab9_7 : Rule :=
  ⟨"自治区人民政府统计机构", "自治区人民政府统计机构", "会同有关部门建立健全中小企业统计监测和分析制度，为中小企业扶持政策的制定与调整提供决策参考", .coordination⟩
theorem rule_161f631e2ab9_7 (e : Evidence) :
    completed check_161f631e2ab9_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_161f631e2ab9_7.scope = .yes ∧
    e.identity check_161f631e2ab9_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_161f631e2ab9_7.office check_161f631e2ab9_7.task = .yes ∧
    e.recorded check_161f631e2ab9_7.office check_161f631e2ab9_7.task = .yes ∧ routeCheck check_161f631e2ab9_7.route e = .yes :=
  completed_iff check_161f631e2ab9_7 e
example : tests check_161f631e2ab9_7 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第十二条（节选）　自治区人民政府设立中小企业发展基金，主要用于引导和带动社会资金支持初创期中小企业，促进创业创新。
指定主体实际经办的核对
-/
def check_161f631e2ab9_12 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "设立中小企业发展基金，主要用于引导和带动社会资金支持初创期中小企业，促进创业创新", .routine⟩
theorem rule_161f631e2ab9_12 (e : Evidence) :
    completed check_161f631e2ab9_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_161f631e2ab9_12.scope = .yes ∧
    e.identity check_161f631e2ab9_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_161f631e2ab9_12.office check_161f631e2ab9_12.task = .yes ∧
    e.recorded check_161f631e2ab9_12.office check_161f631e2ab9_12.task = .yes ∧ routeCheck check_161f631e2ab9_12.route e = .yes :=
  completed_iff check_161f631e2ab9_12 e
example : tests check_161f631e2ab9_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十一条（节选）　鼓励金融机构对已经办理信用担保的中小企业优先给予金融支持。
指定主体实际经办的核对
-/
def check_161f631e2ab9_21 : Rule :=
  ⟨"鼓励金融机构", "鼓励金融机构", "对已经办理信用担保的中小企业优先给予金融支持", .routine⟩
theorem rule_161f631e2ab9_21 (e : Evidence) :
    completed check_161f631e2ab9_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_161f631e2ab9_21.scope = .yes ∧
    e.identity check_161f631e2ab9_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_161f631e2ab9_21.office check_161f631e2ab9_21.task = .yes ∧
    e.recorded check_161f631e2ab9_21.office check_161f631e2ab9_21.task = .yes ∧ routeCheck check_161f631e2ab9_21.route e = .yes :=
  completed_iff check_161f631e2ab9_21 e
example : tests check_161f631e2ab9_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十二条（节选）　鼓励中小企业开展技术、产品、质量、管理模式、商业模式创新，建立健全研发管理制度，加强关键技术攻关和关键产品研发，引导中小企业向专精特新方向发展。
指定主体实际经办的核对
-/
def check_161f631e2ab9_32 : Rule :=
  ⟨"鼓励中小企业", "鼓励中小企业", "开展技术、产品、质量、管理模式、商业模式创新，建立健全研发管理制度，加强关键技术攻关和关键产品研发，引导中小企业向专精特新方向发展", .routine⟩
theorem rule_161f631e2ab9_32 (e : Evidence) :
    completed check_161f631e2ab9_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_161f631e2ab9_32.scope = .yes ∧
    e.identity check_161f631e2ab9_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_161f631e2ab9_32.office check_161f631e2ab9_32.task = .yes ∧
    e.recorded check_161f631e2ab9_32.office check_161f631e2ab9_32.task = .yes ∧ routeCheck check_161f631e2ab9_32.route e = .yes :=
  completed_iff check_161f631e2ab9_32 e
example : tests check_161f631e2ab9_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二十四条（节选）　鼓励和支持金融机构根据国家产业政策开发科技成果转化相关贷款产品，开展知识产权质押融资、股权质押贷款等业务，为科技成果转化提供金融支持。
指定主体实际经办的核对
-/
def check_949a73e321a1_24 : Rule :=
  ⟨"鼓励和支持金融机构", "鼓励和支持金融机构", "根据国家产业政策开发科技成果转化相关贷款产品，开展知识产权质押融资、股权质押贷款等业务，为科技成果转化提供金融支持", .routine⟩
theorem rule_949a73e321a1_24 (e : Evidence) :
    completed check_949a73e321a1_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_949a73e321a1_24.scope = .yes ∧
    e.identity check_949a73e321a1_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_949a73e321a1_24.office check_949a73e321a1_24.task = .yes ∧
    e.recorded check_949a73e321a1_24.office check_949a73e321a1_24.task = .yes ∧ routeCheck check_949a73e321a1_24.route e = .yes :=
  completed_iff check_949a73e321a1_24 e
example : tests check_949a73e321a1_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第三十四条（节选）　鼓励企业建立健全科技成果转化激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化。
指定主体实际经办的核对
-/
def check_949a73e321a1_34 : Rule :=
  ⟨"鼓励企业", "鼓励企业", "建立健全科技成果转化激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化", .routine⟩
theorem rule_949a73e321a1_34 (e : Evidence) :
    completed check_949a73e321a1_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_949a73e321a1_34.scope = .yes ∧
    e.identity check_949a73e321a1_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_949a73e321a1_34.office check_949a73e321a1_34.task = .yes ∧
    e.recorded check_949a73e321a1_34.office check_949a73e321a1_34.task = .yes ∧ routeCheck check_949a73e321a1_34.route e = .yes :=
  completed_iff check_949a73e321a1_34 e
example : tests check_949a73e321a1_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第四条（节选）　自治区人民政府交通运输主管部门负责自治区行政区域内公路工作。
指定主体实际经办的核对
-/
def check_abedd4760fa5_4 : Rule :=
  ⟨"自治区人民政府交通运输主管部门", "自治区人民政府交通运输主管部门", "负责自治区行政区域内公路工作", .routine⟩
theorem rule_abedd4760fa5_4 (e : Evidence) :
    completed check_abedd4760fa5_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_abedd4760fa5_4.scope = .yes ∧
    e.identity check_abedd4760fa5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_abedd4760fa5_4.office check_abedd4760fa5_4.task = .yes ∧
    e.recorded check_abedd4760fa5_4.office check_abedd4760fa5_4.task = .yes ∧ routeCheck check_abedd4760fa5_4.route e = .yes :=
  completed_iff check_abedd4760fa5_4 e
example : tests check_abedd4760fa5_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第二十八条（节选）　无通行卡（券）、持无效通行卡（券）或者倒换通行卡（券）的，由收费单位按照封闭路段内最远端的驶入站到本站的距离计收车辆通行费。
指定主体实际经办的核对
-/
def check_abedd4760fa5_28 : Rule :=
  ⟨"无通行卡（券）、持无效通行卡（券）或者倒换通行卡（券）的，由", "收费单位", "按照封闭路段内最远端的驶入站到本站的距离计收车辆通行费", .routine⟩
theorem rule_abedd4760fa5_28 (e : Evidence) :
    completed check_abedd4760fa5_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_abedd4760fa5_28.scope = .yes ∧
    e.identity check_abedd4760fa5_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_abedd4760fa5_28.office check_abedd4760fa5_28.task = .yes ∧
    e.recorded check_abedd4760fa5_28.office check_abedd4760fa5_28.task = .yes ∧ routeCheck check_abedd4760fa5_28.route e = .yes :=
  completed_iff check_abedd4760fa5_28 e
example : tests check_abedd4760fa5_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第四条（节选）　同级人民政府科学技术行政部门对农业技术推广工作进行指导。
指定主体实际经办的核对
-/
def check_66632dc0095a_4 : Rule :=
  ⟨"同级人民政府科学技术行政部门", "同级人民政府科学技术行政部门", "对农业技术推广工作进行指导", .routine⟩
theorem rule_66632dc0095a_4 (e : Evidence) :
    completed check_66632dc0095a_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_66632dc0095a_4.scope = .yes ∧
    e.identity check_66632dc0095a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_66632dc0095a_4.office check_66632dc0095a_4.task = .yes ∧
    e.recorded check_66632dc0095a_4.office check_66632dc0095a_4.task = .yes ∧ routeCheck check_66632dc0095a_4.route e = .yes :=
  completed_iff check_66632dc0095a_4 e
example : tests check_66632dc0095a_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第十七条（节选）　土地经营权流转合同示范文本由自治区农业农村主管部门制定。
指定主体实际经办的核对
-/
def check_1a0bd231b1a7_17 : Rule :=
  ⟨"土地经营权流转合同示范文本由", "自治区农业农村主管部门", "制定", .routine⟩
theorem rule_1a0bd231b1a7_17 (e : Evidence) :
    completed check_1a0bd231b1a7_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_1a0bd231b1a7_17.scope = .yes ∧
    e.identity check_1a0bd231b1a7_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1a0bd231b1a7_17.office check_1a0bd231b1a7_17.task = .yes ∧
    e.recorded check_1a0bd231b1a7_17.office check_1a0bd231b1a7_17.task = .yes ∧ routeCheck check_1a0bd231b1a7_17.route e = .yes :=
  completed_iff check_1a0bd231b1a7_17 e
example : tests check_1a0bd231b1a7_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十八条（节选）　鼓励农民专业合作社依法开展互助保险。
指定主体实际经办的核对
-/
def check_1bb28c7ffae0_28 : Rule :=
  ⟨"鼓励农民专业合作社", "鼓励农民专业合作社", "依法开展互助保险", .routine⟩
theorem rule_1bb28c7ffae0_28 (e : Evidence) :
    completed check_1bb28c7ffae0_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_1bb28c7ffae0_28.scope = .yes ∧
    e.identity check_1bb28c7ffae0_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1bb28c7ffae0_28.office check_1bb28c7ffae0_28.task = .yes ∧
    e.recorded check_1bb28c7ffae0_28.office check_1bb28c7ffae0_28.task = .yes ∧ routeCheck check_1bb28c7ffae0_28.route e = .yes :=
  completed_iff check_1bb28c7ffae0_28 e
example : tests check_1bb28c7ffae0_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六条（节选）　常务委员会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_6b08f83b555a_6 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_6b08f83b555a_6 (e : Evidence) :
    completed check_6b08f83b555a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_6.scope = .yes ∧
    e.identity check_6b08f83b555a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_6.office check_6b08f83b555a_6.task = .yes ∧
    e.recorded check_6b08f83b555a_6.office check_6b08f83b555a_6.task = .yes ∧ routeCheck check_6b08f83b555a_6.route e = .yes :=
  completed_iff check_6b08f83b555a_6 e
example : tests check_6b08f83b555a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十一条（节选）　常务委员会办事机构根据建议议题，拟定常务委员会年度监督工作计划草案，提请主任会议通过，印发常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院并向社会公布。
指定主体实际经办的核对
-/
def check_6b08f83b555a_11 : Rule :=
  ⟨"常务委员会办事机构", "常务委员会办事机构", "根据建议议题，拟定常务委员会年度监督工作计划草案，提请主任会议通过，印发常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院并向社会公布", .routine⟩
theorem rule_6b08f83b555a_11 (e : Evidence) :
    completed check_6b08f83b555a_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_11.scope = .yes ∧
    e.identity check_6b08f83b555a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_11.office check_6b08f83b555a_11.task = .yes ∧
    e.recorded check_6b08f83b555a_11.office check_6b08f83b555a_11.task = .yes ∧ routeCheck check_6b08f83b555a_11.route e = .yes :=
  completed_iff check_6b08f83b555a_11 e
example : tests check_6b08f83b555a_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十三条（节选）　监督工作计划由专门委员会或者常务委员会工作机构、办事机构具体组织实施。
指定主体实际经办的核对
-/
def check_6b08f83b555a_13 : Rule :=
  ⟨"监督工作计划由", "专门委员会或者常务委员会工作机构、办事机构具体组织", "实施", .routine⟩
theorem rule_6b08f83b555a_13 (e : Evidence) :
    completed check_6b08f83b555a_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_13.scope = .yes ∧
    e.identity check_6b08f83b555a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_13.office check_6b08f83b555a_13.task = .yes ∧
    e.recorded check_6b08f83b555a_13.office check_6b08f83b555a_13.task = .yes ∧ routeCheck check_6b08f83b555a_13.route e = .yes :=
  completed_iff check_6b08f83b555a_13 e
example : tests check_6b08f83b555a_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十四条（节选）　常务委员会按照年度监督工作计划安排听取和审议本级人民政府、监察委员会、人民法院和人民检察院的专项工作报告。
指定主体实际经办的核对
-/
def check_6b08f83b555a_14 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照年度监督工作计划安排听取和审议本级人民政府、监察委员会、人民法院和人民检察院的专项工作报告", .routine⟩
theorem rule_6b08f83b555a_14 (e : Evidence) :
    completed check_6b08f83b555a_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_14.scope = .yes ∧
    e.identity check_6b08f83b555a_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_14.office check_6b08f83b555a_14.task = .yes ∧
    e.recorded check_6b08f83b555a_14.office check_6b08f83b555a_14.task = .yes ∧ routeCheck check_6b08f83b555a_14.route e = .yes :=
  completed_iff check_6b08f83b555a_14 e
example : tests check_6b08f83b555a_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十七条（节选）　常务委员会制定国有资产管理情况监督五年规划和年度计划，每年听取和审议上一年度国有资产管理情况的专项报告和综合报告。
指定主体实际经办的核对
-/
def check_6b08f83b555a_27 : Rule :=
  ⟨"常务委员会", "常务委员会", "制定国有资产管理情况监督五年规划和年度计划，每年听取和审议上一年度国有资产管理情况的专项报告和综合报告", .routine⟩
theorem rule_6b08f83b555a_27 (e : Evidence) :
    completed check_6b08f83b555a_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_27.scope = .yes ∧
    e.identity check_6b08f83b555a_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_27.office check_6b08f83b555a_27.task = .yes ∧
    e.recorded check_6b08f83b555a_27.office check_6b08f83b555a_27.task = .yes ∧ routeCheck check_6b08f83b555a_27.route e = .yes :=
  completed_iff check_6b08f83b555a_27 e
example : tests check_6b08f83b555a_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十一条（节选）　常务委员会对金融工作进行监督，建立健全金融工作情况报告制度。
指定主体实际经办的核对
-/
def check_6b08f83b555a_31 : Rule :=
  ⟨"常务委员会", "常务委员会", "对金融工作进行监督，建立健全金融工作情况报告制度", .routine⟩
theorem rule_6b08f83b555a_31 (e : Evidence) :
    completed check_6b08f83b555a_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_31.scope = .yes ∧
    e.identity check_6b08f83b555a_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_31.office check_6b08f83b555a_31.task = .yes ∧
    e.recorded check_6b08f83b555a_31.office check_6b08f83b555a_31.task = .yes ∧ routeCheck check_6b08f83b555a_31.route e = .yes :=
  completed_iff check_6b08f83b555a_31 e
example : tests check_6b08f83b555a_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十六条（节选）　财政经济委员会或者常务委员会有关工作机构提出审查结果报告或者审查意见。
指定主体实际经办的核对
-/
def check_6b08f83b555a_36 : Rule :=
  ⟨"财政经济委员会或者常务委员会有关工作机构", "财政经济委员会或者常务委员会有关工作机构", "提出审查结果报告或者审查意见", .routine⟩
theorem rule_6b08f83b555a_36 (e : Evidence) :
    completed check_6b08f83b555a_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_36.scope = .yes ∧
    e.identity check_6b08f83b555a_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_36.office check_6b08f83b555a_36.task = .yes ∧
    e.recorded check_6b08f83b555a_36.office check_6b08f83b555a_36.task = .yes ∧ routeCheck check_6b08f83b555a_36.route e = .yes :=
  completed_iff check_6b08f83b555a_36 e
example : tests check_6b08f83b555a_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

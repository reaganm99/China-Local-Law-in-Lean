import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十一条（节选）　常务委员会按照精干、效能的原则，组织执法检查组。
指定主体实际经办的核对
-/
def check_6b08f83b555a_41 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照精干、效能的原则，组织执法检查组", .routine⟩
theorem rule_6b08f83b555a_41 (e : Evidence) :
    completed check_6b08f83b555a_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_41.scope = .yes ∧
    e.identity check_6b08f83b555a_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_41.office check_6b08f83b555a_41.task = .yes ∧
    e.recorded check_6b08f83b555a_41.office check_6b08f83b555a_41.task = .yes ∧ routeCheck check_6b08f83b555a_41.route e = .yes :=
  completed_iff check_6b08f83b555a_41 e
example : tests check_6b08f83b555a_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十七条（节选）　人民政府、监察委员会、人民法院或者人民检察院提出的撤职案，由主任会议决定提请常务委员会会议审议。
指定主体作出决定的核对
-/
def check_6b08f83b555a_67 : Rule :=
  ⟨"人民政府、监察委员会、人民法院或者人民检察院提出的撤职案，由", "主任会议", "决定提请常务委员会会议审议", .decision⟩
theorem rule_6b08f83b555a_67 (e : Evidence) :
    completed check_6b08f83b555a_67 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_67.scope = .yes ∧
    e.identity check_6b08f83b555a_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_67.office check_6b08f83b555a_67.task = .yes ∧
    e.recorded check_6b08f83b555a_67.office check_6b08f83b555a_67.task = .yes ∧ routeCheck check_6b08f83b555a_67.route e = .yes :=
  completed_iff check_6b08f83b555a_67 e
example : tests check_6b08f83b555a_67 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第七十四条（节选）　常务委员会的各项监督议题报告及审议意见，人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况或者执行决议情况的报告，由常务委员会办事机构负责通报本级人民代表大会代表并向社会公布。
指定主体实际经办的核对
-/
def check_6b08f83b555a_74 : Rule :=
  ⟨"常务委员会的各项监督议题报告及审议意见，人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况或者执行决议情况的报告，由", "常务委员会办事机构", "负责通报本级人民代表大会代表并向社会公布", .routine⟩
theorem rule_6b08f83b555a_74 (e : Evidence) :
    completed check_6b08f83b555a_74 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b08f83b555a_74.scope = .yes ∧
    e.identity check_6b08f83b555a_74.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b08f83b555a_74.office check_6b08f83b555a_74.task = .yes ∧
    e.recorded check_6b08f83b555a_74.office check_6b08f83b555a_74.task = .yes ∧ routeCheck check_6b08f83b555a_74.route e = .yes :=
  completed_iff check_6b08f83b555a_74 e
example : tests check_6b08f83b555a_74 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五条（节选）　发展和改革、财政、人力资源和社会保障、农业农村、生态环境、住房和城乡建设、水利、林草等有关部门按照各自职责，做好土地管理的相关工作。
指定主体实际经办的核对
-/
def check_07312b78c923_5 : Rule :=
  ⟨"发展和改革、财政、人力资源和社会保障、农业农村、生态环境、住房和城乡建设、水利、林草等有关部门", "发展和改革、财政、人力资源和社会保障、农业农村、生态环境、住房和城乡建设、水利、林草等有关部门", "按照各自职责，做好土地管理的相关工作", .routine⟩
theorem rule_07312b78c923_5 (e : Evidence) :
    completed check_07312b78c923_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_07312b78c923_5.scope = .yes ∧
    e.identity check_07312b78c923_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07312b78c923_5.office check_07312b78c923_5.task = .yes ∧
    e.recorded check_07312b78c923_5.office check_07312b78c923_5.task = .yes ∧ routeCheck check_07312b78c923_5.route e = .yes :=
  completed_iff check_07312b78c923_5 e
example : tests check_07312b78c923_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第八条（节选）　乡（镇）之间、县（市）之间、州、市（地）之间发生的争议，由其共同的上级人民政府处理。
指定主体实际经办的核对
-/
def check_07312b78c923_8 : Rule :=
  ⟨"乡（镇）之间、县（市）之间、州、市（地）之间发生的争议，由", "其共同的上级人民政府", "处理", .routine⟩
theorem rule_07312b78c923_8 (e : Evidence) :
    completed check_07312b78c923_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_07312b78c923_8.scope = .yes ∧
    e.identity check_07312b78c923_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07312b78c923_8.office check_07312b78c923_8.task = .yes ∧
    e.recorded check_07312b78c923_8.office check_07312b78c923_8.task = .yes ∧ routeCheck check_07312b78c923_8.route e = .yes :=
  completed_iff check_07312b78c923_8 e
example : tests check_07312b78c923_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二十一条（节选）　农用地转用方案由设区的市、县（市）人民政府组织自然资源等部门拟订。
指定主体实际经办的核对
-/
def check_07312b78c923_21 : Rule :=
  ⟨"农用地转用方案由", "设区的市、县（市）人民政府", "组织自然资源等部门拟订", .routine⟩
theorem rule_07312b78c923_21 (e : Evidence) :
    completed check_07312b78c923_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_07312b78c923_21.scope = .yes ∧
    e.identity check_07312b78c923_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07312b78c923_21.office check_07312b78c923_21.task = .yes ∧
    e.recorded check_07312b78c923_21.office check_07312b78c923_21.task = .yes ∧ routeCheck check_07312b78c923_21.route e = .yes :=
  completed_iff check_07312b78c923_21 e
example : tests check_07312b78c923_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二十二条（节选）　在国土空间规划确定的城市和村庄、集镇建设用地范围外，将永久基本农田以外的农用地转为建设用地的，由自治区人民政府按照国务院授权批准。
指定主体实际经办的核对
-/
def check_07312b78c923_22 : Rule :=
  ⟨"在国土空间规划确定的城市和村庄、集镇建设用地范围外，将永久基本农田以外的农用地转为建设用地的，由", "自治区人民政府", "按照国务院授权批准", .routine⟩
theorem rule_07312b78c923_22 (e : Evidence) :
    completed check_07312b78c923_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_07312b78c923_22.scope = .yes ∧
    e.identity check_07312b78c923_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07312b78c923_22.office check_07312b78c923_22.task = .yes ∧
    e.recorded check_07312b78c923_22.office check_07312b78c923_22.task = .yes ∧ routeCheck check_07312b78c923_22.route e = .yes :=
  completed_iff check_07312b78c923_22 e
example : tests check_07312b78c923_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二十八条（节选）　征地补偿安置协议示范文本由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_07312b78c923_28 : Rule :=
  ⟨"征地补偿安置协议示范文本由", "自治区人民政府", "制定", .routine⟩
theorem rule_07312b78c923_28 (e : Evidence) :
    completed check_07312b78c923_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_07312b78c923_28.scope = .yes ∧
    e.identity check_07312b78c923_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07312b78c923_28.office check_07312b78c923_28.task = .yes ∧
    e.recorded check_07312b78c923_28.office check_07312b78c923_28.task = .yes ∧ routeCheck check_07312b78c923_28.route e = .yes :=
  completed_iff check_07312b78c923_28 e
example : tests check_07312b78c923_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第八条（节选）　自治区人民政府组织编制自治区城镇体系规划，用于指导自治区各城市、镇、边境口岸、工矿农林牧场区总体规划的编制，并对州（市）人民政府、地区行政公署区域性城镇体系规划和跨区域专项规划编制提出控制性要求。
指定主体实际经办的核对
-/
def check_751548831eca_8 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "组织编制自治区城镇体系规划，用于指导自治区各城市、镇、边境口岸、工矿农林牧场区总体规划的编制，并对州（市）人民政府、地区行政公署区域性城镇体系规划和跨区域专项规划编制提出控制性要求", .routine⟩
theorem rule_751548831eca_8 (e : Evidence) :
    completed check_751548831eca_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_751548831eca_8.scope = .yes ∧
    e.identity check_751548831eca_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_751548831eca_8.office check_751548831eca_8.task = .yes ∧
    e.recorded check_751548831eca_8.office check_751548831eca_8.task = .yes ∧ routeCheck check_751548831eca_8.route e = .yes :=
  completed_iff check_751548831eca_8 e
example : tests check_751548831eca_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十二条（节选）　城市规划控制区边缘地带的镇、乡、村庄，经城市人民政府同意，由镇、乡人民政府依据城市规划组织编制镇规划、乡规划、村庄规划。
指定主体实际经办的核对
-/
def check_751548831eca_12 : Rule :=
  ⟨"城市规划控制区边缘地带的镇、乡、村庄，经城市人民政府同意，由", "镇、乡人民政府", "依据城市规划组织编制镇规划、乡规划、村庄规划", .routine⟩
theorem rule_751548831eca_12 (e : Evidence) :
    completed check_751548831eca_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_751548831eca_12.scope = .yes ∧
    e.identity check_751548831eca_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_751548831eca_12.office check_751548831eca_12.task = .yes ∧
    e.recorded check_751548831eca_12.office check_751548831eca_12.task = .yes ∧ routeCheck check_751548831eca_12.route e = .yes :=
  completed_iff check_751548831eca_12 e
example : tests check_751548831eca_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十八条（节选）　国家和自治区确定的重大建设项目，确需在城乡规划确定的建设用地范围以外选址的，由城乡规划行政主管部门组织论证，委托城乡规划编制单位出具选址论证报告，将建设项目选址意见与编制或者修改的规划一并报规划批准机关审批。
指定主体实际经办的核对
-/
def check_751548831eca_28 : Rule :=
  ⟨"国家和自治区确定的重大建设项目，确需在城乡规划确定的建设用地范围以外选址的，由", "城乡规划行政主管部门", "组织论证，委托城乡规划编制单位出具选址论证报告，将建设项目选址意见与编制或者修改的规划一并报规划批准机关审批", .routine⟩
theorem rule_751548831eca_28 (e : Evidence) :
    completed check_751548831eca_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_751548831eca_28.scope = .yes ∧
    e.identity check_751548831eca_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_751548831eca_28.office check_751548831eca_28.task = .yes ∧
    e.recorded check_751548831eca_28.office check_751548831eca_28.task = .yes ∧ routeCheck check_751548831eca_28.route e = .yes :=
  completed_iff check_751548831eca_28 e
example : tests check_751548831eca_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四十三条（节选）　临时建设规划许可证由自治区人民政府城乡规划行政主管部门统一式样。
指定主体实际经办的核对
-/
def check_751548831eca_43 : Rule :=
  ⟨"临时建设规划许可证由", "自治区人民政府城乡规划行政主管部门", "统一式样", .routine⟩
theorem rule_751548831eca_43 (e : Evidence) :
    completed check_751548831eca_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_751548831eca_43.scope = .yes ∧
    e.identity check_751548831eca_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_751548831eca_43.office check_751548831eca_43.task = .yes ∧
    e.recorded check_751548831eca_43.office check_751548831eca_43.task = .yes ∧ routeCheck check_751548831eca_43.route e = .yes :=
  completed_iff check_751548831eca_43 e
example : tests check_751548831eca_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十二条（节选）　城市房屋改变用途管理办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_751548831eca_52 : Rule :=
  ⟨"城市房屋改变用途管理办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_751548831eca_52 (e : Evidence) :
    completed check_751548831eca_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_751548831eca_52.scope = .yes ∧
    e.identity check_751548831eca_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_751548831eca_52.office check_751548831eca_52.task = .yes ∧
    e.recorded check_751548831eca_52.office check_751548831eca_52.task = .yes ∧ routeCheck check_751548831eca_52.route e = .yes :=
  completed_iff check_751548831eca_52 e
example : tests check_751548831eca_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第三条（节选）　居民委员会协助镇人民政府、街道办事处开展工作。
指定主体实际经办的核对
-/
def check_e7cb6bfaa6d1_3 : Rule :=
  ⟨"居民委员会协助镇人民政府、街道办事处", "居民委员会协助镇人民政府、街道办事处", "开展工作", .routine⟩
theorem rule_e7cb6bfaa6d1_3 (e : Evidence) :
    completed check_e7cb6bfaa6d1_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7cb6bfaa6d1_3.scope = .yes ∧
    e.identity check_e7cb6bfaa6d1_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7cb6bfaa6d1_3.office check_e7cb6bfaa6d1_3.task = .yes ∧
    e.recorded check_e7cb6bfaa6d1_3.office check_e7cb6bfaa6d1_3.task = .yes ∧ routeCheck check_e7cb6bfaa6d1_3.route e = .yes :=
  completed_iff check_e7cb6bfaa6d1_3 e
example : tests check_e7cb6bfaa6d1_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第十三条（节选）　家属委员会的办公用房、工作经费和家属委员会成员的生活补贴由所在单位解决。
指定主体实际经办的核对
-/
def check_e7cb6bfaa6d1_13 : Rule :=
  ⟨"家属委员会的办公用房、工作经费和家属委员会成员的生活补贴由", "所在单位", "解决", .routine⟩
theorem rule_e7cb6bfaa6d1_13 (e : Evidence) :
    completed check_e7cb6bfaa6d1_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7cb6bfaa6d1_13.scope = .yes ∧
    e.identity check_e7cb6bfaa6d1_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7cb6bfaa6d1_13.office check_e7cb6bfaa6d1_13.task = .yes ∧
    e.recorded check_e7cb6bfaa6d1_13.office check_e7cb6bfaa6d1_13.task = .yes ∧ routeCheck check_e7cb6bfaa6d1_13.route e = .yes :=
  completed_iff check_e7cb6bfaa6d1_13 e
example : tests check_e7cb6bfaa6d1_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第十六条（节选）　居民委员会依法管理本居民委员会的财产。
指定主体实际经办的核对
-/
def check_e7cb6bfaa6d1_16 : Rule :=
  ⟨"居民委员会", "居民委员会", "依法管理本居民委员会的财产", .routine⟩
theorem rule_e7cb6bfaa6d1_16 (e : Evidence) :
    completed check_e7cb6bfaa6d1_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7cb6bfaa6d1_16.scope = .yes ∧
    e.identity check_e7cb6bfaa6d1_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7cb6bfaa6d1_16.office check_e7cb6bfaa6d1_16.task = .yes ∧
    e.recorded check_e7cb6bfaa6d1_16.office check_e7cb6bfaa6d1_16.task = .yes ∧ routeCheck check_e7cb6bfaa6d1_16.route e = .yes :=
  completed_iff check_e7cb6bfaa6d1_16 e
example : tests check_e7cb6bfaa6d1_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第十九条（节选）　居民委员会向居民会议负责并报告工作。
指定主体实际经办的核对
-/
def check_e7cb6bfaa6d1_19 : Rule :=
  ⟨"居民委员会", "居民委员会", "向居民会议负责并报告工作", .routine⟩
theorem rule_e7cb6bfaa6d1_19 (e : Evidence) :
    completed check_e7cb6bfaa6d1_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7cb6bfaa6d1_19.scope = .yes ∧
    e.identity check_e7cb6bfaa6d1_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7cb6bfaa6d1_19.office check_e7cb6bfaa6d1_19.task = .yes ∧
    e.recorded check_e7cb6bfaa6d1_19.office check_e7cb6bfaa6d1_19.task = .yes ∧ routeCheck check_e7cb6bfaa6d1_19.route e = .yes :=
  completed_iff check_e7cb6bfaa6d1_19 e
example : tests check_e7cb6bfaa6d1_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二十六条（节选）　对工作成绩突出的居民（家属）委员会，以及开展居民（家属）委员会工作有突出贡献的单位和个人，由各级人民政府给予表彰和奖励。
指定主体实际经办的核对
-/
def check_e7cb6bfaa6d1_26 : Rule :=
  ⟨"对工作成绩突出的居民（家属）委员会，以及开展居民（家属）委员会工作有突出贡献的单位和个人，由", "各级人民政府", "给予表彰和奖励", .routine⟩
theorem rule_e7cb6bfaa6d1_26 (e : Evidence) :
    completed check_e7cb6bfaa6d1_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7cb6bfaa6d1_26.scope = .yes ∧
    e.identity check_e7cb6bfaa6d1_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7cb6bfaa6d1_26.office check_e7cb6bfaa6d1_26.task = .yes ∧
    e.recorded check_e7cb6bfaa6d1_26.office check_e7cb6bfaa6d1_26.task = .yes ∧ routeCheck check_e7cb6bfaa6d1_26.route e = .yes :=
  completed_iff check_e7cb6bfaa6d1_26 e
example : tests check_e7cb6bfaa6d1_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第十条（节选）　各级人民政府和有关部门对在促进就业工作中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
指定主体实际经办的核对
-/
def check_b55d1ba6d076_10 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "对在促进就业工作中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励", .routine⟩
theorem rule_b55d1ba6d076_10 (e : Evidence) :
    completed check_b55d1ba6d076_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_b55d1ba6d076_10.scope = .yes ∧
    e.identity check_b55d1ba6d076_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b55d1ba6d076_10.office check_b55d1ba6d076_10.task = .yes ∧
    e.recorded check_b55d1ba6d076_10.office check_b55d1ba6d076_10.task = .yes ∧ routeCheck check_b55d1ba6d076_10.route e = .yes :=
  completed_iff check_b55d1ba6d076_10 e
example : tests check_b55d1ba6d076_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第五条（节选）　自治区总工会依照国家有关规定加强和发展同国外工会组织之间的友好合作关系。
指定主体实际经办的核对
-/
def check_f78c1d920c4d_5 : Rule :=
  ⟨"自治区总工会", "自治区总工会", "依照国家有关规定加强和发展同国外工会组织之间的友好合作关系", .routine⟩
theorem rule_f78c1d920c4d_5 (e : Evidence) :
    completed check_f78c1d920c4d_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_f78c1d920c4d_5.scope = .yes ∧
    e.identity check_f78c1d920c4d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f78c1d920c4d_5.office check_f78c1d920c4d_5.task = .yes ∧
    e.recorded check_f78c1d920c4d_5.office check_f78c1d920c4d_5.task = .yes ∧ routeCheck check_f78c1d920c4d_5.route e = .yes :=
  completed_iff check_f78c1d920c4d_5 e
example : tests check_f78c1d920c4d_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第八条（节选）　基层工会组织具备《民法通则》规定的法人条件的，经由上一级地方总工会依法确认后即取得社会团体法人资格。
指定主体实际经办的核对
-/
def check_f78c1d920c4d_8 : Rule :=
  ⟨"基层工会组织具备《民法通则》规定的法人条件的，经由", "上一级地方总工会", "依法确认后即取得社会团体法人资格", .routine⟩
theorem rule_f78c1d920c4d_8 (e : Evidence) :
    completed check_f78c1d920c4d_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_f78c1d920c4d_8.scope = .yes ∧
    e.identity check_f78c1d920c4d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f78c1d920c4d_8.office check_f78c1d920c4d_8.task = .yes ∧
    e.recorded check_f78c1d920c4d_8.office check_f78c1d920c4d_8.task = .yes ∧ routeCheck check_f78c1d920c4d_8.route e = .yes :=
  completed_iff check_f78c1d920c4d_8 e
example : tests check_f78c1d920c4d_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第十二条（节选）　工会委员会依法实行任期制。
指定主体实际经办的核对
-/
def check_f78c1d920c4d_12 : Rule :=
  ⟨"工会委员会", "工会委员会", "依法实行任期制", .routine⟩
theorem rule_f78c1d920c4d_12 (e : Evidence) :
    completed check_f78c1d920c4d_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_f78c1d920c4d_12.scope = .yes ∧
    e.identity check_f78c1d920c4d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f78c1d920c4d_12.office check_f78c1d920c4d_12.task = .yes ∧
    e.recorded check_f78c1d920c4d_12.office check_f78c1d920c4d_12.task = .yes ∧ routeCheck check_f78c1d920c4d_12.route e = .yes :=
  completed_iff check_f78c1d920c4d_12 e
example : tests check_f78c1d920c4d_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第十五条（节选）　工会专职工作人员的工资、奖励、补贴由所在单位支付，并享受本单位职工同等的社会保险和其他福利待遇。
指定主体实际经办的核对
-/
def check_f78c1d920c4d_15 : Rule :=
  ⟨"工会专职工作人员的工资、奖励、补贴由", "所在单位", "支付，并享受本单位职工同等的社会保险和其他福利待遇", .routine⟩
theorem rule_f78c1d920c4d_15 (e : Evidence) :
    completed check_f78c1d920c4d_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_f78c1d920c4d_15.scope = .yes ∧
    e.identity check_f78c1d920c4d_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f78c1d920c4d_15.office check_f78c1d920c4d_15.task = .yes ∧
    e.recorded check_f78c1d920c4d_15.office check_f78c1d920c4d_15.task = .yes ∧ routeCheck check_f78c1d920c4d_15.route e = .yes :=
  completed_iff check_f78c1d920c4d_15 e
example : tests check_f78c1d920c4d_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第十八条（节选）　工会依法参加劳动争议的调解工作。
指定主体实际经办的核对
-/
def check_f78c1d920c4d_18 : Rule :=
  ⟨"工会", "工会", "依法参加劳动争议的调解工作", .routine⟩
theorem rule_f78c1d920c4d_18 (e : Evidence) :
    completed check_f78c1d920c4d_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_f78c1d920c4d_18.scope = .yes ∧
    e.identity check_f78c1d920c4d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f78c1d920c4d_18.office check_f78c1d920c4d_18.task = .yes ∧
    e.recorded check_f78c1d920c4d_18.office check_f78c1d920c4d_18.task = .yes ∧ routeCheck check_f78c1d920c4d_18.route e = .yes :=
  completed_iff check_f78c1d920c4d_18 e
example : tests check_f78c1d920c4d_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十条（节选）　县（市、区）、州（市）、自治区级文物保护单位，根据不可移动文物的历史、艺术、科学价值，分别由本级人民政府核定公布，并报上一级人民政府备案。
指定主体实际经办的核对
-/
def check_65f87b0c8753_10 : Rule :=
  ⟨"县（市、区）、州（市）、自治区级文物保护单位，根据不可移动文物的历史、艺术、科学价值，分别由", "本级人民政府", "核定公布，并报上一级人民政府备案", .routine⟩
theorem rule_65f87b0c8753_10 (e : Evidence) :
    completed check_65f87b0c8753_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_65f87b0c8753_10.scope = .yes ∧
    e.identity check_65f87b0c8753_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65f87b0c8753_10.office check_65f87b0c8753_10.task = .yes ∧
    e.recorded check_65f87b0c8753_10.office check_65f87b0c8753_10.task = .yes ∧ routeCheck check_65f87b0c8753_10.route e = .yes :=
  completed_iff check_65f87b0c8753_10 e
example : tests check_65f87b0c8753_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十二条（节选）　依法划定的文物保护单位的保护范围，由文物行政部门或者文物保护单位的管理机构依照土地管理法律、法规向当地土地管理部门申请办理土地登记手续。
指定主体实际经办的核对
-/
def check_65f87b0c8753_12 : Rule :=
  ⟨"依法划定的文物保护单位的保护范围，由", "文物行政部门或者文物保护单位的管理机构", "依照土地管理法律、法规向当地土地管理部门申请办理土地登记手续", .routine⟩
theorem rule_65f87b0c8753_12 (e : Evidence) :
    completed check_65f87b0c8753_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_65f87b0c8753_12.scope = .yes ∧
    e.identity check_65f87b0c8753_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65f87b0c8753_12.office check_65f87b0c8753_12.task = .yes ∧
    e.recorded check_65f87b0c8753_12.office check_65f87b0c8753_12.task = .yes ∧ routeCheck check_65f87b0c8753_12.route e = .yes :=
  completed_iff check_65f87b0c8753_12 e
example : tests check_65f87b0c8753_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十三条（节选）　因进行基本建设、生产建设所需要的考古调查、勘探、发掘费用，由建设单位列入建设工程预算。
指定主体实际经办的核对
-/
def check_65f87b0c8753_23 : Rule :=
  ⟨"因进行基本建设、生产建设所需要的考古调查、勘探、发掘费用，由", "建设单位", "列入建设工程预算", .routine⟩
theorem rule_65f87b0c8753_23 (e : Evidence) :
    completed check_65f87b0c8753_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_65f87b0c8753_23.scope = .yes ∧
    e.identity check_65f87b0c8753_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65f87b0c8753_23.office check_65f87b0c8753_23.task = .yes ∧
    e.recorded check_65f87b0c8753_23.office check_65f87b0c8753_23.task = .yes ∧ routeCheck check_65f87b0c8753_23.route e = .yes :=
  completed_iff check_65f87b0c8753_23 e
example : tests check_65f87b0c8753_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十五条（节选）　外国人或者外国团体参观考古发掘现场的，由自治区文物行政部门报国家文物行政部门批准后方可进行。
指定主体实际经办的核对
-/
def check_65f87b0c8753_25 : Rule :=
  ⟨"外国人或者外国团体参观考古发掘现场的，由", "自治区文物行政部门", "报国家文物行政部门批准后方可进行", .routine⟩
theorem rule_65f87b0c8753_25 (e : Evidence) :
    completed check_65f87b0c8753_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_65f87b0c8753_25.scope = .yes ∧
    e.identity check_65f87b0c8753_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65f87b0c8753_25.office check_65f87b0c8753_25.task = .yes ∧
    e.recorded check_65f87b0c8753_25.office check_65f87b0c8753_25.task = .yes ∧ routeCheck check_65f87b0c8753_25.route e = .yes :=
  completed_iff check_65f87b0c8753_25 e
example : tests check_65f87b0c8753_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二条（节选）　村民委员会按照便于群众自治、服务村民，有利于经济发展、社会管理和民族团结的原则设立，并实行民主选举、民主决策、民主管理、民主监督。
指定主体实际经办的核对
-/
def check_e86281f5d44d_2 : Rule :=
  ⟨"村民委员会", "村民委员会", "按照便于群众自治、服务村民，有利于经济发展、社会管理和民族团结的原则设立，并实行民主选举、民主决策、民主管理、民主监督", .routine⟩
theorem rule_e86281f5d44d_2 (e : Evidence) :
    completed check_e86281f5d44d_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_e86281f5d44d_2.scope = .yes ∧
    e.identity check_e86281f5d44d_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e86281f5d44d_2.office check_e86281f5d44d_2.task = .yes ∧
    e.recorded check_e86281f5d44d_2.office check_e86281f5d44d_2.task = .yes ∧ routeCheck check_e86281f5d44d_2.route e = .yes :=
  completed_iff check_e86281f5d44d_2 e
example : tests check_e86281f5d44d_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十一条（节选）　自治区档案主管部门负责全区档案事业的统筹规划和组织协调。
指定主体实际经办的核对
-/
def check_0a95932082e7_11 : Rule :=
  ⟨"自治区档案主管部门", "自治区档案主管部门", "负责全区档案事业的统筹规划和组织协调", .routine⟩
theorem rule_0a95932082e7_11 (e : Evidence) :
    completed check_0a95932082e7_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a95932082e7_11.scope = .yes ∧
    e.identity check_0a95932082e7_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a95932082e7_11.office check_0a95932082e7_11.task = .yes ∧
    e.recorded check_0a95932082e7_11.office check_0a95932082e7_11.task = .yes ∧ routeCheck check_0a95932082e7_11.route e = .yes :=
  completed_iff check_0a95932082e7_11 e
example : tests check_0a95932082e7_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十九条（节选）　县级以上人民政府确定的重点建设工程和重大科学技术研究项目的档案，由同级档案主管部门和有关专业主管部门进行验收。
指定主体实际经办的核对
-/
def check_0a95932082e7_19 : Rule :=
  ⟨"县级以上人民政府确定的重点建设工程和重大科学技术研究项目的档案，由", "同级档案主管部门和有关专业主管部门", "进行验收", .routine⟩
theorem rule_0a95932082e7_19 (e : Evidence) :
    completed check_0a95932082e7_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a95932082e7_19.scope = .yes ∧
    e.identity check_0a95932082e7_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a95932082e7_19.office check_0a95932082e7_19.task = .yes ∧
    e.recorded check_0a95932082e7_19.office check_0a95932082e7_19.task = .yes ∧ routeCheck check_0a95932082e7_19.route e = .yes :=
  completed_iff check_0a95932082e7_19 e
example : tests check_0a95932082e7_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十二条（节选）　自治区发展改革主管部门和自治区水行政主管部门负责全区水资源的宏观调配。
指定主体实际经办的核对
-/
def check_c4b4ccb13a8e_22 : Rule :=
  ⟨"自治区发展改革主管部门和自治区水行政主管部门", "自治区发展改革主管部门和自治区水行政主管部门", "负责全区水资源的宏观调配", .routine⟩
theorem rule_c4b4ccb13a8e_22 (e : Evidence) :
    completed check_c4b4ccb13a8e_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_c4b4ccb13a8e_22.scope = .yes ∧
    e.identity check_c4b4ccb13a8e_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c4b4ccb13a8e_22.office check_c4b4ccb13a8e_22.task = .yes ∧
    e.recorded check_c4b4ccb13a8e_22.office check_c4b4ccb13a8e_22.task = .yes ∧ routeCheck check_c4b4ccb13a8e_22.route e = .yes :=
  completed_iff check_c4b4ccb13a8e_22 e
example : tests check_c4b4ccb13a8e_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第三十二条（节选）　具体规定由自治区财政、发展改革和水行政主管部门制定。
指定主体实际经办的核对
-/
def check_c4b4ccb13a8e_32 : Rule :=
  ⟨"具体规定由", "自治区财政、发展改革和水行政主管部门", "制定", .routine⟩
theorem rule_c4b4ccb13a8e_32 (e : Evidence) :
    completed check_c4b4ccb13a8e_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_c4b4ccb13a8e_32.scope = .yes ∧
    e.identity check_c4b4ccb13a8e_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c4b4ccb13a8e_32.office check_c4b4ccb13a8e_32.task = .yes ∧
    e.recorded check_c4b4ccb13a8e_32.office check_c4b4ccb13a8e_32.task = .yes ∧ routeCheck check_c4b4ccb13a8e_32.route e = .yes :=
  completed_iff check_c4b4ccb13a8e_32 e
example : tests check_c4b4ccb13a8e_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二十条（节选）　测绘作业证件由州、市（地）人民政府（行政公署）自然资源主管部门负责发放。
指定主体实际经办的核对
-/
def check_4b95d4548d2d_20 : Rule :=
  ⟨"测绘作业证件由", "州、市（地）人民政府（行政公署）自然资源主管部门", "负责发放", .routine⟩
theorem rule_4b95d4548d2d_20 (e : Evidence) :
    completed check_4b95d4548d2d_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b95d4548d2d_20.scope = .yes ∧
    e.identity check_4b95d4548d2d_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b95d4548d2d_20.office check_4b95d4548d2d_20.task = .yes ∧
    e.recorded check_4b95d4548d2d_20.office check_4b95d4548d2d_20.task = .yes ∧ routeCheck check_4b95d4548d2d_20.route e = .yes :=
  completed_iff check_4b95d4548d2d_20 e
example : tests check_4b95d4548d2d_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二十三条（节选）　工程建设项目建设过程中涉及多项测绘服务的，鼓励实行综合测绘，由建设单位委托具有相应资质的测绘单位按照国家和自治区有关标准一并进行测绘。
指定主体实际经办的核对
-/
def check_4b95d4548d2d_23 : Rule :=
  ⟨"工程建设项目建设过程中涉及多项测绘服务的，鼓励实行综合测绘，由", "建设单位", "委托具有相应资质的测绘单位按照国家和自治区有关标准一并进行测绘", .routine⟩
theorem rule_4b95d4548d2d_23 (e : Evidence) :
    completed check_4b95d4548d2d_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b95d4548d2d_23.scope = .yes ∧
    e.identity check_4b95d4548d2d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b95d4548d2d_23.office check_4b95d4548d2d_23.task = .yes ∧
    e.recorded check_4b95d4548d2d_23.office check_4b95d4548d2d_23.task = .yes ∧ routeCheck check_4b95d4548d2d_23.route e = .yes :=
  completed_iff check_4b95d4548d2d_23 e
example : tests check_4b95d4548d2d_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第十六条（节选）　重点保护的渔业资源种类、天然水域鱼类的起捕标准、渔具的网目规格、作业方式，由自治区渔业行政主管部门规定并公布实施。
指定主体实际经办的核对
-/
def check_671a464ead47_16 : Rule :=
  ⟨"重点保护的渔业资源种类、天然水域鱼类的起捕标准、渔具的网目规格、作业方式，由", "自治区渔业行政主管部门", "规定并公布实施", .routine⟩
theorem rule_671a464ead47_16 (e : Evidence) :
    completed check_671a464ead47_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_671a464ead47_16.scope = .yes ∧
    e.identity check_671a464ead47_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_671a464ead47_16.office check_671a464ead47_16.task = .yes ∧
    e.recorded check_671a464ead47_16.office check_671a464ead47_16.task = .yes ∧ routeCheck check_671a464ead47_16.route e = .yes :=
  completed_iff check_671a464ead47_16 e
example : tests check_671a464ead47_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第七条（节选）　自治区人民政府煤炭行业管理部门根据国家煤炭资源勘查规划，配合国土资源行政主管部门组织编制自治区煤炭资源勘查规划。
指定主体实际经办的核对
-/
def check_c204dc3959b8_7 : Rule :=
  ⟨"自治区人民政府煤炭行业管理部门", "自治区人民政府煤炭行业管理部门", "根据国家煤炭资源勘查规划，配合国土资源行政主管部门组织编制自治区煤炭资源勘查规划", .routine⟩
theorem rule_c204dc3959b8_7 (e : Evidence) :
    completed check_c204dc3959b8_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_c204dc3959b8_7.scope = .yes ∧
    e.identity check_c204dc3959b8_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c204dc3959b8_7.office check_c204dc3959b8_7.task = .yes ∧
    e.recorded check_c204dc3959b8_7.office check_c204dc3959b8_7.task = .yes ∧ routeCheck check_c204dc3959b8_7.route e = .yes :=
  completed_iff check_c204dc3959b8_7 e
example : tests check_c204dc3959b8_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十六条（节选）　自治区人民政府煤炭行业管理部门对煤矿企业生产能力进行统一登记，并向社会公告。
指定主体实际经办的核对
-/
def check_c204dc3959b8_16 : Rule :=
  ⟨"自治区人民政府煤炭行业管理部门", "自治区人民政府煤炭行业管理部门", "对煤矿企业生产能力进行统一登记，并向社会公告", .routine⟩
theorem rule_c204dc3959b8_16 (e : Evidence) :
    completed check_c204dc3959b8_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_c204dc3959b8_16.scope = .yes ∧
    e.identity check_c204dc3959b8_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c204dc3959b8_16.office check_c204dc3959b8_16.task = .yes ∧
    e.recorded check_c204dc3959b8_16.office check_c204dc3959b8_16.task = .yes ∧ routeCheck check_c204dc3959b8_16.route e = .yes :=
  completed_iff check_c204dc3959b8_16 e
example : tests check_c204dc3959b8_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十七条（节选）　煤矿企业主要负责人对安全生产工作全面负责。
指定主体实际经办的核对
-/
def check_c204dc3959b8_17 : Rule :=
  ⟨"煤矿企业主要负责人", "煤矿企业主要负责人", "对安全生产工作全面负责", .routine⟩
theorem rule_c204dc3959b8_17 (e : Evidence) :
    completed check_c204dc3959b8_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_c204dc3959b8_17.scope = .yes ∧
    e.identity check_c204dc3959b8_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c204dc3959b8_17.office check_c204dc3959b8_17.task = .yes ∧
    e.recorded check_c204dc3959b8_17.office check_c204dc3959b8_17.task = .yes ∧ routeCheck check_c204dc3959b8_17.route e = .yes :=
  completed_iff check_c204dc3959b8_17 e
example : tests check_c204dc3959b8_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第十八条（节选）　经备案的，由自治区人民政府农业农村或者林业草原主管部门向社会发布公告。
指定主体实际经办的核对
-/
def check_4d2536d2ddb1_18 : Rule :=
  ⟨"经备案的，由", "自治区人民政府农业农村或者林业草原主管部门", "向社会发布公告", .routine⟩
theorem rule_4d2536d2ddb1_18 (e : Evidence) :
    completed check_4d2536d2ddb1_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_4d2536d2ddb1_18.scope = .yes ∧
    e.identity check_4d2536d2ddb1_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4d2536d2ddb1_18.office check_4d2536d2ddb1_18.task = .yes ∧
    e.recorded check_4d2536d2ddb1_18.office check_4d2536d2ddb1_18.task = .yes ∧ routeCheck check_4d2536d2ddb1_18.route e = .yes :=
  completed_iff check_4d2536d2ddb1_18 e
example : tests check_4d2536d2ddb1_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四条（节选）　交通、建设、城市规划、质量技术监督、安全生产监督、农机等部门按照各自职责，负责道路交通管理相关工作。
指定主体实际经办的核对
-/
def check_bed1f4886268_4 : Rule :=
  ⟨"交通、建设、城市规划、质量技术监督、安全生产监督、农机等部门", "交通、建设、城市规划、质量技术监督、安全生产监督、农机等部门", "按照各自职责，负责道路交通管理相关工作", .routine⟩
theorem rule_bed1f4886268_4 (e : Evidence) :
    completed check_bed1f4886268_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_bed1f4886268_4.scope = .yes ∧
    e.identity check_bed1f4886268_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bed1f4886268_4.office check_bed1f4886268_4.task = .yes ∧
    e.recorded check_bed1f4886268_4.office check_bed1f4886268_4.task = .yes ∧ routeCheck check_bed1f4886268_4.route e = .yes :=
  completed_iff check_bed1f4886268_4 e
example : tests check_bed1f4886268_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41
原文节选
第四条（节选）　县级以上各级人民代表大会选举的本级人民检察院检察长依照法定程序报请批准后，在本级人大常委会会议上进行宪法宣誓，其宣誓仪式由主任会议组织。
指定主体实际经办的核对
-/
def check_24cebdb68362_4 : Rule :=
  ⟨"县级以上各级人民代表大会选举的本级人民检察院检察长依照法定程序报请批准后，在本级人大常委会会议上进行宪法宣誓，其宣誓仪式由", "主任会议", "组织", .routine⟩
theorem rule_24cebdb68362_4 (e : Evidence) :
    completed check_24cebdb68362_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_24cebdb68362_4.scope = .yes ∧
    e.identity check_24cebdb68362_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_24cebdb68362_4.office check_24cebdb68362_4.task = .yes ∧
    e.recorded check_24cebdb68362_4.office check_24cebdb68362_4.task = .yes ∧ routeCheck check_24cebdb68362_4.route e = .yes :=
  completed_iff check_24cebdb68362_4 e
example : tests check_24cebdb68362_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四十三条（节选）　其他各行业主管部门根据工作职责开展平安创建活动。
指定主体实际经办的核对
-/
def check_3daff42bd4b6_43 : Rule :=
  ⟨"其他各行业主管部门", "其他各行业主管部门", "根据工作职责开展平安创建活动", .routine⟩
theorem rule_3daff42bd4b6_43 (e : Evidence) :
    completed check_3daff42bd4b6_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_3daff42bd4b6_43.scope = .yes ∧
    e.identity check_3daff42bd4b6_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3daff42bd4b6_43.office check_3daff42bd4b6_43.task = .yes ∧
    e.recorded check_3daff42bd4b6_43.office check_3daff42bd4b6_43.task = .yes ∧ routeCheck check_3daff42bd4b6_43.route e = .yes :=
  completed_iff check_3daff42bd4b6_43 e
example : tests check_3daff42bd4b6_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第五十一条（节选）　各部门和单位内部平安建设工作，由属地平安建设组织协调机构或者县级以上平安建设组织协调机构监督与考核。
指定主体实际经办的核对
-/
def check_3daff42bd4b6_51 : Rule :=
  ⟨"各部门和单位内部平安建设工作，由", "属地平安建设组织", "协调机构或者县级以上平安建设组织协调机构监督与考核", .routine⟩
theorem rule_3daff42bd4b6_51 (e : Evidence) :
    completed check_3daff42bd4b6_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_3daff42bd4b6_51.scope = .yes ∧
    e.identity check_3daff42bd4b6_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3daff42bd4b6_51.office check_3daff42bd4b6_51.task = .yes ∧
    e.recorded check_3daff42bd4b6_51.office check_3daff42bd4b6_51.task = .yes ∧ routeCheck check_3daff42bd4b6_51.route e = .yes :=
  completed_iff check_3daff42bd4b6_51 e
example : tests check_3daff42bd4b6_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第五十三条（节选）　乡镇（街道）平安建设组织协调机构有对辖区单位一票否决的建议权。
指定主体实际经办的核对
-/
def check_3daff42bd4b6_53 : Rule :=
  ⟨"乡镇（街道）平安建设组织", "乡镇（街道）平安建设组织", "协调机构有对辖区单位一票否决的建议权", .routine⟩
theorem rule_3daff42bd4b6_53 (e : Evidence) :
    completed check_3daff42bd4b6_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_3daff42bd4b6_53.scope = .yes ∧
    e.identity check_3daff42bd4b6_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3daff42bd4b6_53.office check_3daff42bd4b6_53.task = .yes ∧
    e.recorded check_3daff42bd4b6_53.office check_3daff42bd4b6_53.task = .yes ∧ routeCheck check_3daff42bd4b6_53.route e = .yes :=
  completed_iff check_3daff42bd4b6_53 e
example : tests check_3daff42bd4b6_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第六条（节选）　有关专业管理部门依照法律、法规的规定，负责对本专业建筑工程项目的组织实施和监督。
指定主体实际经办的核对
-/
def check_3ed6fe051900_6 : Rule :=
  ⟨"有关专业管理部门", "有关专业管理部门", "依照法律、法规的规定，负责对本专业建筑工程项目的组织实施和监督", .routine⟩
theorem rule_3ed6fe051900_6 (e : Evidence) :
    completed check_3ed6fe051900_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_3ed6fe051900_6.scope = .yes ∧
    e.identity check_3ed6fe051900_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3ed6fe051900_6.office check_3ed6fe051900_6.task = .yes ∧
    e.recorded check_3ed6fe051900_6.office check_3ed6fe051900_6.task = .yes ∧ routeCheck check_3ed6fe051900_6.route e = .yes :=
  completed_iff check_3ed6fe051900_6 e
example : tests check_3ed6fe051900_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十四条（节选）　建筑工程招标的开标、评标、定标由建设单位依法组织实施，并接受建设行政主管部门及其他有关部门的监督。
指定主体实际经办的核对
-/
def check_3ed6fe051900_14 : Rule :=
  ⟨"建筑工程招标的开标、评标、定标由", "建设单位", "依法组织实施，并接受建设行政主管部门及其他有关部门的监督", .routine⟩
theorem rule_3ed6fe051900_14 (e : Evidence) :
    completed check_3ed6fe051900_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_3ed6fe051900_14.scope = .yes ∧
    e.identity check_3ed6fe051900_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3ed6fe051900_14.office check_3ed6fe051900_14.task = .yes ∧
    e.recorded check_3ed6fe051900_14.office check_3ed6fe051900_14.task = .yes ∧ routeCheck check_3ed6fe051900_14.route e = .yes :=
  completed_iff check_3ed6fe051900_14 e
example : tests check_3ed6fe051900_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二十二条（节选）　市场监督管理部门、建设行政主管部门按照各自职责范围内开展合同行政监督管理工作。
指定主体实际经办的核对
-/
def check_3ed6fe051900_22 : Rule :=
  ⟨"市场监督管理部门、建设行政主管部门", "市场监督管理部门、建设行政主管部门", "按照各自职责范围内开展合同行政监督管理工作", .routine⟩
theorem rule_3ed6fe051900_22 (e : Evidence) :
    completed check_3ed6fe051900_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_3ed6fe051900_22.scope = .yes ∧
    e.identity check_3ed6fe051900_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3ed6fe051900_22.office check_3ed6fe051900_22.task = .yes ∧
    e.recorded check_3ed6fe051900_22.office check_3ed6fe051900_22.task = .yes ∧ routeCheck check_3ed6fe051900_22.route e = .yes :=
  completed_iff check_3ed6fe051900_22 e
example : tests check_3ed6fe051900_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五条（节选）　网信部门负责统筹协调个人信息保护、网络数据安全和相关监督管理工作。
指定主体实际经办的核对
-/
def check_2f1dadf24251_5 : Rule :=
  ⟨"网信部门", "网信部门", "负责统筹协调个人信息保护、网络数据安全和相关监督管理工作", .routine⟩
theorem rule_2f1dadf24251_5 (e : Evidence) :
    completed check_2f1dadf24251_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f1dadf24251_5.scope = .yes ∧
    e.identity check_2f1dadf24251_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f1dadf24251_5.office check_2f1dadf24251_5.task = .yes ∧
    e.recorded check_2f1dadf24251_5.office check_2f1dadf24251_5.task = .yes ∧ routeCheck check_2f1dadf24251_5.route e = .yes :=
  completed_iff check_2f1dadf24251_5 e
example : tests check_2f1dadf24251_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二十四条（节选）　税务、海关、金融管理等中央国家机关派驻自治区的机关或者派出机构向自治区公共数据平台汇聚、共享、回流公共数据，参照本条例有关规定执行。
指定主体实际经办的核对
-/
def check_2f1dadf24251_24 : Rule :=
  ⟨"税务、海关、金融管理等中央国家机关派驻自治区的机关或者派出机构", "税务、海关、金融管理等中央国家机关派驻自治区的机关或者派出机构", "向自治区公共数据平台汇聚、共享、回流公共数据，参照本条例有关规定执行", .routine⟩
theorem rule_2f1dadf24251_24 (e : Evidence) :
    completed check_2f1dadf24251_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f1dadf24251_24.scope = .yes ∧
    e.identity check_2f1dadf24251_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f1dadf24251_24.office check_2f1dadf24251_24.task = .yes ∧
    e.recorded check_2f1dadf24251_24.office check_2f1dadf24251_24.task = .yes ∧ routeCheck check_2f1dadf24251_24.route e = .yes :=
  completed_iff check_2f1dadf24251_24 e
example : tests check_2f1dadf24251_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十一条（节选）　自治区人民政府数据主管部门会同有关部门建立健全数据交易管理制度，规范数据交易行为，建立资产评估、登记结算、交易撮合、争议解决等数据要素市场运营体系。
指定主体共同办理的核对
-/
def check_2f1dadf24251_41 : Rule :=
  ⟨"自治区人民政府数据主管部门", "自治区人民政府数据主管部门", "会同有关部门建立健全数据交易管理制度，规范数据交易行为，建立资产评估、登记结算、交易撮合、争议解决等数据要素市场运营体系", .coordination⟩
theorem rule_2f1dadf24251_41 (e : Evidence) :
    completed check_2f1dadf24251_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f1dadf24251_41.scope = .yes ∧
    e.identity check_2f1dadf24251_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f1dadf24251_41.office check_2f1dadf24251_41.task = .yes ∧
    e.recorded check_2f1dadf24251_41.office check_2f1dadf24251_41.task = .yes ∧ routeCheck check_2f1dadf24251_41.route e = .yes :=
  completed_iff check_2f1dadf24251_41 e
example : tests check_2f1dadf24251_41 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十条（节选）　鼓励和支持大中专院校、科研机构开展旅游学科建设和科学研究，进行产学研合作，发展现代旅游职业教育，建设旅游人才培训、创业基地，开展旅游创新创业培训。
指定主体实际经办的核对
-/
def check_75d03c0d81c4_30 : Rule :=
  ⟨"鼓励和支持大中专院校、科研机构", "鼓励和支持大中专院校、科研机构", "开展旅游学科建设和科学研究，进行产学研合作，发展现代旅游职业教育，建设旅游人才培训、创业基地，开展旅游创新创业培训", .routine⟩
theorem rule_75d03c0d81c4_30 (e : Evidence) :
    completed check_75d03c0d81c4_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_75d03c0d81c4_30.scope = .yes ∧
    e.identity check_75d03c0d81c4_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_75d03c0d81c4_30.office check_75d03c0d81c4_30.task = .yes ∧
    e.recorded check_75d03c0d81c4_30.office check_75d03c0d81c4_30.task = .yes ∧ routeCheck check_75d03c0d81c4_30.route e = .yes :=
  completed_iff check_75d03c0d81c4_30 e
example : tests check_75d03c0d81c4_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十二条（节选）　村民委员会的选举由村民选举委员会主持。
指定主体实际经办的核对
-/
def check_dbf913d3f972_12 : Rule :=
  ⟨"村民委员会的选举由", "村民选举委员会", "主持", .routine⟩
theorem rule_dbf913d3f972_12 (e : Evidence) :
    completed check_dbf913d3f972_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_dbf913d3f972_12.scope = .yes ∧
    e.identity check_dbf913d3f972_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dbf913d3f972_12.office check_dbf913d3f972_12.task = .yes ∧
    e.recorded check_dbf913d3f972_12.office check_dbf913d3f972_12.task = .yes ∧ routeCheck check_dbf913d3f972_12.route e = .yes :=
  completed_iff check_dbf913d3f972_12 e
example : tests check_dbf913d3f972_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二十二条（节选）　支持有条件的企业建立科学技术研究与标准研究同步、科技成果转化与标准制定同步、科技成果产业化与标准实施同步的工作机制。
指定主体实际经办的核对
-/
def check_6faa9a96f8e2_22 : Rule :=
  ⟨"支持有条件的企业", "支持有条件的企业", "建立科学技术研究与标准研究同步、科技成果转化与标准制定同步、科技成果产业化与标准实施同步的工作机制", .routine⟩
theorem rule_6faa9a96f8e2_22 (e : Evidence) :
    completed check_6faa9a96f8e2_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_6faa9a96f8e2_22.scope = .yes ∧
    e.identity check_6faa9a96f8e2_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6faa9a96f8e2_22.office check_6faa9a96f8e2_22.task = .yes ∧
    e.recorded check_6faa9a96f8e2_22.office check_6faa9a96f8e2_22.task = .yes ∧ routeCheck check_6faa9a96f8e2_22.route e = .yes :=
  completed_iff check_6faa9a96f8e2_22 e
example : tests check_6faa9a96f8e2_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二十三条（节选）　鼓励社会团体、企业制定高于推荐性标准相关技术要求和具有国内、国际先进水平的团体标准、企业标准。
指定主体实际经办的核对
-/
def check_6faa9a96f8e2_23 : Rule :=
  ⟨"鼓励社会团体、企业", "鼓励社会团体、企业", "制定高于推荐性标准相关技术要求和具有国内、国际先进水平的团体标准、企业标准", .routine⟩
theorem rule_6faa9a96f8e2_23 (e : Evidence) :
    completed check_6faa9a96f8e2_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_6faa9a96f8e2_23.scope = .yes ∧
    e.identity check_6faa9a96f8e2_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6faa9a96f8e2_23.office check_6faa9a96f8e2_23.task = .yes ∧
    e.recorded check_6faa9a96f8e2_23.office check_6faa9a96f8e2_23.task = .yes ∧ routeCheck check_6faa9a96f8e2_23.route e = .yes :=
  completed_iff check_6faa9a96f8e2_23 e
example : tests check_6faa9a96f8e2_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五十条（节选）　民族团结进步创建和奖励办法由自治区人民政府作出规定。
指定主体实际经办的核对
-/
def check_8a20a2d4bd7c_50 : Rule :=
  ⟨"民族团结进步创建和奖励办法由", "自治区人民政府", "作出规定", .routine⟩
theorem rule_8a20a2d4bd7c_50 (e : Evidence) :
    completed check_8a20a2d4bd7c_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_8a20a2d4bd7c_50.scope = .yes ∧
    e.identity check_8a20a2d4bd7c_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8a20a2d4bd7c_50.office check_8a20a2d4bd7c_50.task = .yes ∧
    e.recorded check_8a20a2d4bd7c_50.office check_8a20a2d4bd7c_50.task = .yes ∧ routeCheck check_8a20a2d4bd7c_50.route e = .yes :=
  completed_iff check_8a20a2d4bd7c_50 e
example : tests check_8a20a2d4bd7c_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十三条（节选）　对气候可行性论证的项目实行目录管理，目录由自治区气象主管机构会同发展改革等部门按照国家和自治区有关规定编制。
指定主体共同办理的核对
-/
def check_23e9330b4222_23 : Rule :=
  ⟨"对气候可行性论证的项目实行目录管理，目录由", "自治区气象主管机构", "会同发展改革等部门按照国家和自治区有关规定编制", .coordination⟩
theorem rule_23e9330b4222_23 (e : Evidence) :
    completed check_23e9330b4222_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_23e9330b4222_23.scope = .yes ∧
    e.identity check_23e9330b4222_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_23e9330b4222_23.office check_23e9330b4222_23.task = .yes ∧
    e.recorded check_23e9330b4222_23.office check_23e9330b4222_23.task = .yes ∧ routeCheck check_23e9330b4222_23.route e = .yes :=
  completed_iff check_23e9330b4222_23 e
example : tests check_23e9330b4222_23 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第七条（节选）　必要时，由上级人民政府或者有关部门组织协调。
指定主体实际经办的核对
-/
def check_be94c747ad50_7 : Rule :=
  ⟨"必要时，由", "上级人民政府或者有关部门", "组织协调", .routine⟩
theorem rule_be94c747ad50_7 (e : Evidence) :
    completed check_be94c747ad50_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_be94c747ad50_7.scope = .yes ∧
    e.identity check_be94c747ad50_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be94c747ad50_7.office check_be94c747ad50_7.task = .yes ∧
    e.recorded check_be94c747ad50_7.office check_be94c747ad50_7.task = .yes ∧ routeCheck check_be94c747ad50_7.route e = .yes :=
  completed_iff check_be94c747ad50_7 e
example : tests check_be94c747ad50_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第十九条（节选）　河道堤防的防汛岁修费，按照分级管理的原则，分别由自治区财政和各州、市（地）、县（市、区）财政负担，列入自治区和各地年度财政预算。
指定主体实际经办的核对
-/
def check_4345d7e6c99b_19 : Rule :=
  ⟨"河道堤防的防汛岁修费，按照分级管理的原则，分别由", "自治区财政和各州、市（地）、县（市、区）财政", "负担，列入自治区和各地年度财政预算", .routine⟩
theorem rule_4345d7e6c99b_19 (e : Evidence) :
    completed check_4345d7e6c99b_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_4345d7e6c99b_19.scope = .yes ∧
    e.identity check_4345d7e6c99b_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4345d7e6c99b_19.office check_4345d7e6c99b_19.task = .yes ∧
    e.recorded check_4345d7e6c99b_19.office check_4345d7e6c99b_19.task = .yes ∧ routeCheck check_4345d7e6c99b_19.route e = .yes :=
  completed_iff check_4345d7e6c99b_19 e
example : tests check_4345d7e6c99b_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二十三条（节选）　河道主管机关对护堤护岸林木进行抚育和更新性质的采伐及用于防汛抢险的采伐，根据国家有关规定免交育林基金。
指定主体实际经办的核对
-/
def check_4345d7e6c99b_23 : Rule :=
  ⟨"河道主管机关", "河道主管机关", "对护堤护岸林木进行抚育和更新性质的采伐及用于防汛抢险的采伐，根据国家有关规定免交育林基金", .routine⟩
theorem rule_4345d7e6c99b_23 (e : Evidence) :
    completed check_4345d7e6c99b_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_4345d7e6c99b_23.scope = .yes ∧
    e.identity check_4345d7e6c99b_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4345d7e6c99b_23.office check_4345d7e6c99b_23.task = .yes ∧
    e.recorded check_4345d7e6c99b_23.office check_4345d7e6c99b_23.task = .yes ∧ routeCheck check_4345d7e6c99b_23.route e = .yes :=
  completed_iff check_4345d7e6c99b_23 e
example : tests check_4345d7e6c99b_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第三十六条（节选）　本条例具体应用中的问题由自治区人民政府水行政主管部门负责解释。
指定主体实际经办的核对
-/
def check_4345d7e6c99b_36 : Rule :=
  ⟨"本条例具体应用中的问题由", "自治区人民政府水行政主管部门", "负责解释", .routine⟩
theorem rule_4345d7e6c99b_36 (e : Evidence) :
    completed check_4345d7e6c99b_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_4345d7e6c99b_36.scope = .yes ∧
    e.identity check_4345d7e6c99b_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4345d7e6c99b_36.office check_4345d7e6c99b_36.task = .yes ∧
    e.recorded check_4345d7e6c99b_36.office check_4345d7e6c99b_36.task = .yes ∧ routeCheck check_4345d7e6c99b_36.route e = .yes :=
  completed_iff check_4345d7e6c99b_36 e
example : tests check_4345d7e6c99b_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第十一条（节选）　各级人民政府或者有关部门对在本地区经济社会建设中做出突出贡献的流动人口，以及在流动人口服务管理工作中成绩突出的单位和个人，按照国家和自治区有关规定给予表彰和奖励。
指定主体实际经办的核对
-/
def check_d4995dd07292_11 : Rule :=
  ⟨"各级人民政府或者有关部门", "各级人民政府或者有关部门", "对在本地区经济社会建设中做出突出贡献的流动人口，以及在流动人口服务管理工作中成绩突出的单位和个人，按照国家和自治区有关规定给予表彰和奖励", .routine⟩
theorem rule_d4995dd07292_11 (e : Evidence) :
    completed check_d4995dd07292_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4995dd07292_11.scope = .yes ∧
    e.identity check_d4995dd07292_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4995dd07292_11.office check_d4995dd07292_11.task = .yes ∧
    e.recorded check_d4995dd07292_11.office check_d4995dd07292_11.task = .yes ∧ routeCheck check_d4995dd07292_11.route e = .yes :=
  completed_iff check_d4995dd07292_11 e
example : tests check_d4995dd07292_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第十条（节选）　清真标志牌由自治区民族事务主管部门统一式样。
指定主体实际经办的核对
-/
def check_570a15be391c_10 : Rule :=
  ⟨"清真标志牌由", "自治区民族事务主管部门", "统一式样", .routine⟩
theorem rule_570a15be391c_10 (e : Evidence) :
    completed check_570a15be391c_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_570a15be391c_10.scope = .yes ∧
    e.identity check_570a15be391c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_570a15be391c_10.office check_570a15be391c_10.task = .yes ∧
    e.recorded check_570a15be391c_10.office check_570a15be391c_10.task = .yes ∧ routeCheck check_570a15be391c_10.route e = .yes :=
  completed_iff check_570a15be391c_10 e
example : tests check_570a15be391c_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第四条（节选）　乡镇人民政府、街道办事处组织群众做好湿地保护相关工作，村（居）民委员会予以协助。
指定主体实际经办的核对
-/
def check_a8a0ffc29d56_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "组织群众做好湿地保护相关工作，村（居）民委员会予以协助", .routine⟩
theorem rule_a8a0ffc29d56_4 (e : Evidence) :
    completed check_a8a0ffc29d56_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_a8a0ffc29d56_4.scope = .yes ∧
    e.identity check_a8a0ffc29d56_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a8a0ffc29d56_4.office check_a8a0ffc29d56_4.task = .yes ∧
    e.recorded check_a8a0ffc29d56_4.office check_a8a0ffc29d56_4.task = .yes ∧ routeCheck check_a8a0ffc29d56_4.route e = .yes :=
  completed_iff check_a8a0ffc29d56_4 e
example : tests check_a8a0ffc29d56_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十五条（节选）　湿地保护和监督管理有关部门对临时占用湿地的单位或者个人恢复湿地的情况进行监督。
指定主体实际经办的核对
-/
def check_a8a0ffc29d56_15 : Rule :=
  ⟨"湿地保护和监督管理有关部门", "湿地保护和监督管理有关部门", "对临时占用湿地的单位或者个人恢复湿地的情况进行监督", .routine⟩
theorem rule_a8a0ffc29d56_15 (e : Evidence) :
    completed check_a8a0ffc29d56_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_a8a0ffc29d56_15.scope = .yes ∧
    e.identity check_a8a0ffc29d56_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a8a0ffc29d56_15.office check_a8a0ffc29d56_15.task = .yes ∧
    e.recorded check_a8a0ffc29d56_15.office check_a8a0ffc29d56_15.task = .yes ∧ routeCheck check_a8a0ffc29d56_15.route e = .yes :=
  completed_iff check_a8a0ffc29d56_15 e
example : tests check_a8a0ffc29d56_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十七条（节选）　湿地保护小区保护方案由县级人民政府林业草原主管部门确定。
指定主体实际经办的核对
-/
def check_a8a0ffc29d56_17 : Rule :=
  ⟨"湿地保护小区保护方案由", "县级人民政府林业草原主管部门", "确定", .routine⟩
theorem rule_a8a0ffc29d56_17 (e : Evidence) :
    completed check_a8a0ffc29d56_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_a8a0ffc29d56_17.scope = .yes ∧
    e.identity check_a8a0ffc29d56_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a8a0ffc29d56_17.office check_a8a0ffc29d56_17.task = .yes ∧
    e.recorded check_a8a0ffc29d56_17.office check_a8a0ffc29d56_17.task = .yes ∧ routeCheck check_a8a0ffc29d56_17.route e = .yes :=
  completed_iff check_a8a0ffc29d56_17 e
example : tests check_a8a0ffc29d56_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八条（节选）　街道办事处、乡镇人民政府建立物业管理联席会议制度。
指定主体实际经办的核对
-/
def check_4ff48313a194_8 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "街道办事处、乡镇人民政府", "建立物业管理联席会议制度", .routine⟩
theorem rule_4ff48313a194_8 (e : Evidence) :
    completed check_4ff48313a194_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ff48313a194_8.scope = .yes ∧
    e.identity check_4ff48313a194_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ff48313a194_8.office check_4ff48313a194_8.task = .yes ∧
    e.recorded check_4ff48313a194_8.office check_4ff48313a194_8.task = .yes ∧ routeCheck check_4ff48313a194_8.route e = .yes :=
  completed_iff check_4ff48313a194_8 e
example : tests check_4ff48313a194_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十条（节选）　只有一个业主的，或者业主人数较少且经全体业主一致同意决定不成立业主大会的，由全体业主共同履行业主大会、业主委员会的职责。
指定主体共同办理的核对
-/
def check_4ff48313a194_20 : Rule :=
  ⟨"只有一个业主的，或者业主人数较少且经全体业主一致同意决定不成立业主大会的，由", "全体业主", "共同履行业主大会、业主委员会的职责", .coordination⟩
theorem rule_4ff48313a194_20 (e : Evidence) :
    completed check_4ff48313a194_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ff48313a194_20.scope = .yes ∧
    e.identity check_4ff48313a194_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ff48313a194_20.office check_4ff48313a194_20.task = .yes ∧
    e.recorded check_4ff48313a194_20.office check_4ff48313a194_20.task = .yes ∧ routeCheck check_4ff48313a194_20.route e = .yes :=
  completed_iff check_4ff48313a194_20 e
example : tests check_4ff48313a194_20 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十九条（节选）　业主代表由街道办事处、乡镇人民政府根据业主自荐或者联名推荐确定。
指定主体实际经办的核对
-/
def check_4ff48313a194_39 : Rule :=
  ⟨"业主代表由", "街道办事处、乡镇人民政府", "根据业主自荐或者联名推荐确定", .routine⟩
theorem rule_4ff48313a194_39 (e : Evidence) :
    completed check_4ff48313a194_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ff48313a194_39.scope = .yes ∧
    e.identity check_4ff48313a194_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ff48313a194_39.office check_4ff48313a194_39.task = .yes ∧
    e.recorded check_4ff48313a194_39.office check_4ff48313a194_39.task = .yes ∧ routeCheck check_4ff48313a194_39.route e = .yes :=
  completed_iff check_4ff48313a194_39 e
example : tests check_4ff48313a194_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十七条（节选）　实行市场调节价的，由物业服务人与业主委员会在充分考虑经营成本、业主权益和市场供求等因素基础上协商约定，并在物业服务合同中约定服务等级、服务内容、收费标准、收费方式等。
指定主体实际经办的核对
-/
def check_4ff48313a194_57 : Rule :=
  ⟨"实行市场调节价的，由", "物业服务人与业主委员会", "在充分考虑经营成本、业主权益和市场供求等因素基础上协商约定，并在物业服务合同中约定服务等级、服务内容、收费标准、收费方式等", .routine⟩
theorem rule_4ff48313a194_57 (e : Evidence) :
    completed check_4ff48313a194_57 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ff48313a194_57.scope = .yes ∧
    e.identity check_4ff48313a194_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ff48313a194_57.office check_4ff48313a194_57.task = .yes ∧
    e.recorded check_4ff48313a194_57.office check_4ff48313a194_57.task = .yes ∧ routeCheck check_4ff48313a194_57.route e = .yes :=
  completed_iff check_4ff48313a194_57 e
example : tests check_4ff48313a194_57 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十七条（节选）　未成立业主大会的，续交的具体管理办法由州、市（地）、县（市、区）人民政府住房城乡建设主管部门会同同级财政部门制定。
指定主体共同办理的核对
-/
def check_4ff48313a194_77 : Rule :=
  ⟨"未成立业主大会的，续交的具体管理办法由", "州、市（地）、县（市、区）人民政府住房城乡建设主管部门", "会同同级财政部门制定", .coordination⟩
theorem rule_4ff48313a194_77 (e : Evidence) :
    completed check_4ff48313a194_77 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ff48313a194_77.scope = .yes ∧
    e.identity check_4ff48313a194_77.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ff48313a194_77.office check_4ff48313a194_77.task = .yes ∧
    e.recorded check_4ff48313a194_77.office check_4ff48313a194_77.task = .yes ∧ routeCheck check_4ff48313a194_77.route e = .yes :=
  completed_iff check_4ff48313a194_77 e
example : tests check_4ff48313a194_77 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第十六条（节选）　自治区人民政府环境保护主管部门在生态环境现状调查的基础上，编制生态功能区划，确定重点生态功能区、生态环境敏感区和脆弱区，并划定生态保护红线，实施严格保护。
指定主体实际经办的核对
-/
def check_b58c4cce1097_16 : Rule :=
  ⟨"自治区人民政府环境保护主管部门", "自治区人民政府环境保护主管部门", "在生态环境现状调查的基础上，编制生态功能区划，确定重点生态功能区、生态环境敏感区和脆弱区，并划定生态保护红线，实施严格保护", .routine⟩
theorem rule_b58c4cce1097_16 (e : Evidence) :
    completed check_b58c4cce1097_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_b58c4cce1097_16.scope = .yes ∧
    e.identity check_b58c4cce1097_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b58c4cce1097_16.office check_b58c4cce1097_16.task = .yes ∧
    e.recorded check_b58c4cce1097_16.office check_b58c4cce1097_16.task = .yes ∧ routeCheck check_b58c4cce1097_16.route e = .yes :=
  completed_iff check_b58c4cce1097_16 e
example : tests check_b58c4cce1097_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十一条（节选）　鼓励钢铁、纺织印染、造纸、石油石化、化工、制革等高耗水企业开展废水深度处理回用。
指定主体实际经办的核对
-/
def check_b58c4cce1097_31 : Rule :=
  ⟨"鼓励钢铁、纺织印染、造纸、石油石化、化工、制革等高耗水企业", "鼓励钢铁、纺织印染、造纸、石油石化、化工、制革等高耗水企业", "开展废水深度处理回用", .routine⟩
theorem rule_b58c4cce1097_31 (e : Evidence) :
    completed check_b58c4cce1097_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_b58c4cce1097_31.scope = .yes ∧
    e.identity check_b58c4cce1097_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b58c4cce1097_31.office check_b58c4cce1097_31.task = .yes ∧
    e.recorded check_b58c4cce1097_31.office check_b58c4cce1097_31.task = .yes ∧ routeCheck check_b58c4cce1097_31.route e = .yes :=
  completed_iff check_b58c4cce1097_31 e
example : tests check_b58c4cce1097_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十二条（节选）　污染土壤责任主体灭失或者不明确的，由所在地县级人民政府负责治理与修复。
指定主体实际经办的核对
-/
def check_b58c4cce1097_32 : Rule :=
  ⟨"污染土壤责任主体灭失或者不明确的，由", "所在地县级人民政府", "负责治理与修复", .routine⟩
theorem rule_b58c4cce1097_32 (e : Evidence) :
    completed check_b58c4cce1097_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_b58c4cce1097_32.scope = .yes ∧
    e.identity check_b58c4cce1097_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b58c4cce1097_32.office check_b58c4cce1097_32.task = .yes ∧
    e.recorded check_b58c4cce1097_32.office check_b58c4cce1097_32.task = .yes ∧ routeCheck check_b58c4cce1097_32.route e = .yes :=
  completed_iff check_b58c4cce1097_32 e
example : tests check_b58c4cce1097_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第八条（节选）　具体办法由自治区人民政府农业农村主管部门制定。
指定主体实际经办的核对
-/
def check_fa1568400a61_8 : Rule :=
  ⟨"具体办法由", "自治区人民政府农业农村主管部门", "制定", .routine⟩
theorem rule_fa1568400a61_8 (e : Evidence) :
    completed check_fa1568400a61_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa1568400a61_8.scope = .yes ∧
    e.identity check_fa1568400a61_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa1568400a61_8.office check_fa1568400a61_8.task = .yes ∧
    e.recorded check_fa1568400a61_8.office check_fa1568400a61_8.task = .yes ∧ routeCheck check_fa1568400a61_8.route e = .yes :=
  completed_iff check_fa1568400a61_8 e
example : tests check_fa1568400a61_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第十三条（节选）　屠宰场所歇业、停业超过六个月的，复产前由县级人民政府农业农村主管部门进行审查、提出意见，并向州、市（地）人民政府（行政公署）农业农村主管部门报告。
指定主体实际经办的核对
-/
def check_fa1568400a61_13 : Rule :=
  ⟨"屠宰场所歇业、停业超过六个月的，复产前由", "县级人民政府农业农村主管部门", "进行审查、提出意见，并向州、市（地）人民政府（行政公署）农业农村主管部门报告", .routine⟩
theorem rule_fa1568400a61_13 (e : Evidence) :
    completed check_fa1568400a61_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa1568400a61_13.scope = .yes ∧
    e.identity check_fa1568400a61_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa1568400a61_13.office check_fa1568400a61_13.task = .yes ∧
    e.recorded check_fa1568400a61_13.office check_fa1568400a61_13.task = .yes ∧ routeCheck check_fa1568400a61_13.route e = .yes :=
  completed_iff check_fa1568400a61_13 e
example : tests check_fa1568400a61_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十四条（节选）　无害化处理的费用和损失，由各级人民政府按照国家和自治区规定给予补助。
指定主体实际经办的核对
-/
def check_fa1568400a61_24 : Rule :=
  ⟨"无害化处理的费用和损失，由", "各级人民政府", "按照国家和自治区规定给予补助", .routine⟩
theorem rule_fa1568400a61_24 (e : Evidence) :
    completed check_fa1568400a61_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa1568400a61_24.scope = .yes ∧
    e.identity check_fa1568400a61_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa1568400a61_24.office check_fa1568400a61_24.task = .yes ∧
    e.recorded check_fa1568400a61_24.office check_fa1568400a61_24.task = .yes ∧ routeCheck check_fa1568400a61_24.route e = .yes :=
  completed_iff check_fa1568400a61_24 e
example : tests check_fa1568400a61_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第十一条（节选）　各级人民政府有关主管部门协助同级地质矿产主管部门对矿产资源勘查、开采进行监督管理。
指定主体实际经办的核对
-/
def check_262cd64c1084_11 : Rule :=
  ⟨"各级人民政府有关主管部门协助同级地质矿产主管部门", "各级人民政府有关主管部门协助同级地质矿产主管部门", "对矿产资源勘查、开采进行监督管理", .routine⟩
theorem rule_262cd64c1084_11 (e : Evidence) :
    completed check_262cd64c1084_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_262cd64c1084_11.scope = .yes ∧
    e.identity check_262cd64c1084_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_262cd64c1084_11.office check_262cd64c1084_11.task = .yes ∧
    e.recorded check_262cd64c1084_11.office check_262cd64c1084_11.task = .yes ∧ routeCheck check_262cd64c1084_11.route e = .yes :=
  completed_iff check_262cd64c1084_11 e
example : tests check_262cd64c1084_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十一条（节选）　因此造成损失的，由矿山建设单位按国家有关规定予以补偿。
指定主体实际经办的核对
-/
def check_262cd64c1084_31 : Rule :=
  ⟨"因此造成损失的，由", "矿山建设单位", "按国家有关规定予以补偿", .routine⟩
theorem rule_262cd64c1084_31 (e : Evidence) :
    completed check_262cd64c1084_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_262cd64c1084_31.scope = .yes ∧
    e.identity check_262cd64c1084_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_262cd64c1084_31.office check_262cd64c1084_31.task = .yes ∧
    e.recorded check_262cd64c1084_31.office check_262cd64c1084_31.task = .yes ∧ routeCheck check_262cd64c1084_31.route e = .yes :=
  completed_iff check_262cd64c1084_31 e
example : tests check_262cd64c1084_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第十三条（节选）　地方统计调查范围内的统计资料，分别由各级人民政府统计机构、乡(镇)统计员依法统一管理。
指定主体实际经办的核对
-/
def check_411e0661be46_13 : Rule :=
  ⟨"地方统计调查范围内的统计资料，分别由", "各级人民政府", "统计机构、乡(镇)统计员依法统一管理", .routine⟩
theorem rule_411e0661be46_13 (e : Evidence) :
    completed check_411e0661be46_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_411e0661be46_13.scope = .yes ∧
    e.identity check_411e0661be46_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_411e0661be46_13.office check_411e0661be46_13.task = .yes ∧
    e.recorded check_411e0661be46_13.office check_411e0661be46_13.task = .yes ∧ routeCheck check_411e0661be46_13.route e = .yes :=
  completed_iff check_411e0661be46_13 e
example : tests check_411e0661be46_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十八条（节选）　本条例具体应用中的问题，由自治区人民政府统计机构负责解释。
指定主体实际经办的核对
-/
def check_411e0661be46_28 : Rule :=
  ⟨"本条例具体应用中的问题，由", "自治区人民政府", "统计机构负责解释", .routine⟩
theorem rule_411e0661be46_28 (e : Evidence) :
    completed check_411e0661be46_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_411e0661be46_28.scope = .yes ∧
    e.identity check_411e0661be46_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_411e0661be46_28.office check_411e0661be46_28.task = .yes ∧
    e.recorded check_411e0661be46_28.office check_411e0661be46_28.task = .yes ∧ routeCheck check_411e0661be46_28.route e = .yes :=
  completed_iff check_411e0661be46_28 e
example : tests check_411e0661be46_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第六条（节选）　具体工作由网信部门负责。
指定主体实际经办的核对
-/
def check_d5b18d4c8fee_6 : Rule :=
  ⟨"具体工作由", "网信部门", "负责", .routine⟩
theorem rule_d5b18d4c8fee_6 (e : Evidence) :
    completed check_d5b18d4c8fee_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d5b18d4c8fee_6.scope = .yes ∧
    e.identity check_d5b18d4c8fee_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d5b18d4c8fee_6.office check_d5b18d4c8fee_6.task = .yes ∧
    e.recorded check_d5b18d4c8fee_6.office check_d5b18d4c8fee_6.task = .yes ∧ routeCheck check_d5b18d4c8fee_6.route e = .yes :=
  completed_iff check_d5b18d4c8fee_6 e
example : tests check_d5b18d4c8fee_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二十一条（节选）　鼓励商业保险公司依照有关规定开展针对老年人的商业养老保险、商业健康保险等相关业务。
指定主体实际经办的核对
-/
def check_5483536fd485_21 : Rule :=
  ⟨"鼓励商业保险公司", "鼓励商业保险公司", "依照有关规定开展针对老年人的商业养老保险、商业健康保险等相关业务", .routine⟩
theorem rule_5483536fd485_21 (e : Evidence) :
    completed check_5483536fd485_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_5483536fd485_21.scope = .yes ∧
    e.identity check_5483536fd485_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5483536fd485_21.office check_5483536fd485_21.task = .yes ∧
    e.recorded check_5483536fd485_21.office check_5483536fd485_21.task = .yes ∧ routeCheck check_5483536fd485_21.route e = .yes :=
  completed_iff check_5483536fd485_21 e
example : tests check_5483536fd485_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第七条（节选）　各级地方工会和产业工会对企业事业单位、社会组织职工代表大会工作进行指导和帮助，支持职工代表大会依法行使职权，协助同级政府和有关部门做好本条例执行情况的监督检查。
指定主体实际经办的核对
-/
def check_f5bd4de48afe_7 : Rule :=
  ⟨"各级地方工会和产业工会", "各级地方工会和产业工会", "对企业事业单位、社会组织职工代表大会工作进行指导和帮助，支持职工代表大会依法行使职权，协助同级政府和有关部门做好本条例执行情况的监督检查", .routine⟩
theorem rule_f5bd4de48afe_7 (e : Evidence) :
    completed check_f5bd4de48afe_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_f5bd4de48afe_7.scope = .yes ∧
    e.identity check_f5bd4de48afe_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f5bd4de48afe_7.office check_f5bd4de48afe_7.task = .yes ∧
    e.recorded check_f5bd4de48afe_7.office check_f5bd4de48afe_7.task = .yes ∧ routeCheck check_f5bd4de48afe_7.route e = .yes :=
  completed_iff check_f5bd4de48afe_7 e
example : tests check_f5bd4de48afe_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第十八条（节选）　职工代表实行常任制，任期与职工代表大会届期一致，可连选连任，具体选举办法由企业事业单位、社会组织工会委员会根据本条例及其他有关规定制定。
指定主体实际经办的核对
-/
def check_f5bd4de48afe_18 : Rule :=
  ⟨"职工代表实行常任制，任期与职工代表大会届期一致，可连选连任，具体选举办法由", "企业事业单位、社会组织工会委员会", "根据本条例及其他有关规定制定", .routine⟩
theorem rule_f5bd4de48afe_18 (e : Evidence) :
    completed check_f5bd4de48afe_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_f5bd4de48afe_18.scope = .yes ∧
    e.identity check_f5bd4de48afe_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f5bd4de48afe_18.office check_f5bd4de48afe_18.task = .yes ∧
    e.recorded check_f5bd4de48afe_18.office check_f5bd4de48afe_18.task = .yes ∧ routeCheck check_f5bd4de48afe_18.route e = .yes :=
  completed_iff check_f5bd4de48afe_18 e
example : tests check_f5bd4de48afe_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十五条（节选）　企业在停产整顿或进入破产程序期间、职工整体或部分待岗等特殊情况下，职工代表资格应予保留，并可继续履行职责。
指定主体实际经办的核对
-/
def check_f5bd4de48afe_25 : Rule :=
  ⟨"企业", "企业", "在停产整顿或进入破产程序期间、职工整体或部分待岗等特殊情况下，职工代表资格应予保留，并可继续履行职责", .routine⟩
theorem rule_f5bd4de48afe_25 (e : Evidence) :
    completed check_f5bd4de48afe_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_f5bd4de48afe_25.scope = .yes ∧
    e.identity check_f5bd4de48afe_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f5bd4de48afe_25.office check_f5bd4de48afe_25.task = .yes ∧
    e.recorded check_f5bd4de48afe_25.office check_f5bd4de48afe_25.task = .yes ∧ routeCheck check_f5bd4de48afe_25.route e = .yes :=
  completed_iff check_f5bd4de48afe_25 e
example : tests check_f5bd4de48afe_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十七条（节选）　职工代表大会选举主席团主持会议。
指定主体实际经办的核对
-/
def check_f5bd4de48afe_27 : Rule :=
  ⟨"职工代表大会选举主席团", "职工代表大会选举主席团", "主持会议", .routine⟩
theorem rule_f5bd4de48afe_27 (e : Evidence) :
    completed check_f5bd4de48afe_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_f5bd4de48afe_27.scope = .yes ∧
    e.identity check_f5bd4de48afe_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f5bd4de48afe_27.office check_f5bd4de48afe_27.task = .yes ∧
    e.recorded check_f5bd4de48afe_27.office check_f5bd4de48afe_27.task = .yes ∧ routeCheck check_f5bd4de48afe_27.route e = .yes :=
  completed_iff check_f5bd4de48afe_27 e
example : tests check_f5bd4de48afe_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三十二条（节选）　企业事业单位、社会组织召开职工代表大会及职工代表大会日常工作所需经费，由本单位在管理费用中列支。
指定主体实际经办的核对
-/
def check_f5bd4de48afe_32 : Rule :=
  ⟨"企业事业单位、社会组织召开职工代表大会及职工代表大会日常工作所需经费，由", "本单位", "在管理费用中列支", .routine⟩
theorem rule_f5bd4de48afe_32 (e : Evidence) :
    completed check_f5bd4de48afe_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_f5bd4de48afe_32.scope = .yes ∧
    e.identity check_f5bd4de48afe_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f5bd4de48afe_32.office check_f5bd4de48afe_32.task = .yes ∧
    e.recorded check_f5bd4de48afe_32.office check_f5bd4de48afe_32.task = .yes ∧ routeCheck check_f5bd4de48afe_32.route e = .yes :=
  completed_iff check_f5bd4de48afe_32 e
example : tests check_f5bd4de48afe_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第二十九条（节选）　县级以上人民政府作为行政执法监督机关的，《行政执法监督决定书》由司法行政部门报请本级人民政府制发。
指定主体实际经办的核对
-/
def check_a1852eeacfb2_29 : Rule :=
  ⟨"县级以上人民政府作为行政执法监督机关的，《行政执法监督决定书》由", "司法行政部门", "报请本级人民政府制发", .routine⟩
theorem rule_a1852eeacfb2_29 (e : Evidence) :
    completed check_a1852eeacfb2_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_a1852eeacfb2_29.scope = .yes ∧
    e.identity check_a1852eeacfb2_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a1852eeacfb2_29.office check_a1852eeacfb2_29.task = .yes ∧
    e.recorded check_a1852eeacfb2_29.office check_a1852eeacfb2_29.task = .yes ∧ routeCheck check_a1852eeacfb2_29.route e = .yes :=
  completed_iff check_a1852eeacfb2_29 e
example : tests check_a1852eeacfb2_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第三条（节选）　自治区市场监督管理部门对自治区计量工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_5b2bb085cd4e_3 : Rule :=
  ⟨"自治区市场监督管理部门", "自治区市场监督管理部门", "对自治区计量工作实施统一监督管理", .routine⟩
theorem rule_5b2bb085cd4e_3 (e : Evidence) :
    completed check_5b2bb085cd4e_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b2bb085cd4e_3.scope = .yes ∧
    e.identity check_5b2bb085cd4e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b2bb085cd4e_3.office check_5b2bb085cd4e_3.task = .yes ∧
    e.recorded check_5b2bb085cd4e_3.office check_5b2bb085cd4e_3.task = .yes ∧ routeCheck check_5b2bb085cd4e_3.route e = .yes :=
  completed_iff check_5b2bb085cd4e_3 e
example : tests check_5b2bb085cd4e_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十四条（节选）　支持企业实施技术改造、质量改进、品牌建设，提升技术创新能力。
指定主体实际经办的核对
-/
def check_a65e1a4bdf0d_14 : Rule :=
  ⟨"支持企业", "支持企业", "实施技术改造、质量改进、品牌建设，提升技术创新能力", .routine⟩
theorem rule_a65e1a4bdf0d_14 (e : Evidence) :
    completed check_a65e1a4bdf0d_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_a65e1a4bdf0d_14.scope = .yes ∧
    e.identity check_a65e1a4bdf0d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a65e1a4bdf0d_14.office check_a65e1a4bdf0d_14.task = .yes ∧
    e.recorded check_a65e1a4bdf0d_14.office check_a65e1a4bdf0d_14.task = .yes ∧ routeCheck check_a65e1a4bdf0d_14.route e = .yes :=
  completed_iff check_a65e1a4bdf0d_14 e
example : tests check_a65e1a4bdf0d_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第六条（节选）　出入境边防检查机关负责出入国（边）境人员、交通运输工具出入境检查，口岸限定区域管理等职责。
指定主体实际经办的核对
-/
def check_a83d2f297a4a_6 : Rule :=
  ⟨"出入境边防检查机关", "出入境边防检查机关", "负责出入国（边）境人员、交通运输工具出入境检查，口岸限定区域管理等职责", .routine⟩
theorem rule_a83d2f297a4a_6 (e : Evidence) :
    completed check_a83d2f297a4a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_a83d2f297a4a_6.scope = .yes ∧
    e.identity check_a83d2f297a4a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a83d2f297a4a_6.office check_a83d2f297a4a_6.task = .yes ∧
    e.recorded check_a83d2f297a4a_6.office check_a83d2f297a4a_6.task = .yes ∧ routeCheck check_a83d2f297a4a_6.route e = .yes :=
  completed_iff check_a83d2f297a4a_6 e
example : tests check_a83d2f297a4a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第五条（节选）　自治区交通运输主管部门负责全区道路运输指导和监督管理工作。
指定主体实际经办的核对
-/
def check_cf90d061170f_5 : Rule :=
  ⟨"自治区交通运输主管部门", "自治区交通运输主管部门", "负责全区道路运输指导和监督管理工作", .routine⟩
theorem rule_cf90d061170f_5 (e : Evidence) :
    completed check_cf90d061170f_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_cf90d061170f_5.scope = .yes ∧
    e.identity check_cf90d061170f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cf90d061170f_5.office check_cf90d061170f_5.task = .yes ∧
    e.recorded check_cf90d061170f_5.office check_cf90d061170f_5.task = .yes ∧ routeCheck check_cf90d061170f_5.route e = .yes :=
  completed_iff check_cf90d061170f_5 e
example : tests check_cf90d061170f_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第四条（节选）　铁路沿线乡（镇）人民政府、街道办事处依法做好铁路安全保障相关工作。
指定主体实际经办的核对
-/
def check_4dbc59060259_4 : Rule :=
  ⟨"铁路沿线乡（镇）人民政府、街道办事处", "铁路沿线乡（镇）人民政府、街道办事处", "依法做好铁路安全保障相关工作", .routine⟩
theorem rule_4dbc59060259_4 (e : Evidence) :
    completed check_4dbc59060259_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_4dbc59060259_4.scope = .yes ∧
    e.identity check_4dbc59060259_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4dbc59060259_4.office check_4dbc59060259_4.task = .yes ∧
    e.recorded check_4dbc59060259_4.office check_4dbc59060259_4.task = .yes ∧ routeCheck check_4dbc59060259_4.route e = .yes :=
  completed_iff check_4dbc59060259_4 e
example : tests check_4dbc59060259_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十四条（节选）　铁路沿线州、市（地）人民政府（行政公署）与铁路运输企业做好铁路沿线安全环境管理相关组织协调工作。
指定主体实际经办的核对
-/
def check_4dbc59060259_34 : Rule :=
  ⟨"铁路沿线州、市（地）人民政府（行政公署）与铁路运输企业做好铁路沿线安全环境管理相关组织", "铁路沿线州、市（地）人民政府（行政公署）与铁路运输企业做好铁路沿线安全环境管理相关组织", "协调工作", .routine⟩
theorem rule_4dbc59060259_34 (e : Evidence) :
    completed check_4dbc59060259_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_4dbc59060259_34.scope = .yes ∧
    e.identity check_4dbc59060259_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4dbc59060259_34.office check_4dbc59060259_34.task = .yes ∧
    e.recorded check_4dbc59060259_34.office check_4dbc59060259_34.task = .yes ∧ routeCheck check_4dbc59060259_34.route e = .yes :=
  completed_iff check_4dbc59060259_34 e
example : tests check_4dbc59060259_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第七条（节选）　用人单位工会依法组织和代表职工方与用人单位进行集体协商，维护职工合法权益。
指定主体实际经办的核对
-/
def check_505ecf508649_7 : Rule :=
  ⟨"用人单位工会", "用人单位工会", "依法组织和代表职工方与用人单位进行集体协商，维护职工合法权益", .routine⟩
theorem rule_505ecf508649_7 (e : Evidence) :
    completed check_505ecf508649_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_505ecf508649_7.scope = .yes ∧
    e.identity check_505ecf508649_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_505ecf508649_7.office check_505ecf508649_7.task = .yes ∧
    e.recorded check_505ecf508649_7.office check_505ecf508649_7.task = .yes ∧ routeCheck check_505ecf508649_7.route e = .yes :=
  completed_iff check_505ecf508649_7 e
example : tests check_505ecf508649_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第十七条（节选）　职工方协商代表由用人单位工会推荐，经职工（代表）大会通过。
指定主体实际经办的核对
-/
def check_505ecf508649_17 : Rule :=
  ⟨"职工方协商代表由", "用人单位工会", "推荐，经职工（代表）大会通过", .routine⟩
theorem rule_505ecf508649_17 (e : Evidence) :
    completed check_505ecf508649_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_505ecf508649_17.scope = .yes ∧
    e.identity check_505ecf508649_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_505ecf508649_17.office check_505ecf508649_17.task = .yes ∧
    e.recorded check_505ecf508649_17.office check_505ecf508649_17.task = .yes ∧ routeCheck check_505ecf508649_17.route e = .yes :=
  completed_iff check_505ecf508649_17 e
example : tests check_505ecf508649_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第十八条（节选）　工会主席空缺的，首席代表由工会负责人担任。
指定主体实际经办的核对
-/
def check_505ecf508649_18 : Rule :=
  ⟨"工会主席空缺的，首席代表由", "工会负责人", "担任", .routine⟩
theorem rule_505ecf508649_18 (e : Evidence) :
    completed check_505ecf508649_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_505ecf508649_18.scope = .yes ∧
    e.identity check_505ecf508649_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_505ecf508649_18.office check_505ecf508649_18.task = .yes ∧
    e.recorded check_505ecf508649_18.office check_505ecf508649_18.task = .yes ∧ routeCheck check_505ecf508649_18.route e = .yes :=
  completed_iff check_505ecf508649_18 e
example : tests check_505ecf508649_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十九条（节选）　尚未建立区域性、行业性工会的，协商代表由上级工会选派或者组织区域、行业内职工民主推选产生。
指定主体实际经办的核对
-/
def check_505ecf508649_39 : Rule :=
  ⟨"尚未建立区域性、行业性工会的，协商代表由", "上级工会", "选派或者组织区域、行业内职工民主推选产生", .routine⟩
theorem rule_505ecf508649_39 (e : Evidence) :
    completed check_505ecf508649_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_505ecf508649_39.scope = .yes ∧
    e.identity check_505ecf508649_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_505ecf508649_39.office check_505ecf508649_39.task = .yes ∧
    e.recorded check_505ecf508649_39.office check_505ecf508649_39.task = .yes ∧ routeCheck check_505ecf508649_39.route e = .yes :=
  completed_iff check_505ecf508649_39 e
example : tests check_505ecf508649_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0
原文节选
第六条（节选）　村（居）民委员会在主要交通路口、周边水域、人员密集场所悬挂标语，制作宣传板报（墙报），开展预防中小学生溺水宣传教育。
指定主体实际经办的核对
-/
def check_298db472d5aa_6 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "在主要交通路口、周边水域、人员密集场所悬挂标语，制作宣传板报（墙报），开展预防中小学生溺水宣传教育", .routine⟩
theorem rule_298db472d5aa_6 (e : Evidence) :
    completed check_298db472d5aa_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_298db472d5aa_6.scope = .yes ∧
    e.identity check_298db472d5aa_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_298db472d5aa_6.office check_298db472d5aa_6.task = .yes ∧
    e.recorded check_298db472d5aa_6.office check_298db472d5aa_6.task = .yes ∧ routeCheck check_298db472d5aa_6.route e = .yes :=
  completed_iff check_298db472d5aa_6 e
example : tests check_298db472d5aa_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

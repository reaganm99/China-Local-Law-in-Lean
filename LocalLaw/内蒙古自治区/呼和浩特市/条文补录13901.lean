import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第二十二条（节选）　各旗县区人民代表大会常务委员会根据人大代表之家（站）工作需要，坚持专兼职结合原则，配备日常工作队伍，具备条件的可安排专职工作人员，负责人大代表之家（站）开展活动的具体组织协调、服务保障等工作。
指定主体实际经办的核对
-/
def check_271db2382d6f_22 : Rule :=
  ⟨"各旗县区人民代表大会常务委员会", "各旗县区人民代表大会常务委员会", "根据人大代表之家（站）工作需要，坚持专兼职结合原则，配备日常工作队伍，具备条件的可安排专职工作人员，负责人大代表之家（站）开展活动的具体组织协调、服务保障等工作", .routine⟩
theorem rule_271db2382d6f_22 (e : Evidence) :
    completed check_271db2382d6f_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_271db2382d6f_22.scope = .yes ∧
    e.identity check_271db2382d6f_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_271db2382d6f_22.office check_271db2382d6f_22.task = .yes ∧
    e.recorded check_271db2382d6f_22.office check_271db2382d6f_22.task = .yes ∧ routeCheck check_271db2382d6f_22.route e = .yes :=
  completed_iff check_271db2382d6f_22 e
example : tests check_271db2382d6f_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第三十八条（节选）　无固定收入的代表履行代表职责时，由财政给予补贴。
指定主体实际经办的核对
-/
def check_271db2382d6f_38 : Rule :=
  ⟨"无固定收入的代表履行代表职责时，由", "财政", "给予补贴", .routine⟩
theorem rule_271db2382d6f_38 (e : Evidence) :
    completed check_271db2382d6f_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_271db2382d6f_38.scope = .yes ∧
    e.identity check_271db2382d6f_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_271db2382d6f_38.office check_271db2382d6f_38.task = .yes ∧
    e.recorded check_271db2382d6f_38.office check_271db2382d6f_38.task = .yes ∧ routeCheck check_271db2382d6f_38.route e = .yes :=
  completed_iff check_271db2382d6f_38 e
example : tests check_271db2382d6f_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第七条（节选）　常务委员会在本行政区域内，保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行。
指定主体实际经办的核对
-/
def check_1e6d29cf4ee6_7 : Rule :=
  ⟨"常务委员会", "常务委员会", "在本行政区域内，保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行", .routine⟩
theorem rule_1e6d29cf4ee6_7 (e : Evidence) :
    completed check_1e6d29cf4ee6_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_1e6d29cf4ee6_7.scope = .yes ∧
    e.identity check_1e6d29cf4ee6_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1e6d29cf4ee6_7.office check_1e6d29cf4ee6_7.task = .yes ∧
    e.recorded check_1e6d29cf4ee6_7.office check_1e6d29cf4ee6_7.task = .yes ∧ routeCheck check_1e6d29cf4ee6_7.route e = .yes :=
  completed_iff check_1e6d29cf4ee6_7 e
example : tests check_1e6d29cf4ee6_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第九条（节选）　各级绿化委员会按照义务植树的规划、年度计划，因地制宜划定义务植树区，建立义务植树基地。
指定主体实际经办的核对
-/
def check_8b889ea7ac66_9 : Rule :=
  ⟨"各级绿化委员会", "各级绿化委员会", "按照义务植树的规划、年度计划，因地制宜划定义务植树区，建立义务植树基地", .routine⟩
theorem rule_8b889ea7ac66_9 (e : Evidence) :
    completed check_8b889ea7ac66_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b889ea7ac66_9.scope = .yes ∧
    e.identity check_8b889ea7ac66_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b889ea7ac66_9.office check_8b889ea7ac66_9.task = .yes ∧
    e.recorded check_8b889ea7ac66_9.office check_8b889ea7ac66_9.task = .yes ∧ routeCheck check_8b889ea7ac66_9.route e = .yes :=
  completed_iff check_8b889ea7ac66_9 e
example : tests check_8b889ea7ac66_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第二十八条（节选）　市、旗县区人民政府按照本市一园多区总体布局，合力推进呼和浩特人力资源服务产业园创新发展，打造人力资源服务高质量发展平台。
指定主体实际经办的核对
-/
def check_b867e2a67988_28 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "按照本市一园多区总体布局，合力推进呼和浩特人力资源服务产业园创新发展，打造人力资源服务高质量发展平台", .routine⟩
theorem rule_b867e2a67988_28 (e : Evidence) :
    completed check_b867e2a67988_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_b867e2a67988_28.scope = .yes ∧
    e.identity check_b867e2a67988_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b867e2a67988_28.office check_b867e2a67988_28.task = .yes ∧
    e.recorded check_b867e2a67988_28.office check_b867e2a67988_28.task = .yes ∧ routeCheck check_b867e2a67988_28.route e = .yes :=
  completed_iff check_b867e2a67988_28 e
example : tests check_b867e2a67988_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十六条（节选）　旗县区人民政府人力资源和社会保障行政部门对毕业年度高校毕业生、城乡未继续升学应届初高中毕业生、农村转移就业劳动者、城镇登记失业人员、就业困难人员等重点群体以及符合条件的企业职工，组织开展补贴性职业技能培训。
指定主体实际经办的核对
-/
def check_b867e2a67988_36 : Rule :=
  ⟨"旗县区人民政府人力资源和社会保障行政部门", "旗县区人民政府人力资源和社会保障行政部门", "对毕业年度高校毕业生、城乡未继续升学应届初高中毕业生、农村转移就业劳动者、城镇登记失业人员、就业困难人员等重点群体以及符合条件的企业职工，组织开展补贴性职业技能培训", .routine⟩
theorem rule_b867e2a67988_36 (e : Evidence) :
    completed check_b867e2a67988_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_b867e2a67988_36.scope = .yes ∧
    e.identity check_b867e2a67988_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b867e2a67988_36.office check_b867e2a67988_36.task = .yes ∧
    e.recorded check_b867e2a67988_36.office check_b867e2a67988_36.task = .yes ∧ routeCheck check_b867e2a67988_36.route e = .yes :=
  completed_iff check_b867e2a67988_36 e
example : tests check_b867e2a67988_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第八条（节选）　市、旗县区人民政府对接诉即办工作中绩效考核为优秀的承办单位和贡献突出的地区、单位和个人，给予表彰、奖励，宣传推广先进经验。
指定主体实际经办的核对
-/
def check_31938b23826a_8 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "对接诉即办工作中绩效考核为优秀的承办单位和贡献突出的地区、单位和个人，给予表彰、奖励，宣传推广先进经验", .routine⟩
theorem rule_31938b23826a_8 (e : Evidence) :
    completed check_31938b23826a_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_31938b23826a_8.scope = .yes ∧
    e.identity check_31938b23826a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_31938b23826a_8.office check_31938b23826a_8.task = .yes ∧
    e.recorded check_31938b23826a_8.office check_31938b23826a_8.task = .yes ∧ routeCheck check_31938b23826a_8.route e = .yes :=
  completed_iff check_31938b23826a_8 e
example : tests check_31938b23826a_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第二十八条（节选）　旅游行政主管部门对旅游区(点)质量等级、旅行社类别、旅游饭店(宾馆)星级实行公告制度。
指定主体实际经办的核对
-/
def check_664afed4335e_28 : Rule :=
  ⟨"旅游行政主管部门", "旅游行政主管部门", "对旅游区(点)质量等级、旅行社类别、旅游饭店(宾馆)星级实行公告制度", .routine⟩
theorem rule_664afed4335e_28 (e : Evidence) :
    completed check_664afed4335e_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_664afed4335e_28.scope = .yes ∧
    e.identity check_664afed4335e_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_664afed4335e_28.office check_664afed4335e_28.task = .yes ∧
    e.recorded check_664afed4335e_28.office check_664afed4335e_28.task = .yes ∧ routeCheck check_664afed4335e_28.route e = .yes :=
  completed_iff check_664afed4335e_28 e
example : tests check_664afed4335e_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第六条（节选）　市和旗县区人民政府对社会力量举办的残疾人供养、抚养、托养、康复等机构给予政策优惠和扶持。
指定主体实际经办的核对
-/
def check_b0f34160bb11_6 : Rule :=
  ⟨"市和旗县区人民政府", "市和旗县区人民政府", "对社会力量举办的残疾人供养、抚养、托养、康复等机构给予政策优惠和扶持", .routine⟩
theorem rule_b0f34160bb11_6 (e : Evidence) :
    completed check_b0f34160bb11_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0f34160bb11_6.scope = .yes ∧
    e.identity check_b0f34160bb11_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0f34160bb11_6.office check_b0f34160bb11_6.task = .yes ∧
    e.recorded check_b0f34160bb11_6.office check_b0f34160bb11_6.task = .yes ∧ routeCheck check_b0f34160bb11_6.route e = .yes :=
  completed_iff check_b0f34160bb11_6 e
example : tests check_b0f34160bb11_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第七条（节选）　具体办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_b0f34160bb11_7 : Rule :=
  ⟨"具体办法由", "市人民政府", "制定", .routine⟩
theorem rule_b0f34160bb11_7 (e : Evidence) :
    completed check_b0f34160bb11_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0f34160bb11_7.scope = .yes ∧
    e.identity check_b0f34160bb11_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0f34160bb11_7.office check_b0f34160bb11_7.task = .yes ∧
    e.recorded check_b0f34160bb11_7.office check_b0f34160bb11_7.task = .yes ∧ routeCheck check_b0f34160bb11_7.route e = .yes :=
  completed_iff check_b0f34160bb11_7 e
example : tests check_b0f34160bb11_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第三条（节选）　爱国卫生工作坚持政府领导、部门协作、全民参与、依法治理、改革创新、科学指导的原则。
指定主体实际经办的核对
-/
def check_0efe65f382f1_3 : Rule :=
  ⟨"爱国卫生工作坚持政府", "爱国卫生工作坚持政府", "领导、部门协作、全民参与、依法治理、改革创新、科学指导的原则", .routine⟩
theorem rule_0efe65f382f1_3 (e : Evidence) :
    completed check_0efe65f382f1_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_0efe65f382f1_3.scope = .yes ∧
    e.identity check_0efe65f382f1_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0efe65f382f1_3.office check_0efe65f382f1_3.task = .yes ∧
    e.recorded check_0efe65f382f1_3.office check_0efe65f382f1_3.task = .yes ∧ routeCheck check_0efe65f382f1_3.route e = .yes :=
  completed_iff check_0efe65f382f1_3 e
example : tests check_0efe65f382f1_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第十四条（节选）　市人民政府制定优惠政策，促进科学技术成果转化，支持企业、高等院校、科学技术研究开发机构等单位在本市建立科学技术研究开发机构和科学技术成果转化基地，鼓励科学技术人员从事科学技术成果转化、技术咨询和技术服务等工作。
指定主体实际经办的核对
-/
def check_adc4bb2b4d44_14 : Rule :=
  ⟨"市人民政府", "市人民政府", "制定优惠政策，促进科学技术成果转化，支持企业、高等院校、科学技术研究开发机构等单位在本市建立科学技术研究开发机构和科学技术成果转化基地，鼓励科学技术人员从事科学技术成果转化、技术咨询和技术服务等工作", .routine⟩
theorem rule_adc4bb2b4d44_14 (e : Evidence) :
    completed check_adc4bb2b4d44_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_adc4bb2b4d44_14.scope = .yes ∧
    e.identity check_adc4bb2b4d44_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_adc4bb2b4d44_14.office check_adc4bb2b4d44_14.task = .yes ∧
    e.recorded check_adc4bb2b4d44_14.office check_adc4bb2b4d44_14.task = .yes ∧ routeCheck check_adc4bb2b4d44_14.route e = .yes :=
  completed_iff check_adc4bb2b4d44_14 e
example : tests check_adc4bb2b4d44_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第四条（节选）　市、旗县区人民政府对本行政区域内耕地污染防治和安全利用负责，并加强对耕地污染防治工作的领导，组织、协调、督促有关部门依法履行耕地污染防治监督管理职责。
指定主体实际经办的核对
-/
def check_869544b9b7d2_4 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "对本行政区域内耕地污染防治和安全利用负责，并加强对耕地污染防治工作的领导，组织、协调、督促有关部门依法履行耕地污染防治监督管理职责", .routine⟩
theorem rule_869544b9b7d2_4 (e : Evidence) :
    completed check_869544b9b7d2_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_869544b9b7d2_4.scope = .yes ∧
    e.identity check_869544b9b7d2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_869544b9b7d2_4.office check_869544b9b7d2_4.task = .yes ∧
    e.recorded check_869544b9b7d2_4.office check_869544b9b7d2_4.task = .yes ∧ routeCheck check_869544b9b7d2_4.route e = .yes :=
  completed_iff check_869544b9b7d2_4 e
example : tests check_869544b9b7d2_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第十三条（节选）　开发区参照实行独立财政管理体制，预算决算纳入市本级预算决算并单独列示。
指定主体实际经办的核对
-/
def check_0cf026b22bab_13 : Rule :=
  ⟨"开发区参照实行独立财政", "开发区参照实行独立财政", "管理体制，预算决算纳入市本级预算决算并单独列示", .routine⟩
theorem rule_0cf026b22bab_13 (e : Evidence) :
    completed check_0cf026b22bab_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cf026b22bab_13.scope = .yes ∧
    e.identity check_0cf026b22bab_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cf026b22bab_13.office check_0cf026b22bab_13.task = .yes ∧
    e.recorded check_0cf026b22bab_13.office check_0cf026b22bab_13.task = .yes ∧ routeCheck check_0cf026b22bab_13.route e = .yes :=
  completed_iff check_0cf026b22bab_13 e
example : tests check_0cf026b22bab_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

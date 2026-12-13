import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第四条（节选）　市、县（市、区）人民政府领导、组织中小学校、幼儿园的规划建设，将中小学校、幼儿园规划建设纳入国民经济和社会发展规划、城乡规划和土地利用总体规划，建立联席会议制度，协调解决中小学校、幼儿园规划建设的重大问题。
指定主体实际经办的核对
-/
def check_664e89766914_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "领导、组织中小学校、幼儿园的规划建设，将中小学校、幼儿园规划建设纳入国民经济和社会发展规划、城乡规划和土地利用总体规划，建立联席会议制度，协调解决中小学校、幼儿园规划建设的重大问题", .routine⟩
theorem rule_664e89766914_4 (e : Evidence) :
    completed check_664e89766914_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_664e89766914_4.scope = .yes ∧
    e.identity check_664e89766914_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_664e89766914_4.office check_664e89766914_4.task = .yes ∧
    e.recorded check_664e89766914_4.office check_664e89766914_4.task = .yes ∧ routeCheck check_664e89766914_4.route e = .yes :=
  completed_iff check_664e89766914_4 e
example : tests check_664e89766914_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第四十三条（节选）　本条例施行前，建设单位没有按照规划要求配建中小学校、幼儿园的，由市、县（市、区）人民政府组织有关部门依法处理。
指定主体实际经办的核对
-/
def check_664e89766914_43 : Rule :=
  ⟨"本条例施行前，建设单位没有按照规划要求配建中小学校、幼儿园的，由", "市、县（市、区）人民政府", "组织有关部门依法处理", .routine⟩
theorem rule_664e89766914_43 (e : Evidence) :
    completed check_664e89766914_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_664e89766914_43.scope = .yes ∧
    e.identity check_664e89766914_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_664e89766914_43.office check_664e89766914_43.task = .yes ∧
    e.recorded check_664e89766914_43.office check_664e89766914_43.task = .yes ∧ routeCheck check_664e89766914_43.route e = .yes :=
  completed_iff check_664e89766914_43 e
example : tests check_664e89766914_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第六条（节选）　结建人防工程由建设单位投资建设。
指定主体实际经办的核对
-/
def check_3e9bd1489c3a_6 : Rule :=
  ⟨"结建人防工程由", "建设单位", "投资建设", .routine⟩
theorem rule_3e9bd1489c3a_6 (e : Evidence) :
    completed check_3e9bd1489c3a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_3e9bd1489c3a_6.scope = .yes ∧
    e.identity check_3e9bd1489c3a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3e9bd1489c3a_6.office check_3e9bd1489c3a_6.task = .yes ∧
    e.recorded check_3e9bd1489c3a_6.office check_3e9bd1489c3a_6.task = .yes ∧ routeCheck check_3e9bd1489c3a_6.route e = .yes :=
  completed_iff check_3e9bd1489c3a_6 e
example : tests check_3e9bd1489c3a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第十三条（节选）　科技服务机构和组织依法享受有关税收优惠政策。
指定主体实际经办的核对
-/
def check_c37173d4ef99_13 : Rule :=
  ⟨"科技服务机构和组织", "科技服务机构和组织", "依法享受有关税收优惠政策", .routine⟩
theorem rule_c37173d4ef99_13 (e : Evidence) :
    completed check_c37173d4ef99_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_c37173d4ef99_13.scope = .yes ∧
    e.identity check_c37173d4ef99_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c37173d4ef99_13.office check_c37173d4ef99_13.task = .yes ∧
    e.recorded check_c37173d4ef99_13.office check_c37173d4ef99_13.task = .yes ∧ routeCheck check_c37173d4ef99_13.route e = .yes :=
  completed_iff check_c37173d4ef99_13 e
example : tests check_c37173d4ef99_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第三十条（节选）　各级人民政府及有关部门对下述净化和保护教育环境成绩突出的单位和个人，给予精神鼓励和物质奖励。
指定主体实际经办的核对
-/
def check_4a7065597de8_30 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "对下述净化和保护教育环境成绩突出的单位和个人，给予精神鼓励和物质奖励", .routine⟩
theorem rule_4a7065597de8_30 (e : Evidence) :
    completed check_4a7065597de8_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a7065597de8_30.scope = .yes ∧
    e.identity check_4a7065597de8_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a7065597de8_30.office check_4a7065597de8_30.task = .yes ∧
    e.recorded check_4a7065597de8_30.office check_4a7065597de8_30.task = .yes ∧ routeCheck check_4a7065597de8_30.route e = .yes :=
  completed_iff check_4a7065597de8_30 e
example : tests check_4a7065597de8_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第二十六条（节选）　养老机构依法享受国家规定的税收减免优惠。
指定主体实际经办的核对
-/
def check_b05487710c02_26 : Rule :=
  ⟨"养老机构", "养老机构", "依法享受国家规定的税收减免优惠", .routine⟩
theorem rule_b05487710c02_26 (e : Evidence) :
    completed check_b05487710c02_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_b05487710c02_26.scope = .yes ∧
    e.identity check_b05487710c02_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b05487710c02_26.office check_b05487710c02_26.task = .yes ∧
    e.recorded check_b05487710c02_26.office check_b05487710c02_26.task = .yes ∧ routeCheck check_b05487710c02_26.route e = .yes :=
  completed_iff check_b05487710c02_26 e
example : tests check_b05487710c02_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第二十四条（节选）　具体管理办法根据需要由市人民政府制定。
指定主体实际经办的核对
-/
def check_02613bc8e383_24 : Rule :=
  ⟨"具体管理办法根据需要由", "市人民政府", "制定", .routine⟩
theorem rule_02613bc8e383_24 (e : Evidence) :
    completed check_02613bc8e383_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_02613bc8e383_24.scope = .yes ∧
    e.identity check_02613bc8e383_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_02613bc8e383_24.office check_02613bc8e383_24.task = .yes ∧
    e.recorded check_02613bc8e383_24.office check_02613bc8e383_24.task = .yes ∧ routeCheck check_02613bc8e383_24.route e = .yes :=
  completed_iff check_02613bc8e383_24 e
example : tests check_02613bc8e383_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第二十三条（节选）　馆藏档案的开放审核，由城乡建设档案管理机构会同档案形成单位或者移交单位共同负责。
指定主体共同办理的核对
-/
def check_3241ce50f9c9_23 : Rule :=
  ⟨"馆藏档案的开放审核，由", "城乡建设档案管理机构", "会同档案形成单位或者移交单位共同负责", .coordination⟩
theorem rule_3241ce50f9c9_23 (e : Evidence) :
    completed check_3241ce50f9c9_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_3241ce50f9c9_23.scope = .yes ∧
    e.identity check_3241ce50f9c9_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3241ce50f9c9_23.office check_3241ce50f9c9_23.task = .yes ∧
    e.recorded check_3241ce50f9c9_23.office check_3241ce50f9c9_23.task = .yes ∧ routeCheck check_3241ce50f9c9_23.route e = .yes :=
  completed_iff check_3241ce50f9c9_23 e
example : tests check_3241ce50f9c9_23 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第三十五条（节选）　重点排污工业企业和重点排水户，由市城市排水主管部门会同有关部门确定并向社会公布。
指定主体共同办理的核对
-/
def check_67c417e9b154_35 : Rule :=
  ⟨"重点排污工业企业和重点排水户，由", "市城市排水主管部门", "会同有关部门确定并向社会公布", .coordination⟩
theorem rule_67c417e9b154_35 (e : Evidence) :
    completed check_67c417e9b154_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_67c417e9b154_35.scope = .yes ∧
    e.identity check_67c417e9b154_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_67c417e9b154_35.office check_67c417e9b154_35.task = .yes ∧
    e.recorded check_67c417e9b154_35.office check_67c417e9b154_35.task = .yes ∧ routeCheck check_67c417e9b154_35.route e = .yes :=
  completed_iff check_67c417e9b154_35 e
example : tests check_67c417e9b154_35 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第五条（节选）　市城市道路主管部门根据城市道路年度养护、维修计划，按照城市道路的等级、数量及养护和维修的定额逐年核定养护、维修经费，统一安排养护、维修资金。
指定主体实际经办的核对
-/
def check_4875b17260ec_5 : Rule :=
  ⟨"市城市道路主管部门", "市城市道路主管部门", "根据城市道路年度养护、维修计划，按照城市道路的等级、数量及养护和维修的定额逐年核定养护、维修经费，统一安排养护、维修资金", .routine⟩
theorem rule_4875b17260ec_5 (e : Evidence) :
    completed check_4875b17260ec_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_4875b17260ec_5.scope = .yes ∧
    e.identity check_4875b17260ec_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4875b17260ec_5.office check_4875b17260ec_5.task = .yes ∧
    e.recorded check_4875b17260ec_5.office check_4875b17260ec_5.task = .yes ∧ routeCheck check_4875b17260ec_5.route e = .yes :=
  completed_iff check_4875b17260ec_5 e
example : tests check_4875b17260ec_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第三条（节选）　奖励和保护见义勇为人员的工作由市、县（市、区）人民政府组织实施。
指定主体实际经办的核对
-/
def check_86a89776543f_3 : Rule :=
  ⟨"奖励和保护见义勇为人员的工作由", "市、县（市、区）人民政府", "组织实施", .routine⟩
theorem rule_86a89776543f_3 (e : Evidence) :
    completed check_86a89776543f_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_86a89776543f_3.scope = .yes ∧
    e.identity check_86a89776543f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_86a89776543f_3.office check_86a89776543f_3.task = .yes ∧
    e.recorded check_86a89776543f_3.office check_86a89776543f_3.task = .yes ∧ routeCheck check_86a89776543f_3.route e = .yes :=
  completed_iff check_86a89776543f_3 e
example : tests check_86a89776543f_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第四十七条（节选）　维修资金由市、县（市）房产主管部门确定的维修资金管理机构管理。
指定主体实际经办的核对
-/
def check_a9475638fdb3_47 : Rule :=
  ⟨"维修资金由", "市、县（市）房产主管部门", "确定的维修资金管理机构管理", .routine⟩
theorem rule_a9475638fdb3_47 (e : Evidence) :
    completed check_a9475638fdb3_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_a9475638fdb3_47.scope = .yes ∧
    e.identity check_a9475638fdb3_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a9475638fdb3_47.office check_a9475638fdb3_47.task = .yes ∧
    e.recorded check_a9475638fdb3_47.office check_a9475638fdb3_47.task = .yes ∧ routeCheck check_a9475638fdb3_47.route e = .yes :=
  completed_iff check_a9475638fdb3_47 e
example : tests check_a9475638fdb3_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第五条（节选）　市、县（市、区）人民政府领导本行政区域内的献血工作，制定献血工作规划，保障献血工作经费，将献血工作纳入精神文明建设活动内容，组织、协调有关部门共同做好献血工作。
指定主体实际经办的核对
-/
def check_0d1e46b165a9_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "领导本行政区域内的献血工作，制定献血工作规划，保障献血工作经费，将献血工作纳入精神文明建设活动内容，组织、协调有关部门共同做好献血工作", .routine⟩
theorem rule_0d1e46b165a9_5 (e : Evidence) :
    completed check_0d1e46b165a9_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0d1e46b165a9_5.scope = .yes ∧
    e.identity check_0d1e46b165a9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0d1e46b165a9_5.office check_0d1e46b165a9_5.task = .yes ∧
    e.recorded check_0d1e46b165a9_5.office check_0d1e46b165a9_5.task = .yes ∧ routeCheck check_0d1e46b165a9_5.route e = .yes :=
  completed_iff check_0d1e46b165a9_5 e
example : tests check_0d1e46b165a9_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第四十八条（节选）　市、县（市、区）人民政府、开发区管理委员会设立促进绿色转型专项奖励资金，用于奖励促进绿色转型工作中成绩显著的单位和个人。
指定主体实际经办的核对
-/
def check_85861e3d6f3a_48 : Rule :=
  ⟨"市、县（市、区）人民政府、开发区管理委员会", "市、县（市、区）人民政府、开发区管理委员会", "设立促进绿色转型专项奖励资金，用于奖励促进绿色转型工作中成绩显著的单位和个人", .routine⟩
theorem rule_85861e3d6f3a_48 (e : Evidence) :
    completed check_85861e3d6f3a_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_85861e3d6f3a_48.scope = .yes ∧
    e.identity check_85861e3d6f3a_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_85861e3d6f3a_48.office check_85861e3d6f3a_48.task = .yes ∧
    e.recorded check_85861e3d6f3a_48.office check_85861e3d6f3a_48.task = .yes ∧ routeCheck check_85861e3d6f3a_48.route e = .yes :=
  completed_iff check_85861e3d6f3a_48 e
example : tests check_85861e3d6f3a_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第五条（节选）　市、县（市、区）人民政府领导艾滋病防治工作，将其纳入国民经济和社会发展计划，所需防治经费列入本级财政预算。
指定主体实际经办的核对
-/
def check_dad72953b103_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "领导艾滋病防治工作，将其纳入国民经济和社会发展计划，所需防治经费列入本级财政预算", .routine⟩
theorem rule_dad72953b103_5 (e : Evidence) :
    completed check_dad72953b103_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_dad72953b103_5.scope = .yes ∧
    e.identity check_dad72953b103_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dad72953b103_5.office check_dad72953b103_5.task = .yes ∧
    e.recorded check_dad72953b103_5.office check_dad72953b103_5.task = .yes ∧ routeCheck check_dad72953b103_5.route e = .yes :=
  completed_iff check_dad72953b103_5 e
example : tests check_dad72953b103_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

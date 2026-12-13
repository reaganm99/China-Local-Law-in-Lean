import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第六条（节选）　州、县（市）、乡（镇）人民政府统一领导本行政区域城乡特色风貌的规划、建设和管理，所需经费纳入同级财政预算。
指定主体实际经办的核对
-/
def check_0425870c453e_6 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "州、县（市）、乡（镇）人民政府", "统一领导本行政区域城乡特色风貌的规划、建设和管理，所需经费纳入同级财政预算", .routine⟩
theorem rule_0425870c453e_6 (e : Evidence) :
    completed check_0425870c453e_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_0425870c453e_6.scope = .yes ∧
    e.identity check_0425870c453e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0425870c453e_6.office check_0425870c453e_6.task = .yes ∧
    e.recorded check_0425870c453e_6.office check_0425870c453e_6.task = .yes ∧ routeCheck check_0425870c453e_6.route e = .yes :=
  completed_iff check_0425870c453e_6 e
example : tests check_0425870c453e_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第八条（节选）　乡（镇）人民政府按照州、县（市）人民政府的要求，做好城乡特色风貌的规划、建设和管理相关工作。
指定主体实际经办的核对
-/
def check_0425870c453e_8 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "按照州、县（市）人民政府的要求，做好城乡特色风貌的规划、建设和管理相关工作", .routine⟩
theorem rule_0425870c453e_8 (e : Evidence) :
    completed check_0425870c453e_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_0425870c453e_8.scope = .yes ∧
    e.identity check_0425870c453e_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0425870c453e_8.office check_0425870c453e_8.task = .yes ∧
    e.recorded check_0425870c453e_8.office check_0425870c453e_8.task = .yes ∧ routeCheck check_0425870c453e_8.route e = .yes :=
  completed_iff check_0425870c453e_8 e
example : tests check_0425870c453e_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第九条（节选）　城乡特色风貌控制区划定办法由州人民政府制定。
指定主体实际经办的核对
-/
def check_0425870c453e_9 : Rule :=
  ⟨"城乡特色风貌控制区划定办法由", "州人民政府", "制定", .routine⟩
theorem rule_0425870c453e_9 (e : Evidence) :
    completed check_0425870c453e_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_0425870c453e_9.scope = .yes ∧
    e.identity check_0425870c453e_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0425870c453e_9.office check_0425870c453e_9.task = .yes ∧
    e.recorded check_0425870c453e_9.office check_0425870c453e_9.task = .yes ∧ routeCheck check_0425870c453e_9.route e = .yes :=
  completed_iff check_0425870c453e_9 e
example : tests check_0425870c453e_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第四条（节选）　州、县（市）城乡规划建设行政主管部门负责本行政区域内的城乡规划、建设、管理工作。
指定主体实际经办的核对
-/
def check_64ed5c446ae3_4 : Rule :=
  ⟨"州、县（市）城乡规划建设行政主管部门", "州、县（市）城乡规划建设行政主管部门", "负责本行政区域内的城乡规划、建设、管理工作", .routine⟩
theorem rule_64ed5c446ae3_4 (e : Evidence) :
    completed check_64ed5c446ae3_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_64ed5c446ae3_4.scope = .yes ∧
    e.identity check_64ed5c446ae3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_64ed5c446ae3_4.office check_64ed5c446ae3_4.task = .yes ∧
    e.recorded check_64ed5c446ae3_4.office check_64ed5c446ae3_4.task = .yes ∧ routeCheck check_64ed5c446ae3_4.route e = .yes :=
  completed_iff check_64ed5c446ae3_4 e
example : tests check_64ed5c446ae3_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第十四条（节选）　地下综合管廊有偿使用，具体收费标准由价格主管部门核定。
指定主体实际经办的核对
-/
def check_64ed5c446ae3_14 : Rule :=
  ⟨"地下综合管廊有偿使用，具体收费标准由", "价格主管部门", "核定", .routine⟩
theorem rule_64ed5c446ae3_14 (e : Evidence) :
    completed check_64ed5c446ae3_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_64ed5c446ae3_14.scope = .yes ∧
    e.identity check_64ed5c446ae3_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_64ed5c446ae3_14.office check_64ed5c446ae3_14.task = .yes ∧
    e.recorded check_64ed5c446ae3_14.office check_64ed5c446ae3_14.task = .yes ∧ routeCheck check_64ed5c446ae3_14.route e = .yes :=
  completed_iff check_64ed5c446ae3_14 e
example : tests check_64ed5c446ae3_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第二十二条（节选）　州、县（市）精神文明建设主管部门按照规定组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，并对各级各类精神文明创建和宣传选树等活动中的先进典型，按照有关规定给予通报表扬。
指定主体实际经办的核对
-/
def check_5982e5ac7c04_22 : Rule :=
  ⟨"州、县（市）精神文明建设主管部门", "州、县（市）精神文明建设主管部门", "按照规定组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，并对各级各类精神文明创建和宣传选树等活动中的先进典型，按照有关规定给予通报表扬", .routine⟩
theorem rule_5982e5ac7c04_22 (e : Evidence) :
    completed check_5982e5ac7c04_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_5982e5ac7c04_22.scope = .yes ∧
    e.identity check_5982e5ac7c04_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5982e5ac7c04_22.office check_5982e5ac7c04_22.task = .yes ∧
    e.recorded check_5982e5ac7c04_22.office check_5982e5ac7c04_22.task = .yes ∧ routeCheck check_5982e5ac7c04_22.route e = .yes :=
  completed_iff check_5982e5ac7c04_22 e
example : tests check_5982e5ac7c04_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《楚雄彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e
原文节选
第二十六条（节选）　鼓励和支持国家机关、企业事业单位、基层群众性自治组织和其他组织在节假日期间向社会免费开放本单位卫生间、停车泊位、体育设施、场地等。
指定主体实际经办的核对
-/
def check_5982e5ac7c04_26 : Rule :=
  ⟨"鼓励和支持国家机关、企业事业单位、基层群众性自治组织和其他组织", "鼓励和支持国家机关、企业事业单位、基层群众性自治组织和其他组织", "在节假日期间向社会免费开放本单位卫生间、停车泊位、体育设施、场地等", .routine⟩
theorem rule_5982e5ac7c04_26 (e : Evidence) :
    completed check_5982e5ac7c04_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_5982e5ac7c04_26.scope = .yes ∧
    e.identity check_5982e5ac7c04_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5982e5ac7c04_26.office check_5982e5ac7c04_26.task = .yes ∧
    e.recorded check_5982e5ac7c04_26.office check_5982e5ac7c04_26.task = .yes ∧ routeCheck check_5982e5ac7c04_26.route e = .yes :=
  completed_iff check_5982e5ac7c04_26 e
example : tests check_5982e5ac7c04_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第五条（节选）　乡（镇）人民政府按照有关法律、法规和本条例规定负责河湖岸线保护管理相关工作。
指定主体实际经办的核对
-/
def check_bb2e60a752e5_5 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "按照有关法律、法规和本条例规定负责河湖岸线保护管理相关工作", .routine⟩
theorem rule_bb2e60a752e5_5 (e : Evidence) :
    completed check_bb2e60a752e5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_bb2e60a752e5_5.scope = .yes ∧
    e.identity check_bb2e60a752e5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bb2e60a752e5_5.office check_bb2e60a752e5_5.task = .yes ∧
    e.recorded check_bb2e60a752e5_5.office check_bb2e60a752e5_5.task = .yes ∧ routeCheck check_bb2e60a752e5_5.route e = .yes :=
  completed_iff check_bb2e60a752e5_5 e
example : tests check_bb2e60a752e5_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第三十六条（节选）　径流面积50平方千米以下的河流、总库容10万立方米以下的湖泊（坝塘）、水面面积2万平方米以下的城镇公共景观水体岸线保护管理办法由县（市）人民政府制定。
指定主体实际经办的核对
-/
def check_bb2e60a752e5_36 : Rule :=
  ⟨"径流面积50平方千米以下的河流、总库容10万立方米以下的湖泊（坝塘）、水面面积2万平方米以下的城镇公共景观水体岸线保护管理办法由", "县（市）人民政府", "制定", .routine⟩
theorem rule_bb2e60a752e5_36 (e : Evidence) :
    completed check_bb2e60a752e5_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_bb2e60a752e5_36.scope = .yes ∧
    e.identity check_bb2e60a752e5_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bb2e60a752e5_36.office check_bb2e60a752e5_36.task = .yes ∧
    e.recorded check_bb2e60a752e5_36.office check_bb2e60a752e5_36.task = .yes ∧ routeCheck check_bb2e60a752e5_36.route e = .yes :=
  completed_iff check_bb2e60a752e5_36 e
example : tests check_bb2e60a752e5_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

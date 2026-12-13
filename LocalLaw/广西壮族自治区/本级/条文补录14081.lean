import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第十条（节选）　自治区人民政府水行政主管部门及其水文机构根据经济社会发展需要及水文情势变化适时调整水文站网建设规划，并报原批准机关批准。
指定主体实际经办的核对
-/
def check_11b53b821def_10 : Rule :=
  ⟨"自治区人民政府水行政主管部门及其水文机构", "自治区人民政府水行政主管部门及其水文机构", "根据经济社会发展需要及水文情势变化适时调整水文站网建设规划，并报原批准机关批准", .routine⟩
theorem rule_11b53b821def_10 (e : Evidence) :
    completed check_11b53b821def_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_11b53b821def_10.scope = .yes ∧
    e.identity check_11b53b821def_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11b53b821def_10.office check_11b53b821def_10.task = .yes ∧
    e.recorded check_11b53b821def_10.office check_11b53b821def_10.task = .yes ∧ routeCheck check_11b53b821def_10.route e = .yes :=
  completed_iff check_11b53b821def_10 e
example : tests check_11b53b821def_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十六条（节选）　自治区水文机构负责自治区汇交的水文监测资料成果的汇总、审编工作，建立自治区水文数据库。
指定主体实际经办的核对
-/
def check_11b53b821def_26 : Rule :=
  ⟨"自治区水文机构", "自治区水文机构", "负责自治区汇交的水文监测资料成果的汇总、审编工作，建立自治区水文数据库", .routine⟩
theorem rule_11b53b821def_26 (e : Evidence) :
    completed check_11b53b821def_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_11b53b821def_26.scope = .yes ∧
    e.identity check_11b53b821def_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11b53b821def_26.office check_11b53b821def_26.task = .yes ∧
    e.recorded check_11b53b821def_26.office check_11b53b821def_26.task = .yes ∧ routeCheck check_11b53b821def_26.route e = .yes :=
  completed_iff check_11b53b821def_26 e
example : tests check_11b53b821def_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十八条（节选）　新建、扩建水文监测设施所需用地，由所在地自然资源主管部门按照公益性事业规定办理划拨用地手续。
指定主体实际经办的核对
-/
def check_11b53b821def_28 : Rule :=
  ⟨"新建、扩建水文监测设施所需用地，由", "所在地自然资源主管部门", "按照公益性事业规定办理划拨用地手续", .routine⟩
theorem rule_11b53b821def_28 (e : Evidence) :
    completed check_11b53b821def_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_11b53b821def_28.scope = .yes ∧
    e.identity check_11b53b821def_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11b53b821def_28.office check_11b53b821def_28.task = .yes ∧
    e.recorded check_11b53b821def_28.office check_11b53b821def_28.task = .yes ∧ routeCheck check_11b53b821def_28.route e = .yes :=
  completed_iff check_11b53b821def_28 e
example : tests check_11b53b821def_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第十二条（节选）　水能资源开发利用项目装机容量大于5万千瓦、小于25万千瓦的，由自治区人民政府水行政主管部门会同发展改革部门负责管理。
指定主体共同办理的核对
-/
def check_dcc5af0d7460_12 : Rule :=
  ⟨"水能资源开发利用项目装机容量大于5万千瓦、小于25万千瓦的，由", "自治区人民政府水行政主管部门", "会同发展改革部门负责管理", .coordination⟩
theorem rule_dcc5af0d7460_12 (e : Evidence) :
    completed check_dcc5af0d7460_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_dcc5af0d7460_12.scope = .yes ∧
    e.identity check_dcc5af0d7460_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dcc5af0d7460_12.office check_dcc5af0d7460_12.task = .yes ∧
    e.recorded check_dcc5af0d7460_12.office check_dcc5af0d7460_12.task = .yes ∧ routeCheck check_dcc5af0d7460_12.route e = .yes :=
  completed_iff check_dcc5af0d7460_12 e
example : tests check_dcc5af0d7460_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十条（节选）　填堵河道需要实施水系调整的，所需经费由建设单位承担。
指定主体实际经办的核对
-/
def check_43bbf5a33ccd_10 : Rule :=
  ⟨"填堵河道需要实施水系调整的，所需经费由", "建设单位", "承担", .routine⟩
theorem rule_43bbf5a33ccd_10 (e : Evidence) :
    completed check_43bbf5a33ccd_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_43bbf5a33ccd_10.scope = .yes ∧
    e.identity check_43bbf5a33ccd_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43bbf5a33ccd_10.office check_43bbf5a33ccd_10.task = .yes ∧
    e.recorded check_43bbf5a33ccd_10.office check_43bbf5a33ccd_10.task = .yes ∧ routeCheck check_43bbf5a33ccd_10.route e = .yes :=
  completed_iff check_43bbf5a33ccd_10 e
example : tests check_43bbf5a33ccd_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第二十九条（节选）　具体征收、使用和管理办法，由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_43bbf5a33ccd_29 : Rule :=
  ⟨"具体征收、使用和管理办法，由", "自治区人民政府", "制定", .routine⟩
theorem rule_43bbf5a33ccd_29 (e : Evidence) :
    completed check_43bbf5a33ccd_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_43bbf5a33ccd_29.scope = .yes ∧
    e.identity check_43bbf5a33ccd_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43bbf5a33ccd_29.office check_43bbf5a33ccd_29.task = .yes ∧
    e.recorded check_43bbf5a33ccd_29.office check_43bbf5a33ccd_29.task = .yes ∧ routeCheck check_43bbf5a33ccd_29.route e = .yes :=
  completed_iff check_43bbf5a33ccd_29 e
example : tests check_43bbf5a33ccd_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第十四条（节选）　河道采砂许可证由设区的市、县级人民政府水行政主管部门按照河道管理权限审批发放。
指定主体实际经办的核对
-/
def check_ef0837f3a3ad_14 : Rule :=
  ⟨"河道采砂许可证由", "设区的市、县级人民政府水行政主管部门", "按照河道管理权限审批发放", .routine⟩
theorem rule_ef0837f3a3ad_14 (e : Evidence) :
    completed check_ef0837f3a3ad_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef0837f3a3ad_14.scope = .yes ∧
    e.identity check_ef0837f3a3ad_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef0837f3a3ad_14.office check_ef0837f3a3ad_14.task = .yes ∧
    e.recorded check_ef0837f3a3ad_14.office check_ef0837f3a3ad_14.task = .yes ∧ routeCheck check_ef0837f3a3ad_14.route e = .yes :=
  completed_iff check_ef0837f3a3ad_14 e
example : tests check_ef0837f3a3ad_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十二条（节选）　河道砂石开采权出让费由有许可权的水行政主管部门收取。
指定主体实际经办的核对
-/
def check_ef0837f3a3ad_22 : Rule :=
  ⟨"河道砂石开采权出让费由", "有许可权的水行政主管部门", "收取", .routine⟩
theorem rule_ef0837f3a3ad_22 (e : Evidence) :
    completed check_ef0837f3a3ad_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef0837f3a3ad_22.scope = .yes ∧
    e.identity check_ef0837f3a3ad_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef0837f3a3ad_22.office check_ef0837f3a3ad_22.task = .yes ∧
    e.recorded check_ef0837f3a3ad_22.office check_ef0837f3a3ad_22.task = .yes ∧ routeCheck check_ef0837f3a3ad_22.route e = .yes :=
  completed_iff check_ef0837f3a3ad_22 e
example : tests check_ef0837f3a3ad_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十九条（节选）　砂石合法来源证明由自治区人民政府水行政主管部门统一格式，包括砂石来源地、运输工具名称、装运时间、砂石数量、卸砂点和有效期限等内容。
指定主体实际经办的核对
-/
def check_ef0837f3a3ad_29 : Rule :=
  ⟨"砂石合法来源证明由", "自治区人民政府水行政主管部门", "统一格式，包括砂石来源地、运输工具名称、装运时间、砂石数量、卸砂点和有效期限等内容", .routine⟩
theorem rule_ef0837f3a3ad_29 (e : Evidence) :
    completed check_ef0837f3a3ad_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef0837f3a3ad_29.scope = .yes ∧
    e.identity check_ef0837f3a3ad_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef0837f3a3ad_29.office check_ef0837f3a3ad_29.task = .yes ∧
    e.recorded check_ef0837f3a3ad_29.office check_ef0837f3a3ad_29.task = .yes ∧ routeCheck check_ef0837f3a3ad_29.route e = .yes :=
  completed_iff check_ef0837f3a3ad_29 e
example : tests check_ef0837f3a3ad_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第八条（节选）　自治区、设区的市人民政府司法行政部门会同有关部门建立健全法律服务资源依法跨行政区域流动机制，通过对口支援、志愿服务、购买服务等方式，鼓励和支持律师事务所、律师、法律援助志愿者等在法律服务资源相对短缺地区提供法律援助。
指定主体共同办理的核对
-/
def check_0418f6275e43_8 : Rule :=
  ⟨"自治区、设区的市人民政府司法行政部门", "自治区、设区的市人民政府司法行政部门", "会同有关部门建立健全法律服务资源依法跨行政区域流动机制，通过对口支援、志愿服务、购买服务等方式，鼓励和支持律师事务所、律师、法律援助志愿者等在法律服务资源相对短缺地区提供法律援助", .coordination⟩
theorem rule_0418f6275e43_8 (e : Evidence) :
    completed check_0418f6275e43_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_0418f6275e43_8.scope = .yes ∧
    e.identity check_0418f6275e43_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0418f6275e43_8.office check_0418f6275e43_8.task = .yes ∧
    e.recorded check_0418f6275e43_8.office check_0418f6275e43_8.task = .yes ∧ routeCheck check_0418f6275e43_8.route e = .yes :=
  completed_iff check_0418f6275e43_8 e
example : tests check_0418f6275e43_8 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十条（节选）　鼓励和支持群团组织、事业单位、社会组织在司法行政部门指导下，利用自身资源依法提供法律援助。
指定主体实际经办的核对
-/
def check_0418f6275e43_10 : Rule :=
  ⟨"鼓励和支持群团组织、事业单位、社会组织", "鼓励和支持群团组织、事业单位、社会组织", "在司法行政部门指导下，利用自身资源依法提供法律援助", .routine⟩
theorem rule_0418f6275e43_10 (e : Evidence) :
    completed check_0418f6275e43_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_0418f6275e43_10.scope = .yes ∧
    e.identity check_0418f6275e43_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0418f6275e43_10.office check_0418f6275e43_10.task = .yes ∧
    e.recorded check_0418f6275e43_10.office check_0418f6275e43_10.task = .yes ∧ routeCheck check_0418f6275e43_10.route e = .yes :=
  completed_iff check_0418f6275e43_10 e
example : tests check_0418f6275e43_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十五条（节选）　自治区人民政府司法行政部门会同财政、民政、人力资源社会保障等部门，根据国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要提出法律援助经济困难标准，由自治区人民政府批准并公布实施。
指定主体实际经办的核对
-/
def check_0418f6275e43_15 : Rule :=
  ⟨"自治区人民政府司法行政部门会同财政、民政、人力资源社会保障等部门，根据国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要提出法律援助经济困难标准，由", "自治区人民政府", "批准并公布实施", .routine⟩
theorem rule_0418f6275e43_15 (e : Evidence) :
    completed check_0418f6275e43_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_0418f6275e43_15.scope = .yes ∧
    e.identity check_0418f6275e43_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0418f6275e43_15.office check_0418f6275e43_15.task = .yes ∧
    e.recorded check_0418f6275e43_15.office check_0418f6275e43_15.task = .yes ∧ routeCheck check_0418f6275e43_15.route e = .yes :=
  completed_iff check_0418f6275e43_15 e
example : tests check_0418f6275e43_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第三十一条（节选）　自治区人民政府司法行政部门会同财政部门，根据经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等因素制定法律援助补贴标准，并实行动态调整。
指定主体共同办理的核对
-/
def check_0418f6275e43_31 : Rule :=
  ⟨"自治区人民政府司法行政部门", "自治区人民政府司法行政部门", "会同财政部门，根据经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等因素制定法律援助补贴标准，并实行动态调整", .coordination⟩
theorem rule_0418f6275e43_31 (e : Evidence) :
    completed check_0418f6275e43_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_0418f6275e43_31.scope = .yes ∧
    e.identity check_0418f6275e43_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0418f6275e43_31.office check_0418f6275e43_31.task = .yes ∧
    e.recorded check_0418f6275e43_31.office check_0418f6275e43_31.task = .yes ∧ routeCheck check_0418f6275e43_31.route e = .yes :=
  completed_iff check_0418f6275e43_31 e
example : tests check_0418f6275e43_31 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第五条（节选）　海上搜寻救助实行政府领导、统一指挥、分级管理、属地为主、快速高效原则。
指定主体实际经办的核对
-/
def check_2042e8c3318b_5 : Rule :=
  ⟨"海上搜寻救助实行政府", "海上搜寻救助实行政府", "领导、统一指挥、分级管理、属地为主、快速高效原则", .routine⟩
theorem rule_2042e8c3318b_5 (e : Evidence) :
    completed check_2042e8c3318b_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2042e8c3318b_5.scope = .yes ∧
    e.identity check_2042e8c3318b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2042e8c3318b_5.office check_2042e8c3318b_5.task = .yes ∧
    e.recorded check_2042e8c3318b_5.office check_2042e8c3318b_5.task = .yes ∧ routeCheck check_2042e8c3318b_5.route e = .yes :=
  completed_iff check_2042e8c3318b_5 e
example : tests check_2042e8c3318b_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第九条（节选）　海上搜寻救助机构的日常工作由海事部门负责。
指定主体实际经办的核对
-/
def check_2042e8c3318b_9 : Rule :=
  ⟨"海上搜寻救助机构的日常工作由", "海事部门", "负责", .routine⟩
theorem rule_2042e8c3318b_9 (e : Evidence) :
    completed check_2042e8c3318b_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_2042e8c3318b_9.scope = .yes ∧
    e.identity check_2042e8c3318b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2042e8c3318b_9.office check_2042e8c3318b_9.task = .yes ∧
    e.recorded check_2042e8c3318b_9.office check_2042e8c3318b_9.task = .yes ∧ routeCheck check_2042e8c3318b_9.route e = .yes :=
  completed_iff check_2042e8c3318b_9 e
example : tests check_2042e8c3318b_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十五条（节选）　海上险情分为一般、较大、重大、特大四级，各级险情的处置按照国家和自治区的有关规定由相应的海上搜寻救助机构负责。
指定主体实际经办的核对
-/
def check_2042e8c3318b_15 : Rule :=
  ⟨"海上险情分为一般、较大、重大、特大四级，各级险情的处置按照国家和自治区的有关规定由", "相应的海上搜寻救助机构", "负责", .routine⟩
theorem rule_2042e8c3318b_15 (e : Evidence) :
    completed check_2042e8c3318b_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_2042e8c3318b_15.scope = .yes ∧
    e.identity check_2042e8c3318b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2042e8c3318b_15.office check_2042e8c3318b_15.task = .yes ∧
    e.recorded check_2042e8c3318b_15.office check_2042e8c3318b_15.task = .yes ∧ routeCheck check_2042e8c3318b_15.route e = .yes :=
  completed_iff check_2042e8c3318b_15 e
example : tests check_2042e8c3318b_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第十八条（节选）　项目用海跨行政辖区的，由其共同的上一级人民政府按照规定的权限审批。
指定主体实际经办的核对
-/
def check_ed6d36e39005_18 : Rule :=
  ⟨"项目用海跨行政辖区的，由", "其共同的上一级人民政府", "按照规定的权限审批", .routine⟩
theorem rule_ed6d36e39005_18 (e : Evidence) :
    completed check_ed6d36e39005_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_ed6d36e39005_18.scope = .yes ∧
    e.identity check_ed6d36e39005_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ed6d36e39005_18.office check_ed6d36e39005_18.task = .yes ∧
    e.recorded check_ed6d36e39005_18.office check_ed6d36e39005_18.task = .yes ∧ routeCheck check_ed6d36e39005_18.route e = .yes :=
  completed_iff check_ed6d36e39005_18 e
example : tests check_ed6d36e39005_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十八条（节选）　自治区人民政府根据海洋生态环境保护需要,依照法定程序选划、建立海洋自然保护区、海洋特别保护区。
指定主体实际经办的核对
-/
def check_14f0bb271a82_18 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "根据海洋生态环境保护需要,依照法定程序选划、建立海洋自然保护区、海洋特别保护区", .routine⟩
theorem rule_14f0bb271a82_18 (e : Evidence) :
    completed check_14f0bb271a82_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_14f0bb271a82_18.scope = .yes ∧
    e.identity check_14f0bb271a82_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14f0bb271a82_18.office check_14f0bb271a82_18.task = .yes ∧
    e.recorded check_14f0bb271a82_18.office check_14f0bb271a82_18.task = .yes ∧ routeCheck check_14f0bb271a82_18.route e = .yes :=
  completed_iff check_14f0bb271a82_18 e
example : tests check_14f0bb271a82_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第九条（节选）　具体工作由自治区交通运输行政主管部门负责。
指定主体实际经办的核对
-/
def check_e68db408a5d3_9 : Rule :=
  ⟨"具体工作由", "自治区交通运输行政主管部门", "负责", .routine⟩
theorem rule_e68db408a5d3_9 (e : Evidence) :
    completed check_e68db408a5d3_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_e68db408a5d3_9.scope = .yes ∧
    e.identity check_e68db408a5d3_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e68db408a5d3_9.office check_e68db408a5d3_9.task = .yes ∧
    e.recorded check_e68db408a5d3_9.office check_e68db408a5d3_9.task = .yes ∧ routeCheck check_e68db408a5d3_9.route e = .yes :=
  completed_iff check_e68db408a5d3_9 e
example : tests check_e68db408a5d3_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第十九条（节选）　港口岸线实行有偿使用，具体办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_e68db408a5d3_19 : Rule :=
  ⟨"港口岸线实行有偿使用，具体办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_e68db408a5d3_19 (e : Evidence) :
    completed check_e68db408a5d3_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_e68db408a5d3_19.scope = .yes ∧
    e.identity check_e68db408a5d3_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e68db408a5d3_19.office check_e68db408a5d3_19.task = .yes ∧
    e.recorded check_e68db408a5d3_19.office check_e68db408a5d3_19.task = .yes ∧ routeCheck check_e68db408a5d3_19.route e = .yes :=
  completed_iff check_e68db408a5d3_19 e
example : tests check_e68db408a5d3_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第十二条（节选）　自治区重要湿地和一般湿地的认定办法，由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_36065208b626_12 : Rule :=
  ⟨"自治区重要湿地和一般湿地的认定办法，由", "自治区人民政府", "制定", .routine⟩
theorem rule_36065208b626_12 (e : Evidence) :
    completed check_36065208b626_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_36065208b626_12.scope = .yes ∧
    e.identity check_36065208b626_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_36065208b626_12.office check_36065208b626_12.task = .yes ∧
    e.recorded check_36065208b626_12.office check_36065208b626_12.task = .yes ∧ routeCheck check_36065208b626_12.route e = .yes :=
  completed_iff check_36065208b626_12 e
example : tests check_36065208b626_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二十二条（节选）　申报建立自治区、设区的市、县级湿地公园的具体办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_36065208b626_22 : Rule :=
  ⟨"申报建立自治区、设区的市、县级湿地公园的具体办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_36065208b626_22 (e : Evidence) :
    completed check_36065208b626_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_36065208b626_22.scope = .yes ∧
    e.identity check_36065208b626_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_36065208b626_22.office check_36065208b626_22.task = .yes ∧
    e.recorded check_36065208b626_22.office check_36065208b626_22.task = .yes ∧ routeCheck check_36065208b626_22.route e = .yes :=
  completed_iff check_36065208b626_22 e
example : tests check_36065208b626_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二十六条（节选）　一般湿地界标由湿地所在地设区的市或者县级人民政府组织有关主管部门设立。
指定主体实际经办的核对
-/
def check_36065208b626_26 : Rule :=
  ⟨"一般湿地界标由", "湿地所在地设区的市或者县级人民政府", "组织有关主管部门设立", .routine⟩
theorem rule_36065208b626_26 (e : Evidence) :
    completed check_36065208b626_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_36065208b626_26.scope = .yes ∧
    e.identity check_36065208b626_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_36065208b626_26.office check_36065208b626_26.task = .yes ∧
    e.recorded check_36065208b626_26.office check_36065208b626_26.task = .yes ∧ routeCheck check_36065208b626_26.route e = .yes :=
  completed_iff check_36065208b626_26 e
example : tests check_36065208b626_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第二十八条（节选）　自治区人民政府林业主管部门会同有关主管部门，按照湿地名录，每五年开展一次全区湿地资源调查，建立湿地资源档案和数据库。
指定主体共同办理的核对
-/
def check_36065208b626_28 : Rule :=
  ⟨"自治区人民政府林业主管部门", "自治区人民政府林业主管部门", "会同有关主管部门，按照湿地名录，每五年开展一次全区湿地资源调查，建立湿地资源档案和数据库", .coordination⟩
theorem rule_36065208b626_28 (e : Evidence) :
    completed check_36065208b626_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_36065208b626_28.scope = .yes ∧
    e.identity check_36065208b626_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_36065208b626_28.office check_36065208b626_28.task = .yes ∧
    e.recorded check_36065208b626_28.office check_36065208b626_28.task = .yes ∧ routeCheck check_36065208b626_28.route e = .yes :=
  completed_iff check_36065208b626_28 e
example : tests check_36065208b626_28 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五条（节选）　自治区人民政府建立漓江流域生态环境保护协调机制，协调发展改革、环境保护、财政、住房城乡建设、交通运输、水利、农业、林业、旅游等有关部门和桂林市人民政府，解决漓江流域生态环境保护政策、资金投入、项目建设等重大问题。
指定主体实际经办的核对
-/
def check_7f50d9566151_5 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "建立漓江流域生态环境保护协调机制，协调发展改革、环境保护、财政、住房城乡建设、交通运输、水利、农业、林业、旅游等有关部门和桂林市人民政府，解决漓江流域生态环境保护政策、资金投入、项目建设等重大问题", .routine⟩
theorem rule_7f50d9566151_5 (e : Evidence) :
    completed check_7f50d9566151_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_7f50d9566151_5.scope = .yes ∧
    e.identity check_7f50d9566151_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7f50d9566151_5.office check_7f50d9566151_5.task = .yes ∧
    e.recorded check_7f50d9566151_5.office check_7f50d9566151_5.task = .yes ∧ routeCheck check_7f50d9566151_5.route e = .yes :=
  completed_iff check_7f50d9566151_5 e
example : tests check_7f50d9566151_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十四条（节选）　烟草制品批发企业由自治区烟草专卖行政主管部门核发烟草专卖批发企业许可证。
指定主体实际经办的核对
-/
def check_4d61dcf6cbba_14 : Rule :=
  ⟨"烟草制品批发企业由", "自治区烟草专卖行政主管部门", "核发烟草专卖批发企业许可证", .routine⟩
theorem rule_4d61dcf6cbba_14 (e : Evidence) :
    completed check_4d61dcf6cbba_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_4d61dcf6cbba_14.scope = .yes ∧
    e.identity check_4d61dcf6cbba_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4d61dcf6cbba_14.office check_4d61dcf6cbba_14.task = .yes ∧
    e.recorded check_4d61dcf6cbba_14.office check_4d61dcf6cbba_14.task = .yes ∧ routeCheck check_4d61dcf6cbba_14.route e = .yes :=
  completed_iff check_4d61dcf6cbba_14 e
example : tests check_4d61dcf6cbba_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三十三条（节选）　霉坏、变质的烟草制品，由烟草专卖行政主管部门或者有关行政管理部门监督销毁。
指定主体实际经办的核对
-/
def check_4d61dcf6cbba_33 : Rule :=
  ⟨"霉坏、变质的烟草制品，由", "烟草专卖行政主管部门或者有关行政管理部门", "监督销毁", .routine⟩
theorem rule_4d61dcf6cbba_33 (e : Evidence) :
    completed check_4d61dcf6cbba_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_4d61dcf6cbba_33.scope = .yes ∧
    e.identity check_4d61dcf6cbba_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4d61dcf6cbba_33.office check_4d61dcf6cbba_33.task = .yes ∧
    e.recorded check_4d61dcf6cbba_33.office check_4d61dcf6cbba_33.task = .yes ∧ routeCheck check_4d61dcf6cbba_33.route e = .yes :=
  completed_iff check_4d61dcf6cbba_33 e
example : tests check_4d61dcf6cbba_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十三条（节选）　涉及特种设备的，由管道燃气经营者按照国家有关规定办理相关手续。
指定主体实际经办的核对
-/
def check_b298f7706940_33 : Rule :=
  ⟨"涉及特种设备的，由", "管道燃气经营者", "按照国家有关规定办理相关手续", .routine⟩
theorem rule_b298f7706940_33 (e : Evidence) :
    completed check_b298f7706940_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_b298f7706940_33.scope = .yes ∧
    e.identity check_b298f7706940_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b298f7706940_33.office check_b298f7706940_33.task = .yes ∧
    e.recorded check_b298f7706940_33.office check_b298f7706940_33.task = .yes ∧ routeCheck check_b298f7706940_33.route e = .yes :=
  completed_iff check_b298f7706940_33 e
example : tests check_b298f7706940_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十四条（节选）　从居民用户户内燃气计量表按照逆气流方向以外的燃气管线及设施（含居民用户户内燃气计量表），由管道燃气经营者承担运行、维护、抢修和更新改造的责任。
指定主体实际经办的核对
-/
def check_b298f7706940_34 : Rule :=
  ⟨"从居民用户户内燃气计量表按照逆气流方向以外的燃气管线及设施（含居民用户户内燃气计量表），由", "管道燃气经营者", "承担运行、维护、抢修和更新改造的责任", .routine⟩
theorem rule_b298f7706940_34 (e : Evidence) :
    completed check_b298f7706940_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_b298f7706940_34.scope = .yes ∧
    e.identity check_b298f7706940_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b298f7706940_34.office check_b298f7706940_34.task = .yes ∧
    e.recorded check_b298f7706940_34.office check_b298f7706940_34.task = .yes ∧ routeCheck check_b298f7706940_34.route e = .yes :=
  completed_iff check_b298f7706940_34 e
example : tests check_b298f7706940_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第十一条（节选）　村（居）民委员会在乡镇人民政府、街道办事处的指导下开展爱国卫生工作。
指定主体实际经办的核对
-/
def check_ffdad61ffdf1_11 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "在乡镇人民政府、街道办事处的指导下开展爱国卫生工作", .routine⟩
theorem rule_ffdad61ffdf1_11 (e : Evidence) :
    completed check_ffdad61ffdf1_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_ffdad61ffdf1_11.scope = .yes ∧
    e.identity check_ffdad61ffdf1_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ffdad61ffdf1_11.office check_ffdad61ffdf1_11.task = .yes ∧
    e.recorded check_ffdad61ffdf1_11.office check_ffdad61ffdf1_11.task = .yes ∧ routeCheck check_ffdad61ffdf1_11.route e = .yes :=
  completed_iff check_ffdad61ffdf1_11 e
example : tests check_ffdad61ffdf1_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十一条（节选）　各级人民政府开展乡村清洁活动，完善长效保洁机制，推动乡村清洁活动制度化、常态化。
指定主体实际经办的核对
-/
def check_ffdad61ffdf1_21 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "开展乡村清洁活动，完善长效保洁机制，推动乡村清洁活动制度化、常态化", .routine⟩
theorem rule_ffdad61ffdf1_21 (e : Evidence) :
    completed check_ffdad61ffdf1_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_ffdad61ffdf1_21.scope = .yes ∧
    e.identity check_ffdad61ffdf1_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ffdad61ffdf1_21.office check_ffdad61ffdf1_21.task = .yes ∧
    e.recorded check_ffdad61ffdf1_21.office check_ffdad61ffdf1_21.task = .yes ∧ routeCheck check_ffdad61ffdf1_21.route e = .yes :=
  completed_iff check_ffdad61ffdf1_21 e
example : tests check_ffdad61ffdf1_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五十四条（节选）　爱卫会采取部门监督与社会监督相结合、定期检查与随机抽查相结合的方式，开展爱国卫生工作的监督检查，并定期向社会公布监督检查结果。
指定主体实际经办的核对
-/
def check_ffdad61ffdf1_54 : Rule :=
  ⟨"爱卫会采取部门", "爱卫会采取部门", "监督与社会监督相结合、定期检查与随机抽查相结合的方式，开展爱国卫生工作的监督检查，并定期向社会公布监督检查结果", .routine⟩
theorem rule_ffdad61ffdf1_54 (e : Evidence) :
    completed check_ffdad61ffdf1_54 e = true ↔ e.sameMatter = true ∧ e.conditions check_ffdad61ffdf1_54.scope = .yes ∧
    e.identity check_ffdad61ffdf1_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ffdad61ffdf1_54.office check_ffdad61ffdf1_54.task = .yes ∧
    e.recorded check_ffdad61ffdf1_54.office check_ffdad61ffdf1_54.task = .yes ∧ routeCheck check_ffdad61ffdf1_54.route e = .yes :=
  completed_iff check_ffdad61ffdf1_54 e
example : tests check_ffdad61ffdf1_54 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六条（节选）　街道办事处、乡镇人民政府按照规定职责，指导、监督本辖区内物业管理活动。
指定主体实际经办的核对
-/
def check_d2c63f5fc350_6 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "街道办事处、乡镇人民政府", "按照规定职责，指导、监督本辖区内物业管理活动", .routine⟩
theorem rule_d2c63f5fc350_6 (e : Evidence) :
    completed check_d2c63f5fc350_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2c63f5fc350_6.scope = .yes ∧
    e.identity check_d2c63f5fc350_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2c63f5fc350_6.office check_d2c63f5fc350_6.task = .yes ∧
    e.recorded check_d2c63f5fc350_6.office check_d2c63f5fc350_6.task = .yes ∧ routeCheck check_d2c63f5fc350_6.route e = .yes :=
  completed_iff check_d2c63f5fc350_6 e
example : tests check_d2c63f5fc350_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第十七条（节选）　业主对筹备组成员有异议的，由街道办事处或者乡镇人民政府协调解决。
指定主体实际经办的核对
-/
def check_d2c63f5fc350_17 : Rule :=
  ⟨"业主对筹备组成员有异议的，由", "街道办事处或者乡镇人民政府", "协调解决", .routine⟩
theorem rule_d2c63f5fc350_17 (e : Evidence) :
    completed check_d2c63f5fc350_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2c63f5fc350_17.scope = .yes ∧
    e.identity check_d2c63f5fc350_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2c63f5fc350_17.office check_d2c63f5fc350_17.task = .yes ∧
    e.recorded check_d2c63f5fc350_17.office check_d2c63f5fc350_17.task = .yes ∧ routeCheck check_d2c63f5fc350_17.route e = .yes :=
  completed_iff check_d2c63f5fc350_17 e
example : tests check_d2c63f5fc350_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十条（节选）　筹备组在业主委员会依法成立之日起自行解散。
指定主体实际经办的核对
-/
def check_d2c63f5fc350_20 : Rule :=
  ⟨"筹备组在业主委员会", "筹备组在业主委员会", "依法成立之日起自行解散", .routine⟩
theorem rule_d2c63f5fc350_20 (e : Evidence) :
    completed check_d2c63f5fc350_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2c63f5fc350_20.scope = .yes ∧
    e.identity check_d2c63f5fc350_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2c63f5fc350_20.office check_d2c63f5fc350_20.task = .yes ∧
    e.recorded check_d2c63f5fc350_20.office check_d2c63f5fc350_20.task = .yes ∧ routeCheck check_d2c63f5fc350_20.route e = .yes :=
  completed_iff check_d2c63f5fc350_20 e
example : tests check_d2c63f5fc350_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十一条（节选）　鼓励业主大会建立业主委员会委员任中审计和离任审计制度。
指定主体实际经办的核对
-/
def check_d2c63f5fc350_41 : Rule :=
  ⟨"鼓励业主大会", "鼓励业主大会", "建立业主委员会委员任中审计和离任审计制度", .routine⟩
theorem rule_d2c63f5fc350_41 (e : Evidence) :
    completed check_d2c63f5fc350_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2c63f5fc350_41.scope = .yes ∧
    e.identity check_d2c63f5fc350_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2c63f5fc350_41.office check_d2c63f5fc350_41.task = .yes ∧
    e.recorded check_d2c63f5fc350_41.office check_d2c63f5fc350_41.task = .yes ∧ routeCheck check_d2c63f5fc350_41.route e = .yes :=
  completed_iff check_d2c63f5fc350_41 e
example : tests check_d2c63f5fc350_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十二条（节选）　业主委员会换届的，由上一届业主委员会向新一届业主委员会移交。
指定主体实际经办的核对
-/
def check_d2c63f5fc350_42 : Rule :=
  ⟨"业主委员会换届的，由", "上一届业主委员会", "向新一届业主委员会移交", .routine⟩
theorem rule_d2c63f5fc350_42 (e : Evidence) :
    completed check_d2c63f5fc350_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2c63f5fc350_42.scope = .yes ∧
    e.identity check_d2c63f5fc350_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2c63f5fc350_42.office check_d2c63f5fc350_42.task = .yes ∧
    e.recorded check_d2c63f5fc350_42.office check_d2c63f5fc350_42.task = .yes ∧ routeCheck check_d2c63f5fc350_42.route e = .yes :=
  completed_iff check_d2c63f5fc350_42 e
example : tests check_d2c63f5fc350_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十二条（节选）　政府指导价由设区的市、县级人民政府发展改革主管部门会同同级人民政府住房城乡建设主管部门，根据物业类型、物业服务等级、服务成本和物价指数变动等情况，分类制定相应的基准价和浮动幅度，每三年调整一次并向社会公布。
指定主体共同办理的核对
-/
def check_d2c63f5fc350_52 : Rule :=
  ⟨"政府指导价由", "设区的市、县级人民政府发展改革主管部门", "会同同级人民政府住房城乡建设主管部门，根据物业类型、物业服务等级、服务成本和物价指数变动等情况，分类制定相应的基准价和浮动幅度，每三年调整一次并向社会公布", .coordination⟩
theorem rule_d2c63f5fc350_52 (e : Evidence) :
    completed check_d2c63f5fc350_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2c63f5fc350_52.scope = .yes ∧
    e.identity check_d2c63f5fc350_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2c63f5fc350_52.office check_d2c63f5fc350_52.task = .yes ∧
    e.recorded check_d2c63f5fc350_52.office check_d2c63f5fc350_52.task = .yes ∧ routeCheck check_d2c63f5fc350_52.route e = .yes :=
  completed_iff check_d2c63f5fc350_52 e
example : tests check_d2c63f5fc350_52 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八十三条（节选）　未设立物业专项维修资金或者专项维修资金不足的，由业主按照专有部分建筑面积承担。
指定主体实际经办的核对
-/
def check_d2c63f5fc350_83 : Rule :=
  ⟨"未设立物业专项维修资金或者专项维修资金不足的，由", "业主", "按照专有部分建筑面积承担", .routine⟩
theorem rule_d2c63f5fc350_83 (e : Evidence) :
    completed check_d2c63f5fc350_83 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2c63f5fc350_83.scope = .yes ∧
    e.identity check_d2c63f5fc350_83.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2c63f5fc350_83.office check_d2c63f5fc350_83.task = .yes ∧
    e.recorded check_d2c63f5fc350_83.office check_d2c63f5fc350_83.task = .yes ∧ routeCheck check_d2c63f5fc350_83.route e = .yes :=
  completed_iff check_d2c63f5fc350_83 e
example : tests check_d2c63f5fc350_83 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第七条（节选）　自治区电信管理机构负责全区电信设施建设与保护的组织协调、监督管理工作。
指定主体实际经办的核对
-/
def check_26eca55bd551_7 : Rule :=
  ⟨"自治区电信管理机构", "自治区电信管理机构", "负责全区电信设施建设与保护的组织协调、监督管理工作", .routine⟩
theorem rule_26eca55bd551_7 (e : Evidence) :
    completed check_26eca55bd551_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_26eca55bd551_7.scope = .yes ∧
    e.identity check_26eca55bd551_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_26eca55bd551_7.office check_26eca55bd551_7.task = .yes ∧
    e.recorded check_26eca55bd551_7.office check_26eca55bd551_7.task = .yes ∧ routeCheck check_26eca55bd551_7.route e = .yes :=
  completed_iff check_26eca55bd551_7 e
example : tests check_26eca55bd551_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第六条（节选）　鼓励用人单位对在单位知识产权工作中做出突出贡献的个人给予激励。
指定主体实际经办的核对
-/
def check_ce6ed26cd901_6 : Rule :=
  ⟨"鼓励用人单位", "鼓励用人单位", "对在单位知识产权工作中做出突出贡献的个人给予激励", .routine⟩
theorem rule_ce6ed26cd901_6 (e : Evidence) :
    completed check_ce6ed26cd901_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_ce6ed26cd901_6.scope = .yes ∧
    e.identity check_ce6ed26cd901_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ce6ed26cd901_6.office check_ce6ed26cd901_6.task = .yes ∧
    e.recorded check_ce6ed26cd901_6.office check_ce6ed26cd901_6.task = .yes ∧ routeCheck check_ce6ed26cd901_6.route e = .yes :=
  completed_iff check_ce6ed26cd901_6 e
example : tests check_ce6ed26cd901_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第十七条（节选）　鼓励保险机构开展知识产权质押融资保证保险、许可信用保险等业务。
指定主体实际经办的核对
-/
def check_ce6ed26cd901_17 : Rule :=
  ⟨"鼓励保险机构", "鼓励保险机构", "开展知识产权质押融资保证保险、许可信用保险等业务", .routine⟩
theorem rule_ce6ed26cd901_17 (e : Evidence) :
    completed check_ce6ed26cd901_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_ce6ed26cd901_17.scope = .yes ∧
    e.identity check_ce6ed26cd901_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ce6ed26cd901_17.office check_ce6ed26cd901_17.task = .yes ∧
    e.recorded check_ce6ed26cd901_17.office check_ce6ed26cd901_17.task = .yes ∧ routeCheck check_ce6ed26cd901_17.route e = .yes :=
  completed_iff check_ce6ed26cd901_17 e
example : tests check_ce6ed26cd901_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三十九条（节选）　支持广西知识产权服务机构设立境外分支机构，开展海外知识产权服务。
指定主体实际经办的核对
-/
def check_ce6ed26cd901_39 : Rule :=
  ⟨"支持广西知识产权服务机构", "支持广西知识产权服务机构", "设立境外分支机构，开展海外知识产权服务", .routine⟩
theorem rule_ce6ed26cd901_39 (e : Evidence) :
    completed check_ce6ed26cd901_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_ce6ed26cd901_39.scope = .yes ∧
    e.identity check_ce6ed26cd901_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ce6ed26cd901_39.office check_ce6ed26cd901_39.task = .yes ∧
    e.recorded check_ce6ed26cd901_39.office check_ce6ed26cd901_39.task = .yes ∧ routeCheck check_ce6ed26cd901_39.route e = .yes :=
  completed_iff check_ce6ed26cd901_39 e
example : tests check_ce6ed26cd901_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第四十五条（节选）　鼓励和支持企业、高等学校、科研机构开展人才交流，引进高层次知识产权人才。
指定主体实际经办的核对
-/
def check_ce6ed26cd901_45 : Rule :=
  ⟨"鼓励和支持企业、高等学校、科研机构", "鼓励和支持企业、高等学校、科研机构", "开展人才交流，引进高层次知识产权人才", .routine⟩
theorem rule_ce6ed26cd901_45 (e : Evidence) :
    completed check_ce6ed26cd901_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_ce6ed26cd901_45.scope = .yes ∧
    e.identity check_ce6ed26cd901_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ce6ed26cd901_45.office check_ce6ed26cd901_45.task = .yes ∧
    e.recorded check_ce6ed26cd901_45.office check_ce6ed26cd901_45.task = .yes ∧ routeCheck check_ce6ed26cd901_45.route e = .yes :=
  completed_iff check_ce6ed26cd901_45 e
example : tests check_ce6ed26cd901_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第十四条（节选）　自治区人民政府人力资源社会保障行政部门会同交通运输等有关部门按照国家规定，推进社会保障卡在公路、铁路、民航等领域的应用。
指定主体共同办理的核对
-/
def check_65ff37285e87_14 : Rule :=
  ⟨"自治区人民政府人力资源社会保障行政部门", "自治区人民政府人力资源社会保障行政部门", "会同交通运输等有关部门按照国家规定，推进社会保障卡在公路、铁路、民航等领域的应用", .coordination⟩
theorem rule_65ff37285e87_14 (e : Evidence) :
    completed check_65ff37285e87_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_65ff37285e87_14.scope = .yes ∧
    e.identity check_65ff37285e87_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65ff37285e87_14.office check_65ff37285e87_14.task = .yes ∧
    e.recorded check_65ff37285e87_14.office check_65ff37285e87_14.task = .yes ∧ routeCheck check_65ff37285e87_14.route e = .yes :=
  completed_iff check_65ff37285e87_14 e
example : tests check_65ff37285e87_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十六条（节选）　鼓励设区的市、县级人民政府按照国家和自治区有关规定开展社会信用体系建设创建示范活动，推广信用体系建设、信用管理和信用惠民等方面的创新经验。
指定主体实际经办的核对
-/
def check_c7b050c547da_16 : Rule :=
  ⟨"鼓励设区的市、县级人民政府", "鼓励设区的市、县级人民政府", "按照国家和自治区有关规定开展社会信用体系建设创建示范活动，推广信用体系建设、信用管理和信用惠民等方面的创新经验", .routine⟩
theorem rule_c7b050c547da_16 (e : Evidence) :
    completed check_c7b050c547da_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_c7b050c547da_16.scope = .yes ∧
    e.identity check_c7b050c547da_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c7b050c547da_16.office check_c7b050c547da_16.task = .yes ∧
    e.recorded check_c7b050c547da_16.office check_c7b050c547da_16.task = .yes ∧ routeCheck check_c7b050c547da_16.route e = .yes :=
  completed_iff check_c7b050c547da_16 e
example : tests check_c7b050c547da_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二十三条（节选）　鼓励市场信用信息采集单位依法依约向信用信息共享平台提供市场信用信息。
指定主体实际经办的核对
-/
def check_c7b050c547da_23 : Rule :=
  ⟨"鼓励市场信用信息采集单位", "鼓励市场信用信息采集单位", "依法依约向信用信息共享平台提供市场信用信息", .routine⟩
theorem rule_c7b050c547da_23 (e : Evidence) :
    completed check_c7b050c547da_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_c7b050c547da_23.scope = .yes ∧
    e.identity check_c7b050c547da_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c7b050c547da_23.office check_c7b050c547da_23.task = .yes ∧
    e.recorded check_c7b050c547da_23.office check_c7b050c547da_23.task = .yes ∧ routeCheck check_c7b050c547da_23.route e = .yes :=
  completed_iff check_c7b050c547da_23 e
example : tests check_c7b050c547da_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第五条（节选）　各级人民政府领导社会科学普及工作，制定促进社会科学普及事业发展的具体措施，加强对社会科学普及工作的组织协调和督促检查。
指定主体实际经办的核对
-/
def check_9bac753f9712_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导社会科学普及工作，制定促进社会科学普及事业发展的具体措施，加强对社会科学普及工作的组织协调和督促检查", .routine⟩
theorem rule_9bac753f9712_5 (e : Evidence) :
    completed check_9bac753f9712_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9bac753f9712_5.scope = .yes ∧
    e.identity check_9bac753f9712_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9bac753f9712_5.office check_9bac753f9712_5.task = .yes ∧
    e.recorded check_9bac753f9712_5.office check_9bac753f9712_5.task = .yes ∧ routeCheck check_9bac753f9712_5.route e = .yes :=
  completed_iff check_9bac753f9712_5 e
example : tests check_9bac753f9712_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第三十一条（节选）　自治区人民政府建立全区共享的社会科学普及网络平台，推动社会科学普及资源的公开和共享。
指定主体实际经办的核对
-/
def check_9bac753f9712_31 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "建立全区共享的社会科学普及网络平台，推动社会科学普及资源的公开和共享", .routine⟩
theorem rule_9bac753f9712_31 (e : Evidence) :
    completed check_9bac753f9712_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_9bac753f9712_31.scope = .yes ∧
    e.identity check_9bac753f9712_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9bac753f9712_31.office check_9bac753f9712_31.task = .yes ∧
    e.recorded check_9bac753f9712_31.office check_9bac753f9712_31.task = .yes ∧ routeCheck check_9bac753f9712_31.route e = .yes :=
  completed_iff check_9bac753f9712_31 e
example : tests check_9bac753f9712_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第七条（节选）　鼓励和支持私营企业实施名牌战略。
指定主体实际经办的核对
-/
def check_7a9b32ae00ee_7 : Rule :=
  ⟨"鼓励和支持私营企业", "鼓励和支持私营企业", "实施名牌战略", .routine⟩
theorem rule_7a9b32ae00ee_7 (e : Evidence) :
    completed check_7a9b32ae00ee_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_7a9b32ae00ee_7.scope = .yes ∧
    e.identity check_7a9b32ae00ee_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7a9b32ae00ee_7.office check_7a9b32ae00ee_7.task = .yes ∧
    e.recorded check_7a9b32ae00ee_7.office check_7a9b32ae00ee_7.task = .yes ∧ routeCheck check_7a9b32ae00ee_7.route e = .yes :=
  completed_iff check_7a9b32ae00ee_7 e
example : tests check_7a9b32ae00ee_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第五条（节选）　自治区人民政府对少数民族聚居地区、边远山区、贫困地区的科普资金给予重点扶持。
指定主体实际经办的核对
-/
def check_a2780e125de7_5 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "对少数民族聚居地区、边远山区、贫困地区的科普资金给予重点扶持", .routine⟩
theorem rule_a2780e125de7_5 (e : Evidence) :
    completed check_a2780e125de7_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2780e125de7_5.scope = .yes ∧
    e.identity check_a2780e125de7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2780e125de7_5.office check_a2780e125de7_5.task = .yes ∧
    e.recorded check_a2780e125de7_5.office check_a2780e125de7_5.task = .yes ∧ routeCheck check_a2780e125de7_5.route e = .yes :=
  completed_iff check_a2780e125de7_5 e
example : tests check_a2780e125de7_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第八条（节选）　各级科学技术协会组织开展群众性、社会性、经常性的科普活动，充分发挥有关学会、协会和专业技术研究会在科普工作中的作用，支持各部门、各单位和基层科普组织开展科普活动，协助政府制定科普工作规划，为政府科普工作决策提供建议。
指定主体实际经办的核对
-/
def check_a2780e125de7_8 : Rule :=
  ⟨"各级科学技术协会", "各级科学技术协会", "组织开展群众性、社会性、经常性的科普活动，充分发挥有关学会、协会和专业技术研究会在科普工作中的作用，支持各部门、各单位和基层科普组织开展科普活动，协助政府制定科普工作规划，为政府科普工作决策提供建议", .routine⟩
theorem rule_a2780e125de7_8 (e : Evidence) :
    completed check_a2780e125de7_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2780e125de7_8.scope = .yes ∧
    e.identity check_a2780e125de7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2780e125de7_8.office check_a2780e125de7_8.task = .yes ∧
    e.recorded check_a2780e125de7_8.office check_a2780e125de7_8.task = .yes ∧ routeCheck check_a2780e125de7_8.route e = .yes :=
  completed_iff check_a2780e125de7_8 e
example : tests check_a2780e125de7_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十四条（节选）　鼓励企业制定并实施知识产权战略，推进核心技术专利化，拥有自主知识产权的核心技术、知名品牌和标准，增强核心竞争力。
指定主体实际经办的核对
-/
def check_54b7a84fb807_24 : Rule :=
  ⟨"鼓励企业", "鼓励企业", "制定并实施知识产权战略，推进核心技术专利化，拥有自主知识产权的核心技术、知名品牌和标准，增强核心竞争力", .routine⟩
theorem rule_54b7a84fb807_24 (e : Evidence) :
    completed check_54b7a84fb807_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_54b7a84fb807_24.scope = .yes ∧
    e.identity check_54b7a84fb807_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_54b7a84fb807_24.office check_54b7a84fb807_24.task = .yes ∧
    e.recorded check_54b7a84fb807_24.office check_54b7a84fb807_24.task = .yes ∧ routeCheck check_54b7a84fb807_24.route e = .yes :=
  completed_iff check_54b7a84fb807_24 e
example : tests check_54b7a84fb807_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五十九条（节选）　自治区人民政府有关部门建立财政科研资金跨境使用机制，允许跨境联合项目资金拨付至国（境）外牵头或者参与单位，开展创新要素跨境便利流动试点，探索外籍科学家领衔承担自治区财政支持的科技项目，支持各国科研人员共同攻克基础前沿科学问题。
指定主体实际经办的核对
-/
def check_54b7a84fb807_59 : Rule :=
  ⟨"自治区人民政府有关部门", "自治区人民政府有关部门", "建立财政科研资金跨境使用机制，允许跨境联合项目资金拨付至国（境）外牵头或者参与单位，开展创新要素跨境便利流动试点，探索外籍科学家领衔承担自治区财政支持的科技项目，支持各国科研人员共同攻克基础前沿科学问题", .routine⟩
theorem rule_54b7a84fb807_59 (e : Evidence) :
    completed check_54b7a84fb807_59 e = true ↔ e.sameMatter = true ∧ e.conditions check_54b7a84fb807_59.scope = .yes ∧
    e.identity check_54b7a84fb807_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_54b7a84fb807_59.office check_54b7a84fb807_59.task = .yes ∧
    e.recorded check_54b7a84fb807_59.office check_54b7a84fb807_59.task = .yes ∧ routeCheck check_54b7a84fb807_59.route e = .yes :=
  completed_iff check_54b7a84fb807_59 e
example : tests check_54b7a84fb807_59 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十二条（节选）　自治区人民政府建立健全科技安全工作协调机制，加强科技安全制度建设，提高维护科技安全的能力，强化产业链供应链安全保障，防范化解科技领域重大风险。
指定主体实际经办的核对
-/
def check_54b7a84fb807_72 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "建立健全科技安全工作协调机制，加强科技安全制度建设，提高维护科技安全的能力，强化产业链供应链安全保障，防范化解科技领域重大风险", .routine⟩
theorem rule_54b7a84fb807_72 (e : Evidence) :
    completed check_54b7a84fb807_72 e = true ↔ e.sameMatter = true ∧ e.conditions check_54b7a84fb807_72.scope = .yes ∧
    e.identity check_54b7a84fb807_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_54b7a84fb807_72.office check_54b7a84fb807_72.task = .yes ∧
    e.recorded check_54b7a84fb807_72.office check_54b7a84fb807_72.task = .yes ∧ routeCheck check_54b7a84fb807_72.route e = .yes :=
  completed_iff check_54b7a84fb807_72 e
example : tests check_54b7a84fb807_72 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十八条（节选）　支持融资担保公司、融资租赁公司等地方金融机构按照有关规定开发特色金融产品和服务，为科技企业提供融资便利。
指定主体实际经办的核对
-/
def check_54b7a84fb807_78 : Rule :=
  ⟨"支持融资担保公司、融资租赁公司等地方金融机构", "支持融资担保公司、融资租赁公司等地方金融机构", "按照有关规定开发特色金融产品和服务，为科技企业提供融资便利", .routine⟩
theorem rule_54b7a84fb807_78 (e : Evidence) :
    completed check_54b7a84fb807_78 e = true ↔ e.sameMatter = true ∧ e.conditions check_54b7a84fb807_78.scope = .yes ∧
    e.identity check_54b7a84fb807_78.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_54b7a84fb807_78.office check_54b7a84fb807_78.task = .yes ∧
    e.recorded check_54b7a84fb807_78.office check_54b7a84fb807_78.task = .yes ∧ routeCheck check_54b7a84fb807_78.route e = .yes :=
  completed_iff check_54b7a84fb807_78 e
example : tests check_54b7a84fb807_78 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三条（节选）　税收保障工作坚持政府领导、税务主管、部门配合、社会参与、信息化支撑、司法保障的原则。
指定主体实际经办的核对
-/
def check_7fee84fa050b_3 : Rule :=
  ⟨"税收保障工作坚持政府", "税收保障工作坚持政府", "领导、税务主管、部门配合、社会参与、信息化支撑、司法保障的原则", .routine⟩
theorem rule_7fee84fa050b_3 (e : Evidence) :
    completed check_7fee84fa050b_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_7fee84fa050b_3.scope = .yes ∧
    e.identity check_7fee84fa050b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7fee84fa050b_3.office check_7fee84fa050b_3.task = .yes ∧
    e.recorded check_7fee84fa050b_3.office check_7fee84fa050b_3.task = .yes ∧ routeCheck check_7fee84fa050b_3.route e = .yes :=
  completed_iff check_7fee84fa050b_3 e
example : tests check_7fee84fa050b_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十六条（节选）　涉税信息目录由自治区税务机关会同大数据等有关部门制定和公布，并根据经济和社会发展情况适时调整。
指定主体共同办理的核对
-/
def check_7fee84fa050b_16 : Rule :=
  ⟨"涉税信息目录由", "自治区税务机关", "会同大数据等有关部门制定和公布，并根据经济和社会发展情况适时调整", .coordination⟩
theorem rule_7fee84fa050b_16 (e : Evidence) :
    completed check_7fee84fa050b_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_7fee84fa050b_16.scope = .yes ∧
    e.identity check_7fee84fa050b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7fee84fa050b_16.office check_7fee84fa050b_16.task = .yes ∧
    e.recorded check_7fee84fa050b_16.office check_7fee84fa050b_16.task = .yes ∧ routeCheck check_7fee84fa050b_16.route e = .yes :=
  completed_iff check_7fee84fa050b_16 e
example : tests check_7fee84fa050b_16 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第四条（节选）　村（居）民委员会依法开展精神卫生工作，并对所在地人民政府和有关部门开展精神卫生工作予以协助。
指定主体实际经办的核对
-/
def check_84890e31113d_4 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "依法开展精神卫生工作，并对所在地人民政府和有关部门开展精神卫生工作予以协助", .routine⟩
theorem rule_84890e31113d_4 (e : Evidence) :
    completed check_84890e31113d_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_84890e31113d_4.scope = .yes ∧
    e.identity check_84890e31113d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84890e31113d_4.office check_84890e31113d_4.task = .yes ∧
    e.recorded check_84890e31113d_4.office check_84890e31113d_4.task = .yes ∧ routeCheck check_84890e31113d_4.route e = .yes :=
  completed_iff check_84890e31113d_4 e
example : tests check_84890e31113d_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第五条（节选）　自治区和红树林资源所在地设区的市、县级人民政府林业主管部门负责本行政区域内红树林资源的保护和管理工作。
指定主体实际经办的核对
-/
def check_22f85990662f_5 : Rule :=
  ⟨"自治区和红树林资源所在地设区的市、县级人民政府林业主管部门", "自治区和红树林资源所在地设区的市、县级人民政府林业主管部门", "负责本行政区域内红树林资源的保护和管理工作", .routine⟩
theorem rule_22f85990662f_5 (e : Evidence) :
    completed check_22f85990662f_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_22f85990662f_5.scope = .yes ∧
    e.identity check_22f85990662f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_22f85990662f_5.office check_22f85990662f_5.task = .yes ∧
    e.recorded check_22f85990662f_5.office check_22f85990662f_5.task = .yes ∧ routeCheck check_22f85990662f_5.route e = .yes :=
  completed_iff check_22f85990662f_5 e
example : tests check_22f85990662f_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第六条（节选）　红树林资源所在地村（居）民委员会根据当地实际，推动在村规民约或者居民公约中规定红树林资源保护措施，协助人民政府和有关部门做好红树林资源的保护和管理工作。
指定主体实际经办的核对
-/
def check_22f85990662f_6 : Rule :=
  ⟨"红树林资源所在地村（居）民委员会", "红树林资源所在地村（居）民委员会", "根据当地实际，推动在村规民约或者居民公约中规定红树林资源保护措施，协助人民政府和有关部门做好红树林资源的保护和管理工作", .routine⟩
theorem rule_22f85990662f_6 (e : Evidence) :
    completed check_22f85990662f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_22f85990662f_6.scope = .yes ∧
    e.identity check_22f85990662f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_22f85990662f_6.office check_22f85990662f_6.task = .yes ∧
    e.recorded check_22f85990662f_6.office check_22f85990662f_6.task = .yes ∧ routeCheck check_22f85990662f_6.route e = .yes :=
  completed_iff check_22f85990662f_6 e
example : tests check_22f85990662f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第六条（节选）　乡镇人民政府、街道办事处按照职责，做好辖区内红色资源保护传承工作。
指定主体实际经办的核对
-/
def check_0e52eec342f2_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "按照职责，做好辖区内红色资源保护传承工作", .routine⟩
theorem rule_0e52eec342f2_6 (e : Evidence) :
    completed check_0e52eec342f2_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_0e52eec342f2_6.scope = .yes ∧
    e.identity check_0e52eec342f2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0e52eec342f2_6.office check_0e52eec342f2_6.task = .yes ∧
    e.recorded check_0e52eec342f2_6.office check_0e52eec342f2_6.task = .yes ∧ routeCheck check_0e52eec342f2_6.route e = .yes :=
  completed_iff check_0e52eec342f2_6 e
example : tests check_0e52eec342f2_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十一条（节选）　鼓励列入红色资源名录的旧址、遗址、纪念设施或者场所保护责任人与机关、群团组织、企业事业单位、社会组织和其他组织建立共建共享机制，为开展革命传统教育和爱国主义教育等活动提供便利。
指定主体实际经办的核对
-/
def check_0e52eec342f2_41 : Rule :=
  ⟨"鼓励列入红色资源名录的旧址、遗址、纪念设施或者场所保护责任人与机关、群团组织、企业事业单位、社会组织和其他组织", "鼓励列入红色资源名录的旧址、遗址、纪念设施或者场所保护责任人与机关、群团组织、企业事业单位、社会组织和其他组织", "建立共建共享机制，为开展革命传统教育和爱国主义教育等活动提供便利", .routine⟩
theorem rule_0e52eec342f2_41 (e : Evidence) :
    completed check_0e52eec342f2_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_0e52eec342f2_41.scope = .yes ∧
    e.identity check_0e52eec342f2_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0e52eec342f2_41.office check_0e52eec342f2_41.task = .yes ∧
    e.recorded check_0e52eec342f2_41.office check_0e52eec342f2_41.task = .yes ∧ routeCheck check_0e52eec342f2_41.route e = .yes :=
  completed_iff check_0e52eec342f2_41 e
example : tests check_0e52eec342f2_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四十五条（节选）　鼓励各级各类高校、科研机构和党史、档案等相关单位开展跨行政区域红色资源合作研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升红色资源的影响力。
指定主体实际经办的核对
-/
def check_0e52eec342f2_45 : Rule :=
  ⟨"鼓励各级各类高校、科研机构和党史、档案等相关单位", "鼓励各级各类高校、科研机构和党史、档案等相关单位", "开展跨行政区域红色资源合作研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升红色资源的影响力", .routine⟩
theorem rule_0e52eec342f2_45 (e : Evidence) :
    completed check_0e52eec342f2_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_0e52eec342f2_45.scope = .yes ∧
    e.identity check_0e52eec342f2_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0e52eec342f2_45.office check_0e52eec342f2_45.task = .yes ∧
    e.recorded check_0e52eec342f2_45.office check_0e52eec342f2_45.task = .yes ∧ routeCheck check_0e52eec342f2_45.route e = .yes :=
  completed_iff check_0e52eec342f2_45 e
example : tests check_0e52eec342f2_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第十一条（节选）　统计检查员经国家统计机构或者自治区人民政府统计机构培训合格后，由自治区人民政府统计机构或者其指定的机关委任并发给《统计检查证》。
指定主体实际经办的核对
-/
def check_a95482820f0a_11 : Rule :=
  ⟨"统计检查员经国家统计机构或者自治区人民政府统计机构培训合格后，由", "自治区人民政府", "统计机构或者其指定的机关委任并发给《统计检查证》", .routine⟩
theorem rule_a95482820f0a_11 (e : Evidence) :
    completed check_a95482820f0a_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_a95482820f0a_11.scope = .yes ∧
    e.identity check_a95482820f0a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a95482820f0a_11.office check_a95482820f0a_11.task = .yes ∧
    e.recorded check_a95482820f0a_11.office check_a95482820f0a_11.task = .yes ∧ routeCheck check_a95482820f0a_11.route e = .yes :=
  completed_iff check_a95482820f0a_11 e
example : tests check_a95482820f0a_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第九条（节选）　中等职业学校教育由中等职业学校实施。
指定主体实际经办的核对
-/
def check_389391b7d573_9 : Rule :=
  ⟨"中等职业学校教育由", "中等职业学校", "实施", .routine⟩
theorem rule_389391b7d573_9 (e : Evidence) :
    completed check_389391b7d573_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_389391b7d573_9.scope = .yes ∧
    e.identity check_389391b7d573_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_389391b7d573_9.office check_389391b7d573_9.task = .yes ∧
    e.recorded check_389391b7d573_9.office check_389391b7d573_9.task = .yes ∧ routeCheck check_389391b7d573_9.route e = .yes :=
  completed_iff check_389391b7d573_9 e
example : tests check_389391b7d573_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第二十条（节选）　职业学校、职业培训机构在办学形式、专业设置、教学培训计划、教师聘用、招收学生、人事任免、经费使用等方面依照国家和自治区的规定享有自主权。
指定主体实际经办的核对
-/
def check_389391b7d573_20 : Rule :=
  ⟨"职业学校、职业培训机构", "职业学校、职业培训机构", "在办学形式、专业设置、教学培训计划、教师聘用、招收学生、人事任免、经费使用等方面依照国家和自治区的规定享有自主权", .routine⟩
theorem rule_389391b7d573_20 (e : Evidence) :
    completed check_389391b7d573_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_389391b7d573_20.scope = .yes ∧
    e.identity check_389391b7d573_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_389391b7d573_20.office check_389391b7d573_20.task = .yes ∧
    e.recorded check_389391b7d573_20.office check_389391b7d573_20.task = .yes ∧ routeCheck check_389391b7d573_20.route e = .yes :=
  completed_iff check_389391b7d573_20 e
example : tests check_389391b7d573_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第二十七条（节选）　学生人数平均公用经费标准由自治区人民政府另行制定。
指定主体实际经办的核对
-/
def check_389391b7d573_27 : Rule :=
  ⟨"学生人数平均公用经费标准由", "自治区人民政府", "另行制定", .routine⟩
theorem rule_389391b7d573_27 (e : Evidence) :
    completed check_389391b7d573_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_389391b7d573_27.scope = .yes ∧
    e.identity check_389391b7d573_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_389391b7d573_27.office check_389391b7d573_27.task = .yes ∧
    e.recorded check_389391b7d573_27.office check_389391b7d573_27.task = .yes ∧ routeCheck check_389391b7d573_27.route e = .yes :=
  completed_iff check_389391b7d573_27 e
example : tests check_389391b7d573_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十四条（节选）　自治区人民政府著作权行政管理部门负责本行政区域的著作权人的作品登记工作。
指定主体实际经办的核对
-/
def check_efda952372af_14 : Rule :=
  ⟨"自治区人民政府著作权行政管理部门", "自治区人民政府著作权行政管理部门", "负责本行政区域的著作权人的作品登记工作", .routine⟩
theorem rule_efda952372af_14 (e : Evidence) :
    completed check_efda952372af_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_efda952372af_14.scope = .yes ∧
    e.identity check_efda952372af_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_efda952372af_14.office check_efda952372af_14.task = .yes ∧
    e.recorded check_efda952372af_14.office check_efda952372af_14.task = .yes ∧ routeCheck check_efda952372af_14.route e = .yes :=
  completed_iff check_efda952372af_14 e
example : tests check_efda952372af_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第七条（节选）　审定通过的蚕品种，由自治区人民政府农业农村主管部门公告。
指定主体实际经办的核对
-/
def check_8917d8171631_7 : Rule :=
  ⟨"审定通过的蚕品种，由", "自治区人民政府农业农村主管部门", "公告", .routine⟩
theorem rule_8917d8171631_7 (e : Evidence) :
    completed check_8917d8171631_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_8917d8171631_7.scope = .yes ∧
    e.identity check_8917d8171631_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8917d8171631_7.office check_8917d8171631_7.task = .yes ∧
    e.recorded check_8917d8171631_7.office check_8917d8171631_7.task = .yes ∧ routeCheck check_8917d8171631_7.route e = .yes :=
  completed_iff check_8917d8171631_7 e
example : tests check_8917d8171631_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第四条（节选）　各业务主管部门协同价格、财政主管部门对行政事业性收费进行管理监督。
指定主体实际经办的核对
-/
def check_78251c3ff5b0_4 : Rule :=
  ⟨"各业务主管部门协同价格、财政主管部门", "各业务主管部门协同价格、财政主管部门", "对行政事业性收费进行管理监督", .routine⟩
theorem rule_78251c3ff5b0_4 (e : Evidence) :
    completed check_78251c3ff5b0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_78251c3ff5b0_4.scope = .yes ∧
    e.identity check_78251c3ff5b0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78251c3ff5b0_4.office check_78251c3ff5b0_4.task = .yes ∧
    e.recorded check_78251c3ff5b0_4.office check_78251c3ff5b0_4.task = .yes ∧ routeCheck check_78251c3ff5b0_4.route e = .yes :=
  completed_iff check_78251c3ff5b0_4 e
example : tests check_78251c3ff5b0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第六条（节选）　自治区财政和价格主管部门共同对行政事业性收费的项目和标准进行审核管理。
指定主体共同办理的核对
-/
def check_78251c3ff5b0_6 : Rule :=
  ⟨"自治区财政和价格主管部门", "自治区财政和价格主管部门", "共同对行政事业性收费的项目和标准进行审核管理", .coordination⟩
theorem rule_78251c3ff5b0_6 (e : Evidence) :
    completed check_78251c3ff5b0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_78251c3ff5b0_6.scope = .yes ∧
    e.identity check_78251c3ff5b0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78251c3ff5b0_6.office check_78251c3ff5b0_6.task = .yes ∧
    e.recorded check_78251c3ff5b0_6.office check_78251c3ff5b0_6.task = .yes ∧ routeCheck check_78251c3ff5b0_6.route e = .yes :=
  completed_iff check_78251c3ff5b0_6 e
example : tests check_78251c3ff5b0_6 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第二十七条（节选）　本条例具体应用中的问题由自治区人民政府的价格、财政主管部门解释。
指定主体实际经办的核对
-/
def check_78251c3ff5b0_27 : Rule :=
  ⟨"本条例具体应用中的问题由", "自治区人民政府的价格、财政主管部门", "解释", .routine⟩
theorem rule_78251c3ff5b0_27 (e : Evidence) :
    completed check_78251c3ff5b0_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_78251c3ff5b0_27.scope = .yes ∧
    e.identity check_78251c3ff5b0_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78251c3ff5b0_27.office check_78251c3ff5b0_27.task = .yes ∧
    e.recorded check_78251c3ff5b0_27.office check_78251c3ff5b0_27.task = .yes ∧ routeCheck check_78251c3ff5b0_27.route e = .yes :=
  completed_iff check_78251c3ff5b0_27 e
example : tests check_78251c3ff5b0_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第十条（节选）　财政监督采取专项检查、综合检查和个别审查等方式，加强源头监管、过程跟踪和绩效评价。
指定主体实际经办的核对
-/
def check_39c6fad0c7ba_10 : Rule :=
  ⟨"财政", "财政", "监督采取专项检查、综合检查和个别审查等方式，加强源头监管、过程跟踪和绩效评价", .routine⟩
theorem rule_39c6fad0c7ba_10 (e : Evidence) :
    completed check_39c6fad0c7ba_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_39c6fad0c7ba_10.scope = .yes ∧
    e.identity check_39c6fad0c7ba_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_39c6fad0c7ba_10.office check_39c6fad0c7ba_10.task = .yes ∧
    e.recorded check_39c6fad0c7ba_10.office check_39c6fad0c7ba_10.task = .yes ∧ routeCheck check_39c6fad0c7ba_10.route e = .yes :=
  completed_iff check_39c6fad0c7ba_10 e
example : tests check_39c6fad0c7ba_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第十二条（节选）　检查人员的回避由财政部门负责人决定。
指定主体作出决定的核对
-/
def check_39c6fad0c7ba_12 : Rule :=
  ⟨"检查人员的回避由", "财政部门负责人", "决定", .decision⟩
theorem rule_39c6fad0c7ba_12 (e : Evidence) :
    completed check_39c6fad0c7ba_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_39c6fad0c7ba_12.scope = .yes ∧
    e.identity check_39c6fad0c7ba_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_39c6fad0c7ba_12.office check_39c6fad0c7ba_12.task = .yes ∧
    e.recorded check_39c6fad0c7ba_12.office check_39c6fad0c7ba_12.task = .yes ∧ routeCheck check_39c6fad0c7ba_12.route e = .yes :=
  completed_iff check_39c6fad0c7ba_12 e
example : tests check_39c6fad0c7ba_12 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第十三条（节选）　财政部门实施检查，一般应于三个工作日前向监督对象送达《财政检查通知书》。
指定主体实际经办的核对
-/
def check_39c6fad0c7ba_13 : Rule :=
  ⟨"财政部门", "财政部门", "实施检查，一般应于三个工作日前向监督对象送达《财政检查通知书》", .routine⟩
theorem rule_39c6fad0c7ba_13 (e : Evidence) :
    completed check_39c6fad0c7ba_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_39c6fad0c7ba_13.scope = .yes ∧
    e.identity check_39c6fad0c7ba_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_39c6fad0c7ba_13.office check_39c6fad0c7ba_13.task = .yes ∧
    e.recorded check_39c6fad0c7ba_13.office check_39c6fad0c7ba_13.task = .yes ∧ routeCheck check_39c6fad0c7ba_13.route e = .yes :=
  completed_iff check_39c6fad0c7ba_13 e
example : tests check_39c6fad0c7ba_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十一条（节选）　物价主管部门对赃物的估价结论和复核估价结论是行政执法机关、司法机关办理案件的证据。
指定主体实际经办的核对
-/
def check_fb53560c8771_11 : Rule :=
  ⟨"物价主管部门", "物价主管部门", "对赃物的估价结论和复核估价结论是行政执法机关、司法机关办理案件的证据", .routine⟩
theorem rule_fb53560c8771_11 (e : Evidence) :
    completed check_fb53560c8771_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_fb53560c8771_11.scope = .yes ∧
    e.identity check_fb53560c8771_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fb53560c8771_11.office check_fb53560c8771_11.task = .yes ∧
    e.recorded check_fb53560c8771_11.office check_fb53560c8771_11.task = .yes ∧ routeCheck check_fb53560c8771_11.route e = .yes :=
  completed_iff check_fb53560c8771_11 e
example : tests check_fb53560c8771_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第二十条（节选）　本条例执行中的具体应用问题由自治区物价主管部门解释。
指定主体实际经办的核对
-/
def check_fb53560c8771_20 : Rule :=
  ⟨"本条例执行中的具体应用问题由", "自治区物价主管部门", "解释", .routine⟩
theorem rule_fb53560c8771_20 (e : Evidence) :
    completed check_fb53560c8771_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_fb53560c8771_20.scope = .yes ∧
    e.identity check_fb53560c8771_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fb53560c8771_20.office check_fb53560c8771_20.task = .yes ∧
    e.recorded check_fb53560c8771_20.office check_fb53560c8771_20.task = .yes ∧ routeCheck check_fb53560c8771_20.route e = .yes :=
  completed_iff check_fb53560c8771_20 e
example : tests check_fb53560c8771_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第十三条（节选）　具体种类和管理办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_2ae4e0e4396f_13 : Rule :=
  ⟨"具体种类和管理办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_2ae4e0e4396f_13 (e : Evidence) :
    completed check_2ae4e0e4396f_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_2ae4e0e4396f_13.scope = .yes ∧
    e.identity check_2ae4e0e4396f_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2ae4e0e4396f_13.office check_2ae4e0e4396f_13.task = .yes ∧
    e.recorded check_2ae4e0e4396f_13.office check_2ae4e0e4396f_13.task = .yes ∧ routeCheck check_2ae4e0e4396f_13.route e = .yes :=
  completed_iff check_2ae4e0e4396f_13 e
example : tests check_2ae4e0e4396f_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四条（节选）　自治区和设区的市邮政管理部门负责本行政区域内邮政业规划的编制和邮政普遍服务、邮政市场的监督管理工作。
指定主体实际经办的核对
-/
def check_395b168e7eb3_4 : Rule :=
  ⟨"自治区和设区的市邮政管理部门", "自治区和设区的市邮政管理部门", "负责本行政区域内邮政业规划的编制和邮政普遍服务、邮政市场的监督管理工作", .routine⟩
theorem rule_395b168e7eb3_4 (e : Evidence) :
    completed check_395b168e7eb3_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_395b168e7eb3_4.scope = .yes ∧
    e.identity check_395b168e7eb3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_395b168e7eb3_4.office check_395b168e7eb3_4.task = .yes ∧
    e.recorded check_395b168e7eb3_4.office check_395b168e7eb3_4.task = .yes ∧ routeCheck check_395b168e7eb3_4.route e = .yes :=
  completed_iff check_395b168e7eb3_4 e
example : tests check_395b168e7eb3_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第十七条（节选）　利用钟乳石洞穴从事旅游经营实行有偿使用制度，其具体办法由自治区人民政府另行规定。
指定主体实际经办的核对
-/
def check_411729dea105_17 : Rule :=
  ⟨"利用钟乳石洞穴从事旅游经营实行有偿使用制度，其具体办法由", "自治区人民政府", "另行规定", .routine⟩
theorem rule_411729dea105_17 (e : Evidence) :
    completed check_411729dea105_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_411729dea105_17.scope = .yes ∧
    e.identity check_411729dea105_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_411729dea105_17.office check_411729dea105_17.task = .yes ∧
    e.recorded check_411729dea105_17.office check_411729dea105_17.task = .yes ∧ routeCheck check_411729dea105_17.route e = .yes :=
  completed_iff check_411729dea105_17 e
example : tests check_411729dea105_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第八条（节选）　自治区人民政府和铁路沿线各级人民政府建立护路联防组织和工作制度。
指定主体实际经办的核对
-/
def check_2defe9659d0d_8 : Rule :=
  ⟨"自治区人民政府和铁路沿线各级人民政府", "自治区人民政府和铁路沿线各级人民政府", "建立护路联防组织和工作制度", .routine⟩
theorem rule_2defe9659d0d_8 (e : Evidence) :
    completed check_2defe9659d0d_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_2defe9659d0d_8.scope = .yes ∧
    e.identity check_2defe9659d0d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2defe9659d0d_8.office check_2defe9659d0d_8.task = .yes ∧
    e.recorded check_2defe9659d0d_8.office check_2defe9659d0d_8.task = .yes ∧ routeCheck check_2defe9659d0d_8.route e = .yes :=
  completed_iff check_2defe9659d0d_8 e
example : tests check_2defe9659d0d_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第五条（节选）　乡镇人民政府和街道办事处在上级人民政府地震工作主管部门的指导下，做好防震减灾工作。
指定主体实际经办的核对
-/
def check_1bc0869c33b6_5 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "在上级人民政府地震工作主管部门的指导下，做好防震减灾工作", .routine⟩
theorem rule_1bc0869c33b6_5 (e : Evidence) :
    completed check_1bc0869c33b6_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1bc0869c33b6_5.scope = .yes ∧
    e.identity check_1bc0869c33b6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1bc0869c33b6_5.office check_1bc0869c33b6_5.task = .yes ∧
    e.recorded check_1bc0869c33b6_5.office check_1bc0869c33b6_5.task = .yes ∧ routeCheck check_1bc0869c33b6_5.route e = .yes :=
  completed_iff check_1bc0869c33b6_5 e
example : tests check_1bc0869c33b6_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第十五条（节选）　专用地震监测台网和强震动监测设施的建设、运行所需资金由建设单位承担。
指定主体实际经办的核对
-/
def check_1bc0869c33b6_15 : Rule :=
  ⟨"专用地震监测台网和强震动监测设施的建设、运行所需资金由", "建设单位", "承担", .routine⟩
theorem rule_1bc0869c33b6_15 (e : Evidence) :
    completed check_1bc0869c33b6_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_1bc0869c33b6_15.scope = .yes ∧
    e.identity check_1bc0869c33b6_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1bc0869c33b6_15.office check_1bc0869c33b6_15.task = .yes ∧
    e.recorded check_1bc0869c33b6_15.office check_1bc0869c33b6_15.task = .yes ∧ routeCheck check_1bc0869c33b6_15.route e = .yes :=
  completed_iff check_1bc0869c33b6_15 e
example : tests check_1bc0869c33b6_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第六十条（节选）　乡、民族乡、镇人民代表大会开展预算审查监督工作，参照本条例执行。
指定主体实际经办的核对
-/
def check_716111822760_60 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", "乡、民族乡、镇人民代表大会", "开展预算审查监督工作，参照本条例执行", .routine⟩
theorem rule_716111822760_60 (e : Evidence) :
    completed check_716111822760_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_716111822760_60.scope = .yes ∧
    e.identity check_716111822760_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_716111822760_60.office check_716111822760_60.task = .yes ∧
    e.recorded check_716111822760_60.office check_716111822760_60.task = .yes ∧ routeCheck check_716111822760_60.route e = .yes :=
  completed_iff check_716111822760_60 e
example : tests check_716111822760_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第五条（节选）　县级以上人民政府建设行政主管部门主管本行政区域内的风景名胜区工作，县级以上人民政府设有园林行政主管部门的，由该部门主管本区域内的风景名胜区工作（以下统称风景名胜区行政主管部门）。
指定主体实际经办的核对
-/
def check_ad85c9b891b0_5 : Rule :=
  ⟨"县级以上人民政府建设行政主管部门主管本行政区域内的风景名胜区工作，县级以上人民政府设有园林行政主管部门的，由", "该部门", "主管本区域内的风景名胜区工作（以下统称风景名胜区行政主管部门）", .routine⟩
theorem rule_ad85c9b891b0_5 (e : Evidence) :
    completed check_ad85c9b891b0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad85c9b891b0_5.scope = .yes ∧
    e.identity check_ad85c9b891b0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad85c9b891b0_5.office check_ad85c9b891b0_5.task = .yes ∧
    e.recorded check_ad85c9b891b0_5.office check_ad85c9b891b0_5.task = .yes ∧ routeCheck check_ad85c9b891b0_5.route e = .yes :=
  completed_iff check_ad85c9b891b0_5 e
example : tests check_ad85c9b891b0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第六条（节选）　跨行政区域的风景名胜区管理机构，由其共同的上一级人民政府确定的风景名胜区行政主管部门管理。
指定主体实际经办的核对
-/
def check_ad85c9b891b0_6 : Rule :=
  ⟨"跨行政区域的风景名胜区管理机构，由", "其共同的上一级人民政府", "确定的风景名胜区行政主管部门管理", .routine⟩
theorem rule_ad85c9b891b0_6 (e : Evidence) :
    completed check_ad85c9b891b0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad85c9b891b0_6.scope = .yes ∧
    e.identity check_ad85c9b891b0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad85c9b891b0_6.office check_ad85c9b891b0_6.task = .yes ∧
    e.recorded check_ad85c9b891b0_6.office check_ad85c9b891b0_6.task = .yes ∧ routeCheck check_ad85c9b891b0_6.route e = .yes :=
  completed_iff check_ad85c9b891b0_6 e
example : tests check_ad85c9b891b0_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二十六条（节选）　保护范围由其所在地的市、县人民政府依据批准的风景名胜区规划界定，并沿界设立界标，明确具体界区。
指定主体实际经办的核对
-/
def check_ad85c9b891b0_26 : Rule :=
  ⟨"保护范围由", "其所在地的市、县人民政府", "依据批准的风景名胜区规划界定，并沿界设立界标，明确具体界区", .routine⟩
theorem rule_ad85c9b891b0_26 (e : Evidence) :
    completed check_ad85c9b891b0_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad85c9b891b0_26.scope = .yes ∧
    e.identity check_ad85c9b891b0_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad85c9b891b0_26.office check_ad85c9b891b0_26.task = .yes ∧
    e.recorded check_ad85c9b891b0_26.office check_ad85c9b891b0_26.task = .yes ∧ routeCheck check_ad85c9b891b0_26.route e = .yes :=
  completed_iff check_ad85c9b891b0_26 e
example : tests check_ad85c9b891b0_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十六条（节选）　具体办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_ad85c9b891b0_36 : Rule :=
  ⟨"具体办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_ad85c9b891b0_36 (e : Evidence) :
    completed check_ad85c9b891b0_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad85c9b891b0_36.scope = .yes ∧
    e.identity check_ad85c9b891b0_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad85c9b891b0_36.office check_ad85c9b891b0_36.task = .yes ∧
    e.recorded check_ad85c9b891b0_36.office check_ad85c9b891b0_36.task = .yes ∧ routeCheck check_ad85c9b891b0_36.route e = .yes :=
  completed_iff check_ad85c9b891b0_36 e
example : tests check_ad85c9b891b0_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二十一条（节选）　高新区内的高新技术企业、科技企业孵化器，在享受国家现行税收优惠政策之外的其他税收优惠，由自治区人民政府根据《中华人民共和国民族区域自治法》及相关法律法规的规定另行制定。
指定主体实际经办的核对
-/
def check_11b5f0992d8d_21 : Rule :=
  ⟨"高新区内的高新技术企业、科技企业孵化器，在享受国家现行税收优惠政策之外的其他税收优惠，由", "自治区人民政府", "根据《中华人民共和国民族区域自治法》及相关法律法规的规定另行制定", .routine⟩
theorem rule_11b5f0992d8d_21 (e : Evidence) :
    completed check_11b5f0992d8d_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_11b5f0992d8d_21.scope = .yes ∧
    e.identity check_11b5f0992d8d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11b5f0992d8d_21.office check_11b5f0992d8d_21.task = .yes ∧
    e.recorded check_11b5f0992d8d_21.office check_11b5f0992d8d_21.task = .yes ∧ routeCheck check_11b5f0992d8d_21.route e = .yes :=
  completed_iff check_11b5f0992d8d_21 e
example : tests check_11b5f0992d8d_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十三条（节选）　贷款风险补偿机制由自治区人民政府另行规定。
指定主体实际经办的核对
-/
def check_11b5f0992d8d_33 : Rule :=
  ⟨"贷款风险补偿机制由", "自治区人民政府", "另行规定", .routine⟩
theorem rule_11b5f0992d8d_33 (e : Evidence) :
    completed check_11b5f0992d8d_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_11b5f0992d8d_33.scope = .yes ∧
    e.identity check_11b5f0992d8d_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11b5f0992d8d_33.office check_11b5f0992d8d_33.task = .yes ∧
    e.recorded check_11b5f0992d8d_33.office check_11b5f0992d8d_33.task = .yes ∧ routeCheck check_11b5f0992d8d_33.route e = .yes :=
  completed_iff check_11b5f0992d8d_33 e
example : tests check_11b5f0992d8d_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十条（节选）　高速公路按照国家和自治区有关规定实行联网收费、统一清分和结算，所需费用由高速公路经营者共同承担。
指定主体共同办理的核对
-/
def check_a940fc36abe8_20 : Rule :=
  ⟨"高速公路按照国家和自治区有关规定实行联网收费、统一清分和结算，所需费用由", "高速公路经营者", "共同承担", .coordination⟩
theorem rule_a940fc36abe8_20 (e : Evidence) :
    completed check_a940fc36abe8_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_a940fc36abe8_20.scope = .yes ∧
    e.identity check_a940fc36abe8_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a940fc36abe8_20.office check_a940fc36abe8_20.task = .yes ∧
    e.recorded check_a940fc36abe8_20.office check_a940fc36abe8_20.task = .yes ∧ routeCheck check_a940fc36abe8_20.route e = .yes :=
  completed_iff check_a940fc36abe8_20 e
example : tests check_a940fc36abe8_20 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement

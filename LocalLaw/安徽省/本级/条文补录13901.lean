import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七十一条（节选）　省人民代表大会常务委员会与上海市、江苏省、浙江省人民代表大会常务委员会建立协同立法工作机制，联合开展协同立法项目立项论证、调研起草、法规草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作，提高协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善。
指定主体实际经办的核对
-/
def check_f6f074ff7291_71 : Rule :=
  ⟨"省人民代表大会常务委员会与上海市、江苏省、浙江省人民代表大会常务委员会", "省人民代表大会常务委员会与上海市、江苏省、浙江省人民代表大会常务委员会", "建立协同立法工作机制，联合开展协同立法项目立项论证、调研起草、法规草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作，提高协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善", .routine⟩
theorem rule_f6f074ff7291_71 (e : Evidence) :
    completed check_f6f074ff7291_71 e = true ↔ e.sameMatter = true ∧ e.conditions check_f6f074ff7291_71.scope = .yes ∧
    e.identity check_f6f074ff7291_71.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f6f074ff7291_71.office check_f6f074ff7291_71.task = .yes ∧
    e.recorded check_f6f074ff7291_71.office check_f6f074ff7291_71.task = .yes ∧ routeCheck check_f6f074ff7291_71.route e = .yes :=
  completed_iff check_f6f074ff7291_71 e
example : tests check_f6f074ff7291_71 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七十八条（节选）　省人民代表大会常务委员会法制工作委员会编制立法规划草案和立法计划草案，并按照常务委员会的要求，督促立法规划和立法计划的落实。
指定主体实际经办的核对
-/
def check_f6f074ff7291_78 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作委员会", "省人民代表大会常务委员会法制工作委员会", "编制立法规划草案和立法计划草案，并按照常务委员会的要求，督促立法规划和立法计划的落实", .routine⟩
theorem rule_f6f074ff7291_78 (e : Evidence) :
    completed check_f6f074ff7291_78 e = true ↔ e.sameMatter = true ∧ e.conditions check_f6f074ff7291_78.scope = .yes ∧
    e.identity check_f6f074ff7291_78.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f6f074ff7291_78.office check_f6f074ff7291_78.task = .yes ∧
    e.recorded check_f6f074ff7291_78.office check_f6f074ff7291_78.task = .yes ∧ routeCheck check_f6f074ff7291_78.route e = .yes :=
  completed_iff check_f6f074ff7291_78 e
example : tests check_f6f074ff7291_78 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第九十一条（节选）　省人民代表大会有关专门委员会、常务委员会工作委员会会同省有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
指定主体共同办理的核对
-/
def check_f6f074ff7291_91 : Rule :=
  ⟨"省人民代表大会有关专门委员会、常务委员会工作委员会", "省人民代表大会有关专门委员会、常务委员会工作委员会", "会同省有关部门和单位，加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .coordination⟩
theorem rule_f6f074ff7291_91 (e : Evidence) :
    completed check_f6f074ff7291_91 e = true ↔ e.sameMatter = true ∧ e.conditions check_f6f074ff7291_91.scope = .yes ∧
    e.identity check_f6f074ff7291_91.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f6f074ff7291_91.office check_f6f074ff7291_91.task = .yes ∧
    e.recorded check_f6f074ff7291_91.office check_f6f074ff7291_91.task = .yes ∧ routeCheck check_f6f074ff7291_91.route e = .yes :=
  completed_iff check_f6f074ff7291_91 e
example : tests check_f6f074ff7291_91 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第二十一条（节选）　省人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员和委员的人选，由常务委员会主任会议在常务委员会组成人员中提名，常务委员会任免。
指定主体实际经办的核对
-/
def check_71f958398023_21 : Rule :=
  ⟨"省人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员和委员的人选，由", "常务委员会主任会议", "在常务委员会组成人员中提名，常务委员会任免", .routine⟩
theorem rule_71f958398023_21 (e : Evidence) :
    completed check_71f958398023_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_71f958398023_21.scope = .yes ∧
    e.identity check_71f958398023_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_71f958398023_21.office check_71f958398023_21.task = .yes ∧
    e.recorded check_71f958398023_21.office check_71f958398023_21.task = .yes ∧ routeCheck check_71f958398023_21.route e = .yes :=
  completed_iff check_71f958398023_21 e
example : tests check_71f958398023_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第二十二条（节选）　省人民代表大会常务委员会组织的关于特定问题的调查委员会的主任委员、副主任委员和委员人选，由常务委员会主任会议在常务委员会组成人员和本级其他代表中提名，常务委员会会议通过。
指定主体实际经办的核对
-/
def check_71f958398023_22 : Rule :=
  ⟨"省人民代表大会常务委员会组织的关于特定问题的调查委员会的主任委员、副主任委员和委员人选，由", "常务委员会主任会议", "在常务委员会组成人员和本级其他代表中提名，常务委员会会议通过", .routine⟩
theorem rule_71f958398023_22 (e : Evidence) :
    completed check_71f958398023_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_71f958398023_22.scope = .yes ∧
    e.identity check_71f958398023_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_71f958398023_22.office check_71f958398023_22.task = .yes ∧
    e.recorded check_71f958398023_22.office check_71f958398023_22.task = .yes ∧ routeCheck check_71f958398023_22.route e = .yes :=
  completed_iff check_71f958398023_22 e
example : tests check_71f958398023_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第三十三条（节选）　省人民代表大会常务委员会对省人民代表大会选举和常务委员会任命的国家机关工作人员任职期间履行职责情况依法进行监督。
指定主体实际经办的核对
-/
def check_71f958398023_33 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "对省人民代表大会选举和常务委员会任命的国家机关工作人员任职期间履行职责情况依法进行监督", .routine⟩
theorem rule_71f958398023_33 (e : Evidence) :
    completed check_71f958398023_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_71f958398023_33.scope = .yes ∧
    e.identity check_71f958398023_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_71f958398023_33.office check_71f958398023_33.task = .yes ∧
    e.recorded check_71f958398023_33.office check_71f958398023_33.task = .yes ∧ routeCheck check_71f958398023_33.route e = .yes :=
  completed_iff check_71f958398023_33 e
example : tests check_71f958398023_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_2ae63ddb6c9a_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制，充分发扬民主，集体行使职权", .routine⟩
theorem rule_2ae63ddb6c9a_4 (e : Evidence) :
    completed check_2ae63ddb6c9a_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_2ae63ddb6c9a_4.scope = .yes ∧
    e.identity check_2ae63ddb6c9a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2ae63ddb6c9a_4.office check_2ae63ddb6c9a_4.task = .yes ∧
    e.recorded check_2ae63ddb6c9a_4.office check_2ae63ddb6c9a_4.task = .yes ∧ routeCheck check_2ae63ddb6c9a_4.route e = .yes :=
  completed_iff check_2ae63ddb6c9a_4 e
example : tests check_2ae63ddb6c9a_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十九条（节选）　区域、行业职工代表大会听取和审议区域、行业内企业执行国家有关劳动、社会保险法律法规情况等报告，讨论通过区域、行业集体合同草案和专项集体合同草案。
指定主体实际经办的核对
-/
def check_a57eea822575_19 : Rule :=
  ⟨"区域、行业职工代表大会", "区域、行业职工代表大会", "听取和审议区域、行业内企业执行国家有关劳动、社会保险法律法规情况等报告，讨论通过区域、行业集体合同草案和专项集体合同草案", .routine⟩
theorem rule_a57eea822575_19 (e : Evidence) :
    completed check_a57eea822575_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_a57eea822575_19.scope = .yes ∧
    e.identity check_a57eea822575_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a57eea822575_19.office check_a57eea822575_19.task = .yes ∧
    e.recorded check_a57eea822575_19.office check_a57eea822575_19.task = .yes ∧ routeCheck check_a57eea822575_19.route e = .yes :=
  completed_iff check_a57eea822575_19 e
example : tests check_a57eea822575_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第三条（节选）　省政务服务主管部门与上海市、江苏省、浙江省政务服务主管部门负责推进长三角政务服务“一网通办”具体工作，共同制定长三角政务服务“一网通办”工作计划、工作方案和政策措施，督促落实相关工作。
指定主体实际经办的核对
-/
def check_d681ea955b8e_3 : Rule :=
  ⟨"省政务服务主管部门与上海市、江苏省、浙江省政务服务主管部门", "省政务服务主管部门与上海市、江苏省、浙江省政务服务主管部门", "负责推进长三角政务服务“一网通办”具体工作，共同制定长三角政务服务“一网通办”工作计划、工作方案和政策措施，督促落实相关工作", .routine⟩
theorem rule_d681ea955b8e_3 (e : Evidence) :
    completed check_d681ea955b8e_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_d681ea955b8e_3.scope = .yes ∧
    e.identity check_d681ea955b8e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d681ea955b8e_3.office check_d681ea955b8e_3.task = .yes ∧
    e.recorded check_d681ea955b8e_3.office check_d681ea955b8e_3.task = .yes ∧ routeCheck check_d681ea955b8e_3.route e = .yes :=
  completed_iff check_d681ea955b8e_3 e
example : tests check_d681ea955b8e_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第八条（节选）　省政务服务主管部门与上海市、江苏省、浙江省相关部门按照长三角政务服务“一网通办”事项清单和高频办事需求，建立政务数据共享清单目录，推动业务数据标准统一，提升政务数据共享效率和供给质量。
指定主体实际经办的核对
-/
def check_d681ea955b8e_8 : Rule :=
  ⟨"省政务服务主管部门与上海市、江苏省、浙江省相关部门", "省政务服务主管部门与上海市、江苏省、浙江省相关部门", "按照长三角政务服务“一网通办”事项清单和高频办事需求，建立政务数据共享清单目录，推动业务数据标准统一，提升政务数据共享效率和供给质量", .routine⟩
theorem rule_d681ea955b8e_8 (e : Evidence) :
    completed check_d681ea955b8e_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_d681ea955b8e_8.scope = .yes ∧
    e.identity check_d681ea955b8e_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d681ea955b8e_8.office check_d681ea955b8e_8.task = .yes ∧
    e.recorded check_d681ea955b8e_8.office check_d681ea955b8e_8.task = .yes ∧ routeCheck check_d681ea955b8e_8.route e = .yes :=
  completed_iff check_d681ea955b8e_8 e
example : tests check_d681ea955b8e_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第十六条（节选）　绿化委员会所需业务经费，由各级财政部门纳入当年财政预算。
指定主体实际经办的核对
-/
def check_79391f39f5c7_16 : Rule :=
  ⟨"绿化委员会所需业务经费，由", "各级财政部门", "纳入当年财政预算", .routine⟩
theorem rule_79391f39f5c7_16 (e : Evidence) :
    completed check_79391f39f5c7_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_79391f39f5c7_16.scope = .yes ∧
    e.identity check_79391f39f5c7_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_79391f39f5c7_16.office check_79391f39f5c7_16.task = .yes ∧
    e.recorded check_79391f39f5c7_16.office check_79391f39f5c7_16.task = .yes ∧ routeCheck check_79391f39f5c7_16.route e = .yes :=
  completed_iff check_79391f39f5c7_16 e
example : tests check_79391f39f5c7_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第五条（节选）　司法行政部门依法对律师、律师事务所和律师协会进行监督、指导，支持律师协会依法维护律师的执业权利。
指定主体实际经办的核对
-/
def check_24e6fb19d3e7_5 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "依法对律师、律师事务所和律师协会进行监督、指导，支持律师协会依法维护律师的执业权利", .routine⟩
theorem rule_24e6fb19d3e7_5 (e : Evidence) :
    completed check_24e6fb19d3e7_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_24e6fb19d3e7_5.scope = .yes ∧
    e.identity check_24e6fb19d3e7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_24e6fb19d3e7_5.office check_24e6fb19d3e7_5.task = .yes ∧
    e.recorded check_24e6fb19d3e7_5.office check_24e6fb19d3e7_5.task = .yes ∧ routeCheck check_24e6fb19d3e7_5.route e = .yes :=
  completed_iff check_24e6fb19d3e7_5 e
example : tests check_24e6fb19d3e7_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第五条（节选）　单位主要负责人或者权力机构领导本单位的内部审计工作，保障内部审计机构或者人员依法履行职责。
指定主体实际经办的核对
-/
def check_403083af73ea_5 : Rule :=
  ⟨"单位主要负责人或者权力机构", "单位主要负责人或者权力机构", "领导本单位的内部审计工作，保障内部审计机构或者人员依法履行职责", .routine⟩
theorem rule_403083af73ea_5 (e : Evidence) :
    completed check_403083af73ea_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_403083af73ea_5.scope = .yes ∧
    e.identity check_403083af73ea_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_403083af73ea_5.office check_403083af73ea_5.task = .yes ∧
    e.recorded check_403083af73ea_5.office check_403083af73ea_5.task = .yes ∧ routeCheck check_403083af73ea_5.route e = .yes :=
  completed_iff check_403083af73ea_5 e
example : tests check_403083af73ea_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第五条（节选）　省、马鞍山市和含山县人民政府文物行政部门对凌家滩遗址的保护实施监督管理。
指定主体实际经办的核对
-/
def check_a3468dc7078a_5 : Rule :=
  ⟨"省、马鞍山市和含山县人民政府文物行政部门", "省、马鞍山市和含山县人民政府文物行政部门", "对凌家滩遗址的保护实施监督管理", .routine⟩
theorem rule_a3468dc7078a_5 (e : Evidence) :
    completed check_a3468dc7078a_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3468dc7078a_5.scope = .yes ∧
    e.identity check_a3468dc7078a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3468dc7078a_5.office check_a3468dc7078a_5.task = .yes ∧
    e.recorded check_a3468dc7078a_5.office check_a3468dc7078a_5.task = .yes ∧ routeCheck check_a3468dc7078a_5.route e = .yes :=
  completed_iff check_a3468dc7078a_5 e
example : tests check_a3468dc7078a_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第三条（节选）　司法鉴定机构和司法鉴定人实行登记管理，由省人民政府司法行政部门审核登记。
指定主体实际经办的核对
-/
def check_f750bbe7913a_3 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人实行登记管理，由", "省人民政府司法行政部门", "审核登记", .routine⟩
theorem rule_f750bbe7913a_3 (e : Evidence) :
    completed check_f750bbe7913a_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_f750bbe7913a_3.scope = .yes ∧
    e.identity check_f750bbe7913a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f750bbe7913a_3.office check_f750bbe7913a_3.task = .yes ∧
    e.recorded check_f750bbe7913a_3.office check_f750bbe7913a_3.task = .yes ∧ routeCheck check_f750bbe7913a_3.route e = .yes :=
  completed_iff check_f750bbe7913a_3 e
example : tests check_f750bbe7913a_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第三条（节选）　常务委员会依照《中华人民共和国各级人民代表大会常务委员会监督法》规定的途径，每年选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对有关法律、法规或者相关法律制度实施情况组织执法检查。
指定主体实际经办的核对
-/
def check_f14b4dd1680f_3 : Rule :=
  ⟨"常务委员会", "常务委员会", "依照《中华人民共和国各级人民代表大会常务委员会监督法》规定的途径，每年选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对有关法律、法规或者相关法律制度实施情况组织执法检查", .routine⟩
theorem rule_f14b4dd1680f_3 (e : Evidence) :
    completed check_f14b4dd1680f_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_f14b4dd1680f_3.scope = .yes ∧
    e.identity check_f14b4dd1680f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f14b4dd1680f_3.office check_f14b4dd1680f_3.task = .yes ∧
    e.recorded check_f14b4dd1680f_3.office check_f14b4dd1680f_3.task = .yes ∧ routeCheck check_f14b4dd1680f_3.route e = .yes :=
  completed_iff check_f14b4dd1680f_3 e
example : tests check_f14b4dd1680f_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第五十三条（节选）　对本条例规定的撤职案所涉及的内容进行调查期间，被提出撤职的人员是否暂停执行职务，由常务委员会决定。
指定主体作出决定的核对
-/
def check_4c700194e7f5_53 : Rule :=
  ⟨"对本条例规定的撤职案所涉及的内容进行调查期间，被提出撤职的人员是否暂停执行职务，由", "常务委员会", "决定", .decision⟩
theorem rule_4c700194e7f5_53 (e : Evidence) :
    completed check_4c700194e7f5_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_4c700194e7f5_53.scope = .yes ∧
    e.identity check_4c700194e7f5_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4c700194e7f5_53.office check_4c700194e7f5_53.task = .yes ∧
    e.recorded check_4c700194e7f5_53.office check_4c700194e7f5_53.task = .yes ∧ routeCheck check_4c700194e7f5_53.route e = .yes :=
  completed_iff check_4c700194e7f5_53 e
example : tests check_4c700194e7f5_53 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第三条（节选）　各级人民代表大会常务委员会依法开展备案审查工作，坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
指定主体实际经办的核对
-/
def check_b59bc37483d7_3 : Rule :=
  ⟨"各级人民代表大会常务委员会", "各级人民代表大会常务委员会", "依法开展备案审查工作，坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一", .routine⟩
theorem rule_b59bc37483d7_3 (e : Evidence) :
    completed check_b59bc37483d7_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_b59bc37483d7_3.scope = .yes ∧
    e.identity check_b59bc37483d7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b59bc37483d7_3.office check_b59bc37483d7_3.task = .yes ∧
    e.recorded check_b59bc37483d7_3.office check_b59bc37483d7_3.task = .yes ∧ routeCheck check_b59bc37483d7_3.route e = .yes :=
  completed_iff check_b59bc37483d7_3 e
example : tests check_b59bc37483d7_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第八条（节选）　省、设区的市的人民代表大会常务委员会主持本级人民代表大会代表的选举，指导本行政区域内县级以下人民代表大会代表的选举工作。
指定主体实际经办的核对
-/
def check_8238333422ae_8 : Rule :=
  ⟨"省、设区的市的人民代表大会常务委员会", "省、设区的市的人民代表大会常务委员会", "主持本级人民代表大会代表的选举，指导本行政区域内县级以下人民代表大会代表的选举工作", .routine⟩
theorem rule_8238333422ae_8 (e : Evidence) :
    completed check_8238333422ae_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_8238333422ae_8.scope = .yes ∧
    e.identity check_8238333422ae_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8238333422ae_8.office check_8238333422ae_8.task = .yes ∧
    e.recorded check_8238333422ae_8.office check_8238333422ae_8.task = .yes ∧ routeCheck check_8238333422ae_8.route e = .yes :=
  completed_iff check_8238333422ae_8 e
example : tests check_8238333422ae_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三十六条（节选）　处理机关对各方提供的证据应进行分析、调查，并注意收集其他证据。
指定主体实际经办的核对
-/
def check_a790cf29f769_36 : Rule :=
  ⟨"处理机关", "处理机关", "对各方提供的证据应进行分析、调查，并注意收集其他证据", .routine⟩
theorem rule_a790cf29f769_36 (e : Evidence) :
    completed check_a790cf29f769_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_a790cf29f769_36.scope = .yes ∧
    e.identity check_a790cf29f769_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a790cf29f769_36.office check_a790cf29f769_36.task = .yes ∧
    e.recorded check_a790cf29f769_36.office check_a790cf29f769_36.task = .yes ∧ routeCheck check_a790cf29f769_36.route e = .yes :=
  completed_iff check_a790cf29f769_36 e
example : tests check_a790cf29f769_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第五条（节选）　省地方金融监督管理部门负责全省地方金融组织及其相关金融活动的监督管理，组织、协调、指导金融风险防范与处置以及非法金融活动防范与处置，推动地方金融发展。
指定主体实际经办的核对
-/
def check_1397b993d278_5 : Rule :=
  ⟨"省地方金融监督管理部门", "省地方金融监督管理部门", "负责全省地方金融组织及其相关金融活动的监督管理，组织、协调、指导金融风险防范与处置以及非法金融活动防范与处置，推动地方金融发展", .routine⟩
theorem rule_1397b993d278_5 (e : Evidence) :
    completed check_1397b993d278_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1397b993d278_5.scope = .yes ∧
    e.identity check_1397b993d278_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1397b993d278_5.office check_1397b993d278_5.task = .yes ∧
    e.recorded check_1397b993d278_5.office check_1397b993d278_5.task = .yes ∧ routeCheck check_1397b993d278_5.route e = .yes :=
  completed_iff check_1397b993d278_5 e
example : tests check_1397b993d278_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第十七条（节选）　设区的市、县（市、区）人民政府依法指导设立农村土地承包仲裁机构，建立完善化解纠纷机制，及时化解农村土地承包经营纠纷。
指定主体实际经办的核对
-/
def check_45e59abc919f_17 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "设区的市、县（市、区）人民政府", "依法指导设立农村土地承包仲裁机构，建立完善化解纠纷机制，及时化解农村土地承包经营纠纷", .routine⟩
theorem rule_45e59abc919f_17 (e : Evidence) :
    completed check_45e59abc919f_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_45e59abc919f_17.scope = .yes ∧
    e.identity check_45e59abc919f_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_45e59abc919f_17.office check_45e59abc919f_17.task = .yes ∧
    e.recorded check_45e59abc919f_17.office check_45e59abc919f_17.task = .yes ∧ routeCheck check_45e59abc919f_17.route e = .yes :=
  completed_iff check_45e59abc919f_17 e
example : tests check_45e59abc919f_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第四十三条（节选）　县、乡（镇）和辖区内有农村土地的街道办事处设立农村土地承包仲裁委员会。
指定主体实际经办的核对
-/
def check_f13257741bc5_43 : Rule :=
  ⟨"县、乡（镇）和辖区内有农村土地的街道办事处", "县、乡（镇）和辖区内有农村土地的街道办事处", "设立农村土地承包仲裁委员会", .routine⟩
theorem rule_f13257741bc5_43 (e : Evidence) :
    completed check_f13257741bc5_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_f13257741bc5_43.scope = .yes ∧
    e.identity check_f13257741bc5_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f13257741bc5_43.office check_f13257741bc5_43.task = .yes ∧
    e.recorded check_f13257741bc5_43.office check_f13257741bc5_43.task = .yes ∧ routeCheck check_f13257741bc5_43.route e = .yes :=
  completed_iff check_f13257741bc5_43 e
example : tests check_f13257741bc5_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第七条（节选）　各级人民政府对本行政区域固体废物污染环境防治负责。
指定主体实际经办的核对
-/
def check_0f9032ecef29_7 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对本行政区域固体废物污染环境防治负责", .routine⟩
theorem rule_0f9032ecef29_7 (e : Evidence) :
    completed check_0f9032ecef29_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_0f9032ecef29_7.scope = .yes ∧
    e.identity check_0f9032ecef29_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0f9032ecef29_7.office check_0f9032ecef29_7.task = .yes ∧
    e.recorded check_0f9032ecef29_7.office check_0f9032ecef29_7.task = .yes ∧ routeCheck check_0f9032ecef29_7.route e = .yes :=
  completed_iff check_0f9032ecef29_7 e
example : tests check_0f9032ecef29_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十六条（节选）　省人民政府语言文字工作部门管理全省普通话水平测试工作，组织具有普通话水平测试能力的机构进行普通话水平测试，颁发普通话水平测试等级证书。
指定主体实际经办的核对
-/
def check_b5b9dd7015e2_16 : Rule :=
  ⟨"省人民政府语言文字工作部门", "省人民政府语言文字工作部门", "管理全省普通话水平测试工作，组织具有普通话水平测试能力的机构进行普通话水平测试，颁发普通话水平测试等级证书", .routine⟩
theorem rule_b5b9dd7015e2_16 (e : Evidence) :
    completed check_b5b9dd7015e2_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_b5b9dd7015e2_16.scope = .yes ∧
    e.identity check_b5b9dd7015e2_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b5b9dd7015e2_16.office check_b5b9dd7015e2_16.task = .yes ∧
    e.recorded check_b5b9dd7015e2_16.office check_b5b9dd7015e2_16.task = .yes ∧ routeCheck check_b5b9dd7015e2_16.route e = .yes :=
  completed_iff check_b5b9dd7015e2_16 e
example : tests check_b5b9dd7015e2_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二条（节选）　不设区的市、市辖区的人民政府或其派出机关对居民委员会的工作给予指导、支持和帮助，居民委员会协助不设区的市、市辖区的人民政府或其派出机关开展工作。
指定主体实际经办的核对
-/
def check_207c37535c43_2 : Rule :=
  ⟨"不设区的市、市辖区的人民政府或其派出机关", "不设区的市、市辖区的人民政府或其派出机关", "对居民委员会的工作给予指导、支持和帮助，居民委员会协助不设区的市、市辖区的人民政府或其派出机关开展工作", .routine⟩
theorem rule_207c37535c43_2 (e : Evidence) :
    completed check_207c37535c43_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_207c37535c43_2.scope = .yes ∧
    e.identity check_207c37535c43_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_207c37535c43_2.office check_207c37535c43_2.task = .yes ∧
    e.recorded check_207c37535c43_2.office check_207c37535c43_2.task = .yes ∧ routeCheck check_207c37535c43_2.route e = .yes :=
  completed_iff check_207c37535c43_2 e
example : tests check_207c37535c43_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第十五条（节选）　董事会、监事会中的职工代表由公司工会委员会提名，经职工代表大会或职工大会选举产生。
指定主体实际经办的核对
-/
def check_62a0a78be093_15 : Rule :=
  ⟨"董事会、监事会中的职工代表由", "公司工会委员会", "提名，经职工代表大会或职工大会选举产生", .routine⟩
theorem rule_62a0a78be093_15 (e : Evidence) :
    completed check_62a0a78be093_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_62a0a78be093_15.scope = .yes ∧
    e.identity check_62a0a78be093_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_62a0a78be093_15.office check_62a0a78be093_15.task = .yes ∧
    e.recorded check_62a0a78be093_15.office check_62a0a78be093_15.task = .yes ∧ routeCheck check_62a0a78be093_15.route e = .yes :=
  completed_iff check_62a0a78be093_15 e
example : tests check_62a0a78be093_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二十三条（节选）　教师的定期健康检查，由教育、财政、卫生行政部门组织实施。
指定主体实际经办的核对
-/
def check_1c27c6e89571_23 : Rule :=
  ⟨"教师的定期健康检查，由", "教育、财政、卫生行政部门", "组织实施", .routine⟩
theorem rule_1c27c6e89571_23 (e : Evidence) :
    completed check_1c27c6e89571_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_1c27c6e89571_23.scope = .yes ∧
    e.identity check_1c27c6e89571_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1c27c6e89571_23.office check_1c27c6e89571_23.task = .yes ∧
    e.recorded check_1c27c6e89571_23.office check_1c27c6e89571_23.task = .yes ∧ routeCheck check_1c27c6e89571_23.route e = .yes :=
  completed_iff check_1c27c6e89571_23 e
example : tests check_1c27c6e89571_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第二十五条（节选）　支持金融机构在依法合规的前提下，开发和提供适合民营经济特点和需求的金融产品，扩大无还本续贷实施范围，提高对民营经济组织中长期贷款比重，合理提高信用贷款比重，推广主动授信、随借随还贷款等业务模式，满足民营经济组织合理贷款需求。
指定主体实际经办的核对
-/
def check_3156a40e9e32_25 : Rule :=
  ⟨"支持金融机构", "支持金融机构", "在依法合规的前提下，开发和提供适合民营经济特点和需求的金融产品，扩大无还本续贷实施范围，提高对民营经济组织中长期贷款比重，合理提高信用贷款比重，推广主动授信、随借随还贷款等业务模式，满足民营经济组织合理贷款需求", .routine⟩
theorem rule_3156a40e9e32_25 (e : Evidence) :
    completed check_3156a40e9e32_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_3156a40e9e32_25.scope = .yes ∧
    e.identity check_3156a40e9e32_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3156a40e9e32_25.office check_3156a40e9e32_25.task = .yes ∧
    e.recorded check_3156a40e9e32_25.office check_3156a40e9e32_25.task = .yes ∧ routeCheck check_3156a40e9e32_25.route e = .yes :=
  completed_iff check_3156a40e9e32_25 e
example : tests check_3156a40e9e32_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第四条（节选）　各级渔业行政主管部门主管本行政区域内的渔业工作。
指定主体实际经办的核对
-/
def check_8d566647e2ed_4 : Rule :=
  ⟨"各级渔业行政主管部门", "各级渔业行政主管部门", "主管本行政区域内的渔业工作", .routine⟩
theorem rule_8d566647e2ed_4 (e : Evidence) :
    completed check_8d566647e2ed_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d566647e2ed_4.scope = .yes ∧
    e.identity check_8d566647e2ed_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d566647e2ed_4.office check_8d566647e2ed_4.task = .yes ∧
    e.recorded check_8d566647e2ed_4.office check_8d566647e2ed_4.task = .yes ∧ routeCheck check_8d566647e2ed_4.route e = .yes :=
  completed_iff check_8d566647e2ed_4 e
example : tests check_8d566647e2ed_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第六条（节选）　各级人民政府对矿山安全科学技术研究工作在经济政策、技术政策上给予支持。
指定主体实际经办的核对
-/
def check_f641ea2e23fc_6 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对矿山安全科学技术研究工作在经济政策、技术政策上给予支持", .routine⟩
theorem rule_f641ea2e23fc_6 (e : Evidence) :
    completed check_f641ea2e23fc_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f641ea2e23fc_6.scope = .yes ∧
    e.identity check_f641ea2e23fc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f641ea2e23fc_6.office check_f641ea2e23fc_6.task = .yes ∧
    e.recorded check_f641ea2e23fc_6.office check_f641ea2e23fc_6.task = .yes ∧ routeCheck check_f641ea2e23fc_6.route e = .yes :=
  completed_iff check_f641ea2e23fc_6 e
example : tests check_f641ea2e23fc_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三十二条（节选）　上级矿山安全监督机构对下级矿山安全监督机构实行业务指导和监督。
指定主体实际经办的核对
-/
def check_f641ea2e23fc_32 : Rule :=
  ⟨"上级矿山安全监督机构", "上级矿山安全监督机构", "对下级矿山安全监督机构实行业务指导和监督", .routine⟩
theorem rule_f641ea2e23fc_32 (e : Evidence) :
    completed check_f641ea2e23fc_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_f641ea2e23fc_32.scope = .yes ∧
    e.identity check_f641ea2e23fc_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f641ea2e23fc_32.office check_f641ea2e23fc_32.task = .yes ∧
    e.recorded check_f641ea2e23fc_32.office check_f641ea2e23fc_32.task = .yes ∧ routeCheck check_f641ea2e23fc_32.route e = .yes :=
  completed_iff check_f641ea2e23fc_32 e
example : tests check_f641ea2e23fc_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三十三条（节选）　矿山安全监督员由省劳动行政主管部门统一任命并发给《矿山安全监督员证》和监督标志。
指定主体实际经办的核对
-/
def check_f641ea2e23fc_33 : Rule :=
  ⟨"矿山安全监督员由", "省劳动行政主管部门", "统一任命并发给《矿山安全监督员证》和监督标志", .routine⟩
theorem rule_f641ea2e23fc_33 (e : Evidence) :
    completed check_f641ea2e23fc_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_f641ea2e23fc_33.scope = .yes ∧
    e.identity check_f641ea2e23fc_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f641ea2e23fc_33.office check_f641ea2e23fc_33.task = .yes ∧
    e.recorded check_f641ea2e23fc_33.office check_f641ea2e23fc_33.task = .yes ∧ routeCheck check_f641ea2e23fc_33.route e = .yes :=
  completed_iff check_f641ea2e23fc_33 e
example : tests check_f641ea2e23fc_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第十条（节选）　审计机关对本级预算执行情况和其他财政收支情况进行审计监督，并向本级人民政府和上一级审计机关报告审计结果。
指定主体实际经办的核对
-/
def check_21f3867fc71d_10 : Rule :=
  ⟨"审计机关", "审计机关", "对本级预算执行情况和其他财政收支情况进行审计监督，并向本级人民政府和上一级审计机关报告审计结果", .routine⟩
theorem rule_21f3867fc71d_10 (e : Evidence) :
    completed check_21f3867fc71d_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_21f3867fc71d_10.scope = .yes ∧
    e.identity check_21f3867fc71d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_21f3867fc71d_10.office check_21f3867fc71d_10.task = .yes ∧
    e.recorded check_21f3867fc71d_10.office check_21f3867fc71d_10.task = .yes ∧ routeCheck check_21f3867fc71d_10.route e = .yes :=
  completed_iff check_21f3867fc71d_10 e
example : tests check_21f3867fc71d_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第十四条（节选）　审计机关对下级人民政府预算的执行情况和决算，以及其他财政收支情况，进行审计监督。
指定主体实际经办的核对
-/
def check_21f3867fc71d_14 : Rule :=
  ⟨"审计机关", "审计机关", "对下级人民政府预算的执行情况和决算，以及其他财政收支情况，进行审计监督", .routine⟩
theorem rule_21f3867fc71d_14 (e : Evidence) :
    completed check_21f3867fc71d_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_21f3867fc71d_14.scope = .yes ∧
    e.identity check_21f3867fc71d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_21f3867fc71d_14.office check_21f3867fc71d_14.task = .yes ∧
    e.recorded check_21f3867fc71d_14.office check_21f3867fc71d_14.task = .yes ∧ routeCheck check_21f3867fc71d_14.route e = .yes :=
  completed_iff check_21f3867fc71d_14 e
example : tests check_21f3867fc71d_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第三十四条（节选）　退回人员返回原征集地后，由原征集地人民政府按照有关规定纳入社会保障体系，享受相应待遇。
指定主体实际经办的核对
-/
def check_57076d6f3e8a_34 : Rule :=
  ⟨"退回人员返回原征集地后，由", "原征集地人民政府", "按照有关规定纳入社会保障体系，享受相应待遇", .routine⟩
theorem rule_57076d6f3e8a_34 (e : Evidence) :
    completed check_57076d6f3e8a_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_57076d6f3e8a_34.scope = .yes ∧
    e.identity check_57076d6f3e8a_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_57076d6f3e8a_34.office check_57076d6f3e8a_34.task = .yes ∧
    e.recorded check_57076d6f3e8a_34.office check_57076d6f3e8a_34.task = .yes ∧ routeCheck check_57076d6f3e8a_34.route e = .yes :=
  completed_iff check_57076d6f3e8a_34 e
example : tests check_57076d6f3e8a_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第三十一条（节选）　鼓励和支持林业生产经营者建立联户合作防治、组内或者村内统一防治的防治联合体，开展群防群治。
指定主体实际经办的核对
-/
def check_60c97001bf12_31 : Rule :=
  ⟨"鼓励和支持林业生产经营者", "鼓励和支持林业生产经营者", "建立联户合作防治、组内或者村内统一防治的防治联合体，开展群防群治", .routine⟩
theorem rule_60c97001bf12_31 (e : Evidence) :
    completed check_60c97001bf12_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_60c97001bf12_31.scope = .yes ∧
    e.identity check_60c97001bf12_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_60c97001bf12_31.office check_60c97001bf12_31.task = .yes ∧
    e.recorded check_60c97001bf12_31.office check_60c97001bf12_31.task = .yes ∧ routeCheck check_60c97001bf12_31.route e = .yes :=
  completed_iff check_60c97001bf12_31 e
example : tests check_60c97001bf12_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第二十四条（节选）　农村集体经济组织统一经营的林权流转收益归集体所有，纳入农村集体财务管理。
指定主体实际经办的核对
-/
def check_bad1e7055965_24 : Rule :=
  ⟨"农村集体经济组织", "农村集体经济组织", "统一经营的林权流转收益归集体所有，纳入农村集体财务管理", .routine⟩
theorem rule_bad1e7055965_24 (e : Evidence) :
    completed check_bad1e7055965_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_bad1e7055965_24.scope = .yes ∧
    e.identity check_bad1e7055965_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bad1e7055965_24.office check_bad1e7055965_24.task = .yes ∧
    e.recorded check_bad1e7055965_24.office check_bad1e7055965_24.task = .yes ∧ routeCheck check_bad1e7055965_24.route e = .yes :=
  completed_iff check_bad1e7055965_24 e
example : tests check_bad1e7055965_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第四十五条（节选）　非通航的水库、湖泊、风景名胜区水域、自然保护区水域、城市园林水域等的水上交通安全，由其经营管理单位负责，相关行业主管部门做好监督管理工作。
指定主体实际经办的核对
-/
def check_43af8a84b3e8_45 : Rule :=
  ⟨"非通航的水库、湖泊、风景名胜区水域、自然保护区水域、城市园林水域等的水上交通安全，由", "其经营管理单位", "负责，相关行业主管部门做好监督管理工作", .routine⟩
theorem rule_43af8a84b3e8_45 (e : Evidence) :
    completed check_43af8a84b3e8_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_43af8a84b3e8_45.scope = .yes ∧
    e.identity check_43af8a84b3e8_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43af8a84b3e8_45.office check_43af8a84b3e8_45.task = .yes ∧
    e.recorded check_43af8a84b3e8_45.office check_43af8a84b3e8_45.task = .yes ∧ routeCheck check_43af8a84b3e8_45.route e = .yes :=
  completed_iff check_43af8a84b3e8_45 e
example : tests check_43af8a84b3e8_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第二十五条（节选）　司法机关依法履行知识产权司法保护职责，建立健全知识产权司法保护协作机制，加强知识产权司法保护案例指导。
指定主体实际经办的核对
-/
def check_ba9d82092c0d_25 : Rule :=
  ⟨"司法机关", "司法机关", "依法履行知识产权司法保护职责，建立健全知识产权司法保护协作机制，加强知识产权司法保护案例指导", .routine⟩
theorem rule_ba9d82092c0d_25 (e : Evidence) :
    completed check_ba9d82092c0d_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_ba9d82092c0d_25.scope = .yes ∧
    e.identity check_ba9d82092c0d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ba9d82092c0d_25.office check_ba9d82092c0d_25.task = .yes ∧
    e.recorded check_ba9d82092c0d_25.office check_ba9d82092c0d_25.task = .yes ∧ routeCheck check_ba9d82092c0d_25.route e = .yes :=
  completed_iff check_ba9d82092c0d_25 e
example : tests check_ba9d82092c0d_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第四条（节选）　联席会议负责统筹、指导、协调、推动红色资源保护和传承工作，研究决定重大事项。
指定主体实际经办的核对
-/
def check_e62c607305a7_4 : Rule :=
  ⟨"联席会议", "联席会议", "负责统筹、指导、协调、推动红色资源保护和传承工作，研究决定重大事项", .routine⟩
theorem rule_e62c607305a7_4 (e : Evidence) :
    completed check_e62c607305a7_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_e62c607305a7_4.scope = .yes ∧
    e.identity check_e62c607305a7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e62c607305a7_4.office check_e62c607305a7_4.task = .yes ∧
    e.recorded check_e62c607305a7_4.office check_e62c607305a7_4.task = .yes ∧ routeCheck check_e62c607305a7_4.route e = .yes :=
  completed_iff check_e62c607305a7_4 e
example : tests check_e62c607305a7_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第十二条（节选）　各级计量行政部门监督管理本地区的计量检定工作。
指定主体实际经办的核对
-/
def check_e8ba5ef856ed_12 : Rule :=
  ⟨"各级计量行政部门", "各级计量行政部门", "监督管理本地区的计量检定工作", .routine⟩
theorem rule_e8ba5ef856ed_12 (e : Evidence) :
    completed check_e8ba5ef856ed_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_e8ba5ef856ed_12.scope = .yes ∧
    e.identity check_e8ba5ef856ed_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e8ba5ef856ed_12.office check_e8ba5ef856ed_12.task = .yes ∧
    e.recorded check_e8ba5ef856ed_12.office check_e8ba5ef856ed_12.task = .yes ∧ routeCheck check_e8ba5ef856ed_12.route e = .yes :=
  completed_iff check_e8ba5ef856ed_12 e
example : tests check_e8ba5ef856ed_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第九条（节选）　省人民政府财政部门依法对会计师事务所和资产评估机构的设立及执业情况进行监督。
指定主体实际经办的核对
-/
def check_76ddd516d4d6_9 : Rule :=
  ⟨"省人民政府财政部门", "省人民政府财政部门", "依法对会计师事务所和资产评估机构的设立及执业情况进行监督", .routine⟩
theorem rule_76ddd516d4d6_9 (e : Evidence) :
    completed check_76ddd516d4d6_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_76ddd516d4d6_9.scope = .yes ∧
    e.identity check_76ddd516d4d6_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_76ddd516d4d6_9.office check_76ddd516d4d6_9.task = .yes ∧
    e.recorded check_76ddd516d4d6_9.office check_76ddd516d4d6_9.task = .yes ∧ routeCheck check_76ddd516d4d6_9.route e = .yes :=
  completed_iff check_76ddd516d4d6_9 e
example : tests check_76ddd516d4d6_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第五十二条（节选）　教学车辆的统一标识由机动车驾驶员培训经营者按照规定的样式自行制作、使用和管理。
指定主体实际经办的核对
-/
def check_36842c2a0965_52 : Rule :=
  ⟨"教学车辆的统一标识由", "机动车驾驶员培训经营者", "按照规定的样式自行制作、使用和管理", .routine⟩
theorem rule_36842c2a0965_52 (e : Evidence) :
    completed check_36842c2a0965_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_36842c2a0965_52.scope = .yes ∧
    e.identity check_36842c2a0965_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_36842c2a0965_52.office check_36842c2a0965_52.task = .yes ∧
    e.recorded check_36842c2a0965_52.office check_36842c2a0965_52.task = .yes ∧ routeCheck check_36842c2a0965_52.route e = .yes :=
  completed_iff check_36842c2a0965_52 e
example : tests check_36842c2a0965_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二十八条（节选）　非税收入票据是执收单位依法征收非税收入时向缴款义务人开具的法定凭证。
指定主体实际经办的核对
-/
def check_375558b297a5_28 : Rule :=
  ⟨"非税收入票据是执收单位", "非税收入票据是执收单位", "依法征收非税收入时向缴款义务人开具的法定凭证", .routine⟩
theorem rule_375558b297a5_28 (e : Evidence) :
    completed check_375558b297a5_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_375558b297a5_28.scope = .yes ∧
    e.identity check_375558b297a5_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_375558b297a5_28.office check_375558b297a5_28.task = .yes ∧
    e.recorded check_375558b297a5_28.office check_375558b297a5_28.task = .yes ∧ routeCheck check_375558b297a5_28.route e = .yes :=
  completed_iff check_375558b297a5_28 e
example : tests check_375558b297a5_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第四条（节选）　跨行政区域的饮用水水源环境保护，由共同的上一级人民政府环境保护主管部门实施统一监督管理。
指定主体实际经办的核对
-/
def check_18b619e11c8a_4 : Rule :=
  ⟨"跨行政区域的饮用水水源环境保护，由", "共同的上一级人民政府环境保护主管部门", "实施统一监督管理", .routine⟩
theorem rule_18b619e11c8a_4 (e : Evidence) :
    completed check_18b619e11c8a_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_18b619e11c8a_4.scope = .yes ∧
    e.identity check_18b619e11c8a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_18b619e11c8a_4.office check_18b619e11c8a_4.task = .yes ∧
    e.recorded check_18b619e11c8a_4.office check_18b619e11c8a_4.task = .yes ∧ routeCheck check_18b619e11c8a_4.route e = .yes :=
  completed_iff check_18b619e11c8a_4 e
example : tests check_18b619e11c8a_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

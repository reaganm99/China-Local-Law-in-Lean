import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四条（节选）　常务委员会审议议案和报告、决定问题和事项，实行民主集中制原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_f49b044c4245_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案和报告、决定问题和事项，实行民主集中制原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_f49b044c4245_4 (e : Evidence) :
    completed check_f49b044c4245_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f49b044c4245_4.scope = .yes ∧
    e.identity check_f49b044c4245_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f49b044c4245_4.office check_f49b044c4245_4.task = .yes ∧
    e.recorded check_f49b044c4245_4.office check_f49b044c4245_4.task = .yes ∧ routeCheck check_f49b044c4245_4.route e = .yes :=
  completed_iff check_f49b044c4245_4 e
example : tests check_f49b044c4245_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第六条（节选）　常务委员会会议召开的日期和会议日程，由主任会议决定。
指定主体作出决定的核对
-/
def check_f49b044c4245_6 : Rule :=
  ⟨"常务委员会会议召开的日期和会议日程，由", "主任会议", "决定", .decision⟩
theorem rule_f49b044c4245_6 (e : Evidence) :
    completed check_f49b044c4245_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f49b044c4245_6.scope = .yes ∧
    e.identity check_f49b044c4245_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f49b044c4245_6.office check_f49b044c4245_6.task = .yes ∧
    e.recorded check_f49b044c4245_6.office check_f49b044c4245_6.task = .yes ∧ routeCheck check_f49b044c4245_6.route e = .yes :=
  completed_iff check_f49b044c4245_6 e
example : tests check_f49b044c4245_6 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第十条（节选）　常务委员会会议议程草案由主任会议提请常务委员会全体会议通过。
指定主体实际经办的核对
-/
def check_f49b044c4245_10 : Rule :=
  ⟨"常务委员会会议议程草案由", "主任会议", "提请常务委员会全体会议通过", .routine⟩
theorem rule_f49b044c4245_10 (e : Evidence) :
    completed check_f49b044c4245_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_f49b044c4245_10.scope = .yes ∧
    e.identity check_f49b044c4245_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f49b044c4245_10.office check_f49b044c4245_10.task = .yes ∧
    e.recorded check_f49b044c4245_10.office check_f49b044c4245_10.task = .yes ∧ routeCheck check_f49b044c4245_10.route e = .yes :=
  completed_iff check_f49b044c4245_10 e
example : tests check_f49b044c4245_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十二条（节选）　博河流域河道管理范围内的护堤护岸林木，由博河流域管理机构组织营造和管理。
指定主体实际经办的核对
-/
def check_eb6ce32262eb_32 : Rule :=
  ⟨"博河流域河道管理范围内的护堤护岸林木，由", "博河流域管理机构", "组织营造和管理", .routine⟩
theorem rule_eb6ce32262eb_32 (e : Evidence) :
    completed check_eb6ce32262eb_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb6ce32262eb_32.scope = .yes ∧
    e.identity check_eb6ce32262eb_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb6ce32262eb_32.office check_eb6ce32262eb_32.task = .yes ∧
    e.recorded check_eb6ce32262eb_32.office check_eb6ce32262eb_32.task = .yes ∧ routeCheck check_eb6ce32262eb_32.route e = .yes :=
  completed_iff check_eb6ce32262eb_32 e
example : tests check_eb6ce32262eb_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第六条（节选）　自治州、县（市）人民政府文体广旅主管部门负责本行政区域内康养旅游工作的指导、协调、服务和监督管理。
指定主体实际经办的核对
-/
def check_326fc78b2464_6 : Rule :=
  ⟨"自治州、县（市）人民政府文体广旅主管部门", "自治州、县（市）人民政府文体广旅主管部门", "负责本行政区域内康养旅游工作的指导、协调、服务和监督管理", .routine⟩
theorem rule_326fc78b2464_6 (e : Evidence) :
    completed check_326fc78b2464_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_326fc78b2464_6.scope = .yes ∧
    e.identity check_326fc78b2464_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_326fc78b2464_6.office check_326fc78b2464_6.task = .yes ∧
    e.recorded check_326fc78b2464_6.office check_326fc78b2464_6.task = .yes ∧ routeCheck check_326fc78b2464_6.route e = .yes :=
  completed_iff check_326fc78b2464_6 e
example : tests check_326fc78b2464_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二十条（节选）　自治州、县（市）人民政府建立健全促进康养旅游发展财政投入保障机制，将康养旅游发展资金列入本级财政预算，用于促进康养旅游的基础设施建设和旅游公共服务、旅游形象推广等。
指定主体实际经办的核对
-/
def check_326fc78b2464_20 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "建立健全促进康养旅游发展财政投入保障机制，将康养旅游发展资金列入本级财政预算，用于促进康养旅游的基础设施建设和旅游公共服务、旅游形象推广等", .routine⟩
theorem rule_326fc78b2464_20 (e : Evidence) :
    completed check_326fc78b2464_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_326fc78b2464_20.scope = .yes ∧
    e.identity check_326fc78b2464_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_326fc78b2464_20.office check_326fc78b2464_20.task = .yes ∧
    e.recorded check_326fc78b2464_20.office check_326fc78b2464_20.task = .yes ∧ routeCheck check_326fc78b2464_20.route e = .yes :=
  completed_iff check_326fc78b2464_20 e
example : tests check_326fc78b2464_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第二十八条（节选）　自治州和有关县（市）人民政府农业农村主管部门和市场监督管理等部门负责精河枸杞质量安全的监督管理工作。
指定主体实际经办的核对
-/
def check_f9c3cbbd5bd4_28 : Rule :=
  ⟨"自治州和有关县（市）人民政府农业农村主管部门和市场监督管理等部门", "自治州和有关县（市）人民政府农业农村主管部门和市场监督管理等部门", "负责精河枸杞质量安全的监督管理工作", .routine⟩
theorem rule_f9c3cbbd5bd4_28 (e : Evidence) :
    completed check_f9c3cbbd5bd4_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9c3cbbd5bd4_28.scope = .yes ∧
    e.identity check_f9c3cbbd5bd4_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9c3cbbd5bd4_28.office check_f9c3cbbd5bd4_28.task = .yes ∧
    e.recorded check_f9c3cbbd5bd4_28.office check_f9c3cbbd5bd4_28.task = .yes ∧ routeCheck check_f9c3cbbd5bd4_28.route e = .yes :=
  completed_iff check_f9c3cbbd5bd4_28 e
example : tests check_f9c3cbbd5bd4_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第五条（节选）　自治州、博乐市人民政府文物行政部门按照职责对古城遗址的保护实施监督管理，指导依法设立的古城遗址保护管理机构开展工作。
指定主体实际经办的核对
-/
def check_3c7bcf4807aa_5 : Rule :=
  ⟨"自治州、博乐市人民政府文物行政部门", "自治州、博乐市人民政府文物行政部门", "按照职责对古城遗址的保护实施监督管理，指导依法设立的古城遗址保护管理机构开展工作", .routine⟩
theorem rule_3c7bcf4807aa_5 (e : Evidence) :
    completed check_3c7bcf4807aa_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c7bcf4807aa_5.scope = .yes ∧
    e.identity check_3c7bcf4807aa_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c7bcf4807aa_5.office check_3c7bcf4807aa_5.task = .yes ∧
    e.recorded check_3c7bcf4807aa_5.office check_3c7bcf4807aa_5.task = .yes ∧ routeCheck check_3c7bcf4807aa_5.route e = .yes :=
  completed_iff check_3c7bcf4807aa_5 e
example : tests check_3c7bcf4807aa_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第十一条（节选）　自治州、博乐市人民政府及其有关部门对在古城遗址保护工作中做出显著成绩的机关、组织和个人，按照国家和自治区有关规定给予表彰奖励。
指定主体实际经办的核对
-/
def check_3c7bcf4807aa_11 : Rule :=
  ⟨"自治州、博乐市人民政府及其有关部门", "自治州、博乐市人民政府及其有关部门", "对在古城遗址保护工作中做出显著成绩的机关、组织和个人，按照国家和自治区有关规定给予表彰奖励", .routine⟩
theorem rule_3c7bcf4807aa_11 (e : Evidence) :
    completed check_3c7bcf4807aa_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c7bcf4807aa_11.scope = .yes ∧
    e.identity check_3c7bcf4807aa_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c7bcf4807aa_11.office check_3c7bcf4807aa_11.task = .yes ∧
    e.recorded check_3c7bcf4807aa_11.office check_3c7bcf4807aa_11.task = .yes ∧ routeCheck check_3c7bcf4807aa_11.route e = .yes :=
  completed_iff check_3c7bcf4807aa_11 e
example : tests check_3c7bcf4807aa_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第十三条（节选）　博乐市人民政府按照已公布的古城遗址四至范围设立保护标志和界桩。
指定主体实际经办的核对
-/
def check_3c7bcf4807aa_13 : Rule :=
  ⟨"博乐市人民政府", "博乐市人民政府", "按照已公布的古城遗址四至范围设立保护标志和界桩", .routine⟩
theorem rule_3c7bcf4807aa_13 (e : Evidence) :
    completed check_3c7bcf4807aa_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c7bcf4807aa_13.scope = .yes ∧
    e.identity check_3c7bcf4807aa_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c7bcf4807aa_13.office check_3c7bcf4807aa_13.task = .yes ∧
    e.recorded check_3c7bcf4807aa_13.office check_3c7bcf4807aa_13.task = .yes ∧ routeCheck check_3c7bcf4807aa_13.route e = .yes :=
  completed_iff check_3c7bcf4807aa_13 e
example : tests check_3c7bcf4807aa_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十条（节选）　阿拉山口市人民政府对建设项目产业政策、规划选址、环境、安全、用地标准等方面进行审查，实现绿色、循环、低碳发展。
指定主体实际经办的核对
-/
def check_f42c88df1007_10 : Rule :=
  ⟨"阿拉山口市人民政府", "阿拉山口市人民政府", "对建设项目产业政策、规划选址、环境、安全、用地标准等方面进行审查，实现绿色、循环、低碳发展", .routine⟩
theorem rule_f42c88df1007_10 (e : Evidence) :
    completed check_f42c88df1007_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_f42c88df1007_10.scope = .yes ∧
    e.identity check_f42c88df1007_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f42c88df1007_10.office check_f42c88df1007_10.task = .yes ∧
    e.recorded check_f42c88df1007_10.office check_f42c88df1007_10.task = .yes ∧ routeCheck check_f42c88df1007_10.route e = .yes :=
  completed_iff check_f42c88df1007_10 e
example : tests check_f42c88df1007_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第十五条（节选）　鼓励国内出口企业、跨境电商企业在综保区建设前置仓、边境仓、备货退货仓等，开展跨境电子商务跨区域合作。
指定主体实际经办的核对
-/
def check_f42c88df1007_15 : Rule :=
  ⟨"鼓励国内出口企业、跨境电商企业", "鼓励国内出口企业、跨境电商企业", "在综保区建设前置仓、边境仓、备货退货仓等，开展跨境电子商务跨区域合作", .routine⟩
theorem rule_f42c88df1007_15 (e : Evidence) :
    completed check_f42c88df1007_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_f42c88df1007_15.scope = .yes ∧
    e.identity check_f42c88df1007_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f42c88df1007_15.office check_f42c88df1007_15.task = .yes ∧
    e.recorded check_f42c88df1007_15.office check_f42c88df1007_15.task = .yes ∧ routeCheck check_f42c88df1007_15.route e = .yes :=
  completed_iff check_f42c88df1007_15 e
example : tests check_f42c88df1007_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二十条（节选）　鼓励银行、保险等金融机构依法开发与综保区经济相关的金融产品，加强综保区跨境结算、投融资及风险管理服务等综合金融服务，为有需要的企业提供金融政策咨询和业务指导。
指定主体实际经办的核对
-/
def check_f42c88df1007_20 : Rule :=
  ⟨"鼓励银行、保险等金融机构", "鼓励银行、保险等金融机构", "依法开发与综保区经济相关的金融产品，加强综保区跨境结算、投融资及风险管理服务等综合金融服务，为有需要的企业提供金融政策咨询和业务指导", .routine⟩
theorem rule_f42c88df1007_20 (e : Evidence) :
    completed check_f42c88df1007_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_f42c88df1007_20.scope = .yes ∧
    e.identity check_f42c88df1007_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f42c88df1007_20.office check_f42c88df1007_20.task = .yes ∧
    e.recorded check_f42c88df1007_20.office check_f42c88df1007_20.task = .yes ∧ routeCheck check_f42c88df1007_20.route e = .yes :=
  completed_iff check_f42c88df1007_20 e
example : tests check_f42c88df1007_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

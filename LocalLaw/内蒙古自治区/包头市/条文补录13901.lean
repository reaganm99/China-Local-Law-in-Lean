import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第七条（节选）　各部门各单位开展继续教育活动，要做到有计划、有组织、有考核，要注重实效。
指定主体实际经办的核对
-/
def check_5b2e5c24f544_7 : Rule :=
  ⟨"各部门各单位", "各部门各单位", "开展继续教育活动，要做到有计划、有组织、有考核，要注重实效", .routine⟩
theorem rule_5b2e5c24f544_7 (e : Evidence) :
    completed check_5b2e5c24f544_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b2e5c24f544_7.scope = .yes ∧
    e.identity check_5b2e5c24f544_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b2e5c24f544_7.office check_5b2e5c24f544_7.task = .yes ∧
    e.recorded check_5b2e5c24f544_7.office check_5b2e5c24f544_7.task = .yes ∧ routeCheck check_5b2e5c24f544_7.route e = .yes :=
  completed_iff check_5b2e5c24f544_7 e
example : tests check_5b2e5c24f544_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第十五条（节选）　各级人民政府对认真执行本条例并做出突出成绩的部门、单位，给予表彰和奖励。
指定主体实际经办的核对
-/
def check_5b2e5c24f544_15 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对认真执行本条例并做出突出成绩的部门、单位，给予表彰和奖励", .routine⟩
theorem rule_5b2e5c24f544_15 (e : Evidence) :
    completed check_5b2e5c24f544_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b2e5c24f544_15.scope = .yes ∧
    e.identity check_5b2e5c24f544_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b2e5c24f544_15.office check_5b2e5c24f544_15.task = .yes ∧
    e.recorded check_5b2e5c24f544_15.office check_5b2e5c24f544_15.task = .yes ∧ routeCheck check_5b2e5c24f544_15.route e = .yes :=
  completed_iff check_5b2e5c24f544_15 e
example : tests check_5b2e5c24f544_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第五条（节选）　包头稀土高新技术产业开发区管理机构按照市人民政府的规定负责所辖区域内的地名管理工作。
指定主体实际经办的核对
-/
def check_be39493878b4_5 : Rule :=
  ⟨"包头稀土高新技术产业开发区管理机构", "包头稀土高新技术产业开发区管理机构", "按照市人民政府的规定负责所辖区域内的地名管理工作", .routine⟩
theorem rule_be39493878b4_5 (e : Evidence) :
    completed check_be39493878b4_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_be39493878b4_5.scope = .yes ∧
    e.identity check_be39493878b4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be39493878b4_5.office check_be39493878b4_5.task = .yes ∧
    e.recorded check_be39493878b4_5.office check_be39493878b4_5.task = .yes ∧ routeCheck check_be39493878b4_5.route e = .yes :=
  completed_iff check_be39493878b4_5 e
example : tests check_be39493878b4_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第九条（节选）　苏木乡镇人民政府按照规定权限负责本行政区域内的相关规划工作。
指定主体实际经办的核对
-/
def check_4bcc27febdad_9 : Rule :=
  ⟨"苏木乡镇人民政府", "苏木乡镇人民政府", "按照规定权限负责本行政区域内的相关规划工作", .routine⟩
theorem rule_4bcc27febdad_9 (e : Evidence) :
    completed check_4bcc27febdad_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_4bcc27febdad_9.scope = .yes ∧
    e.identity check_4bcc27febdad_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4bcc27febdad_9.office check_4bcc27febdad_9.task = .yes ∧
    e.recorded check_4bcc27febdad_9.office check_4bcc27febdad_9.task = .yes ∧ routeCheck check_4bcc27febdad_9.route e = .yes :=
  completed_iff check_4bcc27febdad_9 e
example : tests check_4bcc27febdad_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第四十四条（节选）　对流浪乞讨或者身份不明，暂时查找不到父母或者其他监护人的未成年人，由民政部门依法进行临时监护。
指定主体实际经办的核对
-/
def check_99d6c6655cee_44 : Rule :=
  ⟨"对流浪乞讨或者身份不明，暂时查找不到父母或者其他监护人的未成年人，由", "民政部门", "依法进行临时监护", .routine⟩
theorem rule_99d6c6655cee_44 (e : Evidence) :
    completed check_99d6c6655cee_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_99d6c6655cee_44.scope = .yes ∧
    e.identity check_99d6c6655cee_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_99d6c6655cee_44.office check_99d6c6655cee_44.task = .yes ∧
    e.recorded check_99d6c6655cee_44.office check_99d6c6655cee_44.task = .yes ∧ routeCheck check_99d6c6655cee_44.route e = .yes :=
  completed_iff check_99d6c6655cee_44 e
example : tests check_99d6c6655cee_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第五条（节选）　包头稀土高新技术产业开发区管理机构根据市人民政府规定，负责所辖区域内的气象灾害防御工作。
指定主体实际经办的核对
-/
def check_fbcaefad7311_5 : Rule :=
  ⟨"包头稀土高新技术产业开发区管理机构", "包头稀土高新技术产业开发区管理机构", "根据市人民政府规定，负责所辖区域内的气象灾害防御工作", .routine⟩
theorem rule_fbcaefad7311_5 (e : Evidence) :
    completed check_fbcaefad7311_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_fbcaefad7311_5.scope = .yes ∧
    e.identity check_fbcaefad7311_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fbcaefad7311_5.office check_fbcaefad7311_5.task = .yes ∧
    e.recorded check_fbcaefad7311_5.office check_fbcaefad7311_5.task = .yes ∧ routeCheck check_fbcaefad7311_5.route e = .yes :=
  completed_iff check_fbcaefad7311_5 e
example : tests check_fbcaefad7311_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第二十二条（节选）　燃气价格的确定和调整，由燃气主管部门提出，按照管理权限报价格主管部门审核批准后实施。
指定主体实际经办的核对
-/
def check_7ab5320e6888_22 : Rule :=
  ⟨"燃气价格的确定和调整，由", "燃气主管部门", "提出，按照管理权限报价格主管部门审核批准后实施", .routine⟩
theorem rule_7ab5320e6888_22 (e : Evidence) :
    completed check_7ab5320e6888_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_7ab5320e6888_22.scope = .yes ∧
    e.identity check_7ab5320e6888_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7ab5320e6888_22.office check_7ab5320e6888_22.task = .yes ∧
    e.recorded check_7ab5320e6888_22.office check_7ab5320e6888_22.task = .yes ∧ routeCheck check_7ab5320e6888_22.route e = .yes :=
  completed_iff check_7ab5320e6888_22 e
example : tests check_7ab5320e6888_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第十九条（节选）　开发区土地规划建设管理部门依法对房地产进行管理，负责开发区内各类建设工程的设计审批、开发审批、安全管理和工程验收，并核发有关证书。
指定主体实际经办的核对
-/
def check_5fef78e1f209_19 : Rule :=
  ⟨"开发区土地规划建设管理部门", "开发区土地规划建设管理部门", "依法对房地产进行管理，负责开发区内各类建设工程的设计审批、开发审批、安全管理和工程验收，并核发有关证书", .routine⟩
theorem rule_5fef78e1f209_19 (e : Evidence) :
    completed check_5fef78e1f209_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fef78e1f209_19.scope = .yes ∧
    e.identity check_5fef78e1f209_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fef78e1f209_19.office check_5fef78e1f209_19.task = .yes ∧
    e.recorded check_5fef78e1f209_19.office check_5fef78e1f209_19.task = .yes ∧ routeCheck check_5fef78e1f209_19.route e = .yes :=
  completed_iff check_5fef78e1f209_19 e
example : tests check_5fef78e1f209_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十三条（节选）　开发区内的企业依法同与之建立劳动关系的劳动者签订书面劳动合同，并经开发区人事劳动部门鉴证。
指定主体实际经办的核对
-/
def check_5fef78e1f209_23 : Rule :=
  ⟨"开发区内的企业", "开发区内的企业", "依法同与之建立劳动关系的劳动者签订书面劳动合同，并经开发区人事劳动部门鉴证", .routine⟩
theorem rule_5fef78e1f209_23 (e : Evidence) :
    completed check_5fef78e1f209_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fef78e1f209_23.scope = .yes ∧
    e.identity check_5fef78e1f209_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fef78e1f209_23.office check_5fef78e1f209_23.task = .yes ∧
    e.recorded check_5fef78e1f209_23.office check_5fef78e1f209_23.task = .yes ∧ routeCheck check_5fef78e1f209_23.route e = .yes :=
  completed_iff check_5fef78e1f209_23 e
example : tests check_5fef78e1f209_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

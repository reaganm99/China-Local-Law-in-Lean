import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第十九条（节选）　市人民代表大会专门委员会按照职责对市人民政府、市监察委员会、市中级人民法院、市人民检察院和有关部门、组织承办的代表建议进行督促、检查，并向市人民代表大会常务委员会主任会议报告督促检查情况。
指定主体实际经办的核对
-/
def check_03b132b1d4ce_19 : Rule :=
  ⟨"市人民代表大会专门委员会", "市人民代表大会专门委员会", "按照职责对市人民政府、市监察委员会、市中级人民法院、市人民检察院和有关部门、组织承办的代表建议进行督促、检查，并向市人民代表大会常务委员会主任会议报告督促检查情况", .routine⟩
theorem rule_03b132b1d4ce_19 (e : Evidence) :
    completed check_03b132b1d4ce_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_03b132b1d4ce_19.scope = .yes ∧
    e.identity check_03b132b1d4ce_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03b132b1d4ce_19.office check_03b132b1d4ce_19.task = .yes ∧
    e.recorded check_03b132b1d4ce_19.office check_03b132b1d4ce_19.task = .yes ∧ routeCheck check_03b132b1d4ce_19.route e = .yes :=
  completed_iff check_03b132b1d4ce_19 e
example : tests check_03b132b1d4ce_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第六条（节选）　本规定由市、区、县人民政府负责组织实施。
指定主体实际经办的核对
-/
def check_cb2b2b2597cb_6 : Rule :=
  ⟨"本规定由", "市、区、县人民政府", "负责组织实施", .routine⟩
theorem rule_cb2b2b2597cb_6 (e : Evidence) :
    completed check_cb2b2b2597cb_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_cb2b2b2597cb_6.scope = .yes ∧
    e.identity check_cb2b2b2597cb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cb2b2b2597cb_6.office check_cb2b2b2597cb_6.task = .yes ∧
    e.recorded check_cb2b2b2597cb_6.office check_cb2b2b2597cb_6.task = .yes ∧ routeCheck check_cb2b2b2597cb_6.route e = .yes :=
  completed_iff check_cb2b2b2597cb_6 e
example : tests check_cb2b2b2597cb_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第三条（节选）　市、区（县）精神文明建设指导委员会统一领导本区域公共文明行为建设工作，构建社会积极参与、各方协同配合的工作机制，保障全市文明工作持续、有效开展。
指定主体实际经办的核对
-/
def check_e38a1a1b5c30_3 : Rule :=
  ⟨"市、区（县）精神文明建设指导委员会", "市、区（县）精神文明建设指导委员会", "统一领导本区域公共文明行为建设工作，构建社会积极参与、各方协同配合的工作机制，保障全市文明工作持续、有效开展", .routine⟩
theorem rule_e38a1a1b5c30_3 (e : Evidence) :
    completed check_e38a1a1b5c30_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_e38a1a1b5c30_3.scope = .yes ∧
    e.identity check_e38a1a1b5c30_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e38a1a1b5c30_3.office check_e38a1a1b5c30_3.task = .yes ∧
    e.recorded check_e38a1a1b5c30_3.office check_e38a1a1b5c30_3.task = .yes ∧ routeCheck check_e38a1a1b5c30_3.route e = .yes :=
  completed_iff check_e38a1a1b5c30_3 e
example : tests check_e38a1a1b5c30_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第六条（节选）　民政部门负责指导养老服务机构、儿童福利机构、残疾人养护机构的突发公共卫生事件预防与处置工作，指导开展慈善捐赠、志愿服务相关活动。
指定主体实际经办的核对
-/
def check_69ddfbab9c65_6 : Rule :=
  ⟨"民政部门", "民政部门", "负责指导养老服务机构、儿童福利机构、残疾人养护机构的突发公共卫生事件预防与处置工作，指导开展慈善捐赠、志愿服务相关活动", .routine⟩
theorem rule_69ddfbab9c65_6 (e : Evidence) :
    completed check_69ddfbab9c65_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_69ddfbab9c65_6.scope = .yes ∧
    e.identity check_69ddfbab9c65_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_69ddfbab9c65_6.office check_69ddfbab9c65_6.task = .yes ∧
    e.recorded check_69ddfbab9c65_6.office check_69ddfbab9c65_6.task = .yes ∧ routeCheck check_69ddfbab9c65_6.route e = .yes :=
  completed_iff check_69ddfbab9c65_6 e
example : tests check_69ddfbab9c65_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第九条（节选）　高新区的企业依法自主经营，投资者的知识产权及其他合法权益受法律保护。
指定主体实际经办的核对
-/
def check_e0ec2a3c178f_9 : Rule :=
  ⟨"高新区的企业", "高新区的企业", "依法自主经营，投资者的知识产权及其他合法权益受法律保护", .routine⟩
theorem rule_e0ec2a3c178f_9 (e : Evidence) :
    completed check_e0ec2a3c178f_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_e0ec2a3c178f_9.scope = .yes ∧
    e.identity check_e0ec2a3c178f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e0ec2a3c178f_9.office check_e0ec2a3c178f_9.task = .yes ∧
    e.recorded check_e0ec2a3c178f_9.office check_e0ec2a3c178f_9.task = .yes ∧ routeCheck check_e0ec2a3c178f_9.route e = .yes :=
  completed_iff check_e0ec2a3c178f_9 e
example : tests check_e0ec2a3c178f_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

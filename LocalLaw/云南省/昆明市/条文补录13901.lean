import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第四条（节选）　市、县（市、区）人民政府负责组织本条例的实施。
指定主体实际经办的核对
-/
def check_2bcc2f292a39_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "负责组织本条例的实施", .routine⟩
theorem rule_2bcc2f292a39_4 (e : Evidence) :
    completed check_2bcc2f292a39_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_2bcc2f292a39_4.scope = .yes ∧
    e.identity check_2bcc2f292a39_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2bcc2f292a39_4.office check_2bcc2f292a39_4.task = .yes ∧
    e.recorded check_2bcc2f292a39_4.office check_2bcc2f292a39_4.task = .yes ∧ routeCheck check_2bcc2f292a39_4.route e = .yes :=
  completed_iff check_2bcc2f292a39_4 e
example : tests check_2bcc2f292a39_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第二十六条（节选）　公共汽车客运经营者承担社会福利和完成政府指令性任务所增加的支出，由同级财政定期进行专项补偿。
指定主体实际经办的核对
-/
def check_d63762267307_26 : Rule :=
  ⟨"公共汽车客运经营者承担社会福利和完成政府指令性任务所增加的支出，由", "同级财政", "定期进行专项补偿", .routine⟩
theorem rule_d63762267307_26 (e : Evidence) :
    completed check_d63762267307_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_d63762267307_26.scope = .yes ∧
    e.identity check_d63762267307_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d63762267307_26.office check_d63762267307_26.task = .yes ∧
    e.recorded check_d63762267307_26.office check_d63762267307_26.task = .yes ∧ routeCheck check_d63762267307_26.route e = .yes :=
  completed_iff check_d63762267307_26 e
example : tests check_d63762267307_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第四十条（节选）　工作经费由同级财政予以保障。
指定主体实际经办的核对
-/
def check_d63762267307_40 : Rule :=
  ⟨"工作经费由", "同级财政", "予以保障", .routine⟩
theorem rule_d63762267307_40 (e : Evidence) :
    completed check_d63762267307_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_d63762267307_40.scope = .yes ∧
    e.identity check_d63762267307_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d63762267307_40.office check_d63762267307_40.task = .yes ∧
    e.recorded check_d63762267307_40.office check_d63762267307_40.task = .yes ∧ routeCheck check_d63762267307_40.route e = .yes :=
  completed_iff check_d63762267307_40 e
example : tests check_d63762267307_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第七条（节选）　城乡规划委员会对城乡规划重大事项进行审议。
指定主体实际经办的核对
-/
def check_56aa018d56cd_7 : Rule :=
  ⟨"城乡规划委员会", "城乡规划委员会", "对城乡规划重大事项进行审议", .routine⟩
theorem rule_56aa018d56cd_7 (e : Evidence) :
    completed check_56aa018d56cd_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_56aa018d56cd_7.scope = .yes ∧
    e.identity check_56aa018d56cd_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56aa018d56cd_7.office check_56aa018d56cd_7.task = .yes ∧
    e.recorded check_56aa018d56cd_7.office check_56aa018d56cd_7.task = .yes ∧ routeCheck check_56aa018d56cd_7.route e = .yes :=
  completed_iff check_56aa018d56cd_7 e
example : tests check_56aa018d56cd_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第六十三条（节选）　城管综合执法部门下达停止建设或者限期拆除的决定后，当事人拒不执行的，由县（市、区）人民政府责成有关部门或者乡、镇人民政府依法采取查封施工现场、强制拆除等措施。
指定主体实际经办的核对
-/
def check_56aa018d56cd_63 : Rule :=
  ⟨"城管综合执法部门下达停止建设或者限期拆除的决定后，当事人拒不执行的，由", "县（市、区）人民政府责成有关部门或者乡、镇人民政府", "依法采取查封施工现场、强制拆除等措施", .routine⟩
theorem rule_56aa018d56cd_63 (e : Evidence) :
    completed check_56aa018d56cd_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_56aa018d56cd_63.scope = .yes ∧
    e.identity check_56aa018d56cd_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56aa018d56cd_63.office check_56aa018d56cd_63.task = .yes ∧
    e.recorded check_56aa018d56cd_63.office check_56aa018d56cd_63.task = .yes ∧ routeCheck check_56aa018d56cd_63.route e = .yes :=
  completed_iff check_56aa018d56cd_63 e
example : tests check_56aa018d56cd_63 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第六条（节选）　街道办事处对区域内的城市市容和环境卫生工作进行管理、协调、监督和检查，督促单位和个人共同维护市容和环境卫生。
指定主体实际经办的核对
-/
def check_b2c1eed80d09_6 : Rule :=
  ⟨"街道办事处", "街道办事处", "对区域内的城市市容和环境卫生工作进行管理、协调、监督和检查，督促单位和个人共同维护市容和环境卫生", .routine⟩
theorem rule_b2c1eed80d09_6 (e : Evidence) :
    completed check_b2c1eed80d09_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b2c1eed80d09_6.scope = .yes ∧
    e.identity check_b2c1eed80d09_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b2c1eed80d09_6.office check_b2c1eed80d09_6.task = .yes ∧
    e.recorded check_b2c1eed80d09_6.office check_b2c1eed80d09_6.task = .yes ∧ routeCheck check_b2c1eed80d09_6.route e = .yes :=
  completed_iff check_b2c1eed80d09_6 e
example : tests check_b2c1eed80d09_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第二十八条（节选）　城市道路、居住区、公共场所、集贸市场、临街店（铺）和各类商场，由管理部门或者责任单位设置垃圾容器，每日清除废弃物并保持整洁。
指定主体实际经办的核对
-/
def check_b2c1eed80d09_28 : Rule :=
  ⟨"城市道路、居住区、公共场所、集贸市场、临街店（铺）和各类商场，由", "管理部门或者责任单位", "设置垃圾容器，每日清除废弃物并保持整洁", .routine⟩
theorem rule_b2c1eed80d09_28 (e : Evidence) :
    completed check_b2c1eed80d09_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_b2c1eed80d09_28.scope = .yes ∧
    e.identity check_b2c1eed80d09_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b2c1eed80d09_28.office check_b2c1eed80d09_28.task = .yes ∧
    e.recorded check_b2c1eed80d09_28.office check_b2c1eed80d09_28.task = .yes ∧ routeCheck check_b2c1eed80d09_28.route e = .yes :=
  completed_iff check_b2c1eed80d09_28 e
example : tests check_b2c1eed80d09_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十五条（节选）　本市户外广告设施设置的安全技术标准，由市城市管理行政部门会同安全生产监督管理、质量技术监督等部门根据有关法律、法规制定。
指定主体共同办理的核对
-/
def check_9ba129a496f0_15 : Rule :=
  ⟨"本市户外广告设施设置的安全技术标准，由", "市城市管理行政部门", "会同安全生产监督管理、质量技术监督等部门根据有关法律、法规制定", .coordination⟩
theorem rule_9ba129a496f0_15 (e : Evidence) :
    completed check_9ba129a496f0_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ba129a496f0_15.scope = .yes ∧
    e.identity check_9ba129a496f0_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ba129a496f0_15.office check_9ba129a496f0_15.task = .yes ∧
    e.recorded check_9ba129a496f0_15.office check_9ba129a496f0_15.task = .yes ∧ routeCheck check_9ba129a496f0_15.route e = .yes :=
  completed_iff check_9ba129a496f0_15 e
example : tests check_9ba129a496f0_15 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第六条（节选）　城市、镇规划区为实行火化的区域，其他实行火化的区域由县级人民政府根据殡葬改革发展规划划定和调整，并按法定程序报批。
指定主体实际经办的核对
-/
def check_966939bbf22f_6 : Rule :=
  ⟨"城市、镇规划区为实行火化的区域，其他实行火化的区域由", "县级人民政府", "根据殡葬改革发展规划划定和调整，并按法定程序报批", .routine⟩
theorem rule_966939bbf22f_6 (e : Evidence) :
    completed check_966939bbf22f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_966939bbf22f_6.scope = .yes ∧
    e.identity check_966939bbf22f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_966939bbf22f_6.office check_966939bbf22f_6.task = .yes ∧
    e.recorded check_966939bbf22f_6.office check_966939bbf22f_6.task = .yes ∧ routeCheck check_966939bbf22f_6.route e = .yes :=
  completed_iff check_966939bbf22f_6 e
example : tests check_966939bbf22f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第六条（节选）　发展改革部门负责生活垃圾处理设施项目的立项工作，会同城市管理等相关部门制定生活垃圾处理的具体收费办法和标准。
指定主体实际经办的核对
-/
def check_8e05d4791ce3_6 : Rule :=
  ⟨"发展改革部门", "发展改革部门", "负责生活垃圾处理设施项目的立项工作，会同城市管理等相关部门制定生活垃圾处理的具体收费办法和标准", .routine⟩
theorem rule_8e05d4791ce3_6 (e : Evidence) :
    completed check_8e05d4791ce3_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e05d4791ce3_6.scope = .yes ∧
    e.identity check_8e05d4791ce3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e05d4791ce3_6.office check_8e05d4791ce3_6.task = .yes ∧
    e.recorded check_8e05d4791ce3_6.office check_8e05d4791ce3_6.task = .yes ∧ routeCheck check_8e05d4791ce3_6.route e = .yes :=
  completed_iff check_8e05d4791ce3_6 e
example : tests check_8e05d4791ce3_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二十条（节选）　高新区的企业依法享有自主经营权，投资者的知识产权及其他合法权益受法律保护。
指定主体实际经办的核对
-/
def check_6603e1f86389_20 : Rule :=
  ⟨"高新区的企业", "高新区的企业", "依法享有自主经营权，投资者的知识产权及其他合法权益受法律保护", .routine⟩
theorem rule_6603e1f86389_20 (e : Evidence) :
    completed check_6603e1f86389_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_6603e1f86389_20.scope = .yes ∧
    e.identity check_6603e1f86389_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6603e1f86389_20.office check_6603e1f86389_20.task = .yes ∧
    e.recorded check_6603e1f86389_20.office check_6603e1f86389_20.task = .yes ∧ routeCheck check_6603e1f86389_20.route e = .yes :=
  completed_iff check_6603e1f86389_20 e
example : tests check_6603e1f86389_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

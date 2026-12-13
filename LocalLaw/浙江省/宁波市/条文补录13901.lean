import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第十七条（节选）　开发区内的企业依法自主经营，自行确定生产经营计划，筹措、运用资金，采购生产资料和销售产品，自行确定机构设置、人员编制、工资制度、分配形式、人才培训，聘用和辞退职工。
指定主体实际经办的核对
-/
def check_aaf19dfc6b17_17 : Rule :=
  ⟨"开发区内的企业", "开发区内的企业", "依法自主经营，自行确定生产经营计划，筹措、运用资金，采购生产资料和销售产品，自行确定机构设置、人员编制、工资制度、分配形式、人才培训，聘用和辞退职工", .routine⟩
theorem rule_aaf19dfc6b17_17 (e : Evidence) :
    completed check_aaf19dfc6b17_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_aaf19dfc6b17_17.scope = .yes ∧
    e.identity check_aaf19dfc6b17_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aaf19dfc6b17_17.office check_aaf19dfc6b17_17.task = .yes ∧
    e.recorded check_aaf19dfc6b17_17.office check_aaf19dfc6b17_17.task = .yes ∧ routeCheck check_aaf19dfc6b17_17.route e = .yes :=
  completed_iff check_aaf19dfc6b17_17 e
example : tests check_aaf19dfc6b17_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第三十五条（节选）　中等职业学校财务管理应接受教育部门监督和审计部门审计。
指定主体实际经办的核对
-/
def check_a89cd1c9031c_35 : Rule :=
  ⟨"中等职业学校财务管理应接受教育部门", "中等职业学校财务管理应接受教育部门", "监督和审计部门审计", .routine⟩
theorem rule_a89cd1c9031c_35 (e : Evidence) :
    completed check_a89cd1c9031c_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_a89cd1c9031c_35.scope = .yes ∧
    e.identity check_a89cd1c9031c_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a89cd1c9031c_35.office check_a89cd1c9031c_35.task = .yes ∧
    e.recorded check_a89cd1c9031c_35.office check_a89cd1c9031c_35.task = .yes ∧ routeCheck check_a89cd1c9031c_35.route e = .yes :=
  completed_iff check_a89cd1c9031c_35 e
example : tests check_a89cd1c9031c_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第五条（节选）　市和有关区（县、市）人民政府对保护和改善余姚江水环境以及实施本条例有显著成绩的单位和个人，给予褒奖。
指定主体实际经办的核对
-/
def check_9ffaadf3ac04_5 : Rule :=
  ⟨"市和有关区（县、市）人民政府", "市和有关区（县、市）人民政府", "对保护和改善余姚江水环境以及实施本条例有显著成绩的单位和个人，给予褒奖", .routine⟩
theorem rule_9ffaadf3ac04_5 (e : Evidence) :
    completed check_9ffaadf3ac04_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9ffaadf3ac04_5.scope = .yes ∧
    e.identity check_9ffaadf3ac04_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9ffaadf3ac04_5.office check_9ffaadf3ac04_5.task = .yes ∧
    e.recorded check_9ffaadf3ac04_5.office check_9ffaadf3ac04_5.task = .yes ∧ routeCheck check_9ffaadf3ac04_5.route e = .yes :=
  completed_iff check_9ffaadf3ac04_5 e
example : tests check_9ffaadf3ac04_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第五条（节选）　自然资源和规划部门负责城市更新有关的国土空间规划、土地管理、不动产登记等工作，协同推进城市更新。
指定主体实际经办的核对
-/
def check_f29068d5e79f_5 : Rule :=
  ⟨"自然资源和规划部门", "自然资源和规划部门", "负责城市更新有关的国土空间规划、土地管理、不动产登记等工作，协同推进城市更新", .routine⟩
theorem rule_f29068d5e79f_5 (e : Evidence) :
    completed check_f29068d5e79f_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_f29068d5e79f_5.scope = .yes ∧
    e.identity check_f29068d5e79f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f29068d5e79f_5.office check_f29068d5e79f_5.task = .yes ∧
    e.recorded check_f29068d5e79f_5.office check_f29068d5e79f_5.task = .yes ∧ routeCheck check_f29068d5e79f_5.route e = .yes :=
  completed_iff check_f29068d5e79f_5 e
example : tests check_f29068d5e79f_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第四条（节选）　镇人民政府在其职责范围内负责本行政区域内城市绿化工作。
指定主体实际经办的核对
-/
def check_ff74d3ef57ae_4 : Rule :=
  ⟨"镇人民政府", "镇人民政府", "在其职责范围内负责本行政区域内城市绿化工作", .routine⟩
theorem rule_ff74d3ef57ae_4 (e : Evidence) :
    completed check_ff74d3ef57ae_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff74d3ef57ae_4.scope = .yes ∧
    e.identity check_ff74d3ef57ae_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff74d3ef57ae_4.office check_ff74d3ef57ae_4.task = .yes ∧
    e.recorded check_ff74d3ef57ae_4.office check_ff74d3ef57ae_4.task = .yes ∧ routeCheck check_ff74d3ef57ae_4.route e = .yes :=
  completed_iff check_ff74d3ef57ae_4 e
example : tests check_ff74d3ef57ae_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第六条（节选）　住房和城乡建设、交通运输、水利等有关主管部门对本行业建筑垃圾源头减量、分类处理相关活动实施监督管理。
指定主体实际经办的核对
-/
def check_4308aac2db1e_6 : Rule :=
  ⟨"住房和城乡建设、交通运输、水利等有关主管部门", "住房和城乡建设、交通运输、水利等有关主管部门", "对本行业建筑垃圾源头减量、分类处理相关活动实施监督管理", .routine⟩
theorem rule_4308aac2db1e_6 (e : Evidence) :
    completed check_4308aac2db1e_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_4308aac2db1e_6.scope = .yes ∧
    e.identity check_4308aac2db1e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4308aac2db1e_6.office check_4308aac2db1e_6.task = .yes ∧
    e.recorded check_4308aac2db1e_6.office check_4308aac2db1e_6.task = .yes ∧ routeCheck check_4308aac2db1e_6.route e = .yes :=
  completed_iff check_4308aac2db1e_6 e
example : tests check_4308aac2db1e_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第十条（节选）　本市依法保护自然人、法人和非法人组织在数据应用过程中享有的数据持有、使用、经营等与数据有关的合法权益。
指定主体实际经办的核对
-/
def check_17a0f069791d_10 : Rule :=
  ⟨"本市依法保护自然人、法人和非法人组织", "本市依法保护自然人、法人和非法人组织", "在数据应用过程中享有的数据持有、使用、经营等与数据有关的合法权益", .routine⟩
theorem rule_17a0f069791d_10 (e : Evidence) :
    completed check_17a0f069791d_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_17a0f069791d_10.scope = .yes ∧
    e.identity check_17a0f069791d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_17a0f069791d_10.office check_17a0f069791d_10.task = .yes ∧
    e.recorded check_17a0f069791d_10.office check_17a0f069791d_10.task = .yes ∧ routeCheck check_17a0f069791d_10.route e = .yes :=
  completed_iff check_17a0f069791d_10 e
example : tests check_17a0f069791d_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第九条（节选）　市气象主管机构统一组织、协调本市气候资源监测、分析和评价工作，开展气候变化趋势预测,为应对气候变化提供气象服务产品和技术指导，每年发布本市气候状况公报。
指定主体实际经办的核对
-/
def check_ef22c24a3374_9 : Rule :=
  ⟨"市气象主管机构", "市气象主管机构", "统一组织、协调本市气候资源监测、分析和评价工作，开展气候变化趋势预测,为应对气候变化提供气象服务产品和技术指导，每年发布本市气候状况公报", .routine⟩
theorem rule_ef22c24a3374_9 (e : Evidence) :
    completed check_ef22c24a3374_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef22c24a3374_9.scope = .yes ∧
    e.identity check_ef22c24a3374_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef22c24a3374_9.office check_ef22c24a3374_9.task = .yes ∧
    e.recorded check_ef22c24a3374_9.office check_ef22c24a3374_9.task = .yes ∧ routeCheck check_ef22c24a3374_9.route e = .yes :=
  completed_iff check_ef22c24a3374_9 e
example : tests check_ef22c24a3374_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第二十条（节选）　市和区县（市）人民政府在农村地区因地制宜推广户用太阳能、小型风能等技术，并对农村地区的户用太阳能、小型风能等气候资源开发利用项目提供财政支持。
指定主体实际经办的核对
-/
def check_ef22c24a3374_20 : Rule :=
  ⟨"市和区县（市）人民政府", "市和区县（市）人民政府", "在农村地区因地制宜推广户用太阳能、小型风能等技术，并对农村地区的户用太阳能、小型风能等气候资源开发利用项目提供财政支持", .routine⟩
theorem rule_ef22c24a3374_20 (e : Evidence) :
    completed check_ef22c24a3374_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef22c24a3374_20.scope = .yes ∧
    e.identity check_ef22c24a3374_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef22c24a3374_20.office check_ef22c24a3374_20.task = .yes ∧
    e.recorded check_ef22c24a3374_20.office check_ef22c24a3374_20.task = .yes ∧ routeCheck check_ef22c24a3374_20.route e = .yes :=
  completed_iff check_ef22c24a3374_20 e
example : tests check_ef22c24a3374_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第七条（节选）　委员部门分工负责的具体办法由市和县（市）、区人民政府另行制定'。
指定主体实际经办的核对
-/
def check_6189c2d16e07_7 : Rule :=
  ⟨"委员部门分工负责的具体办法由", "市和县（市）、区人民政府", "另行制定'", .routine⟩
theorem rule_6189c2d16e07_7 (e : Evidence) :
    completed check_6189c2d16e07_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_6189c2d16e07_7.scope = .yes ∧
    e.identity check_6189c2d16e07_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6189c2d16e07_7.office check_6189c2d16e07_7.task = .yes ∧
    e.recorded check_6189c2d16e07_7.office check_6189c2d16e07_7.task = .yes ∧ routeCheck check_6189c2d16e07_7.route e = .yes :=
  completed_iff check_6189c2d16e07_7 e
example : tests check_6189c2d16e07_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第四条（节选）　市和区县（市）人民政府领导本行政区域内的献血工作，保障献血工作经费，组织、协调有关部门共同做好献血工作。
指定主体实际经办的核对
-/
def check_34e2718ac47e_4 : Rule :=
  ⟨"市和区县（市）人民政府", "市和区县（市）人民政府", "领导本行政区域内的献血工作，保障献血工作经费，组织、协调有关部门共同做好献血工作", .routine⟩
theorem rule_34e2718ac47e_4 (e : Evidence) :
    completed check_34e2718ac47e_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_34e2718ac47e_4.scope = .yes ∧
    e.identity check_34e2718ac47e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34e2718ac47e_4.office check_34e2718ac47e_4.task = .yes ∧
    e.recorded check_34e2718ac47e_4.office check_34e2718ac47e_4.task = .yes ∧ routeCheck check_34e2718ac47e_4.route e = .yes :=
  completed_iff check_34e2718ac47e_4 e
example : tests check_34e2718ac47e_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第三十九条（节选）　市和县（市）区人民政府对在节能管理、节能科学技术研究和推广应用中有显著成绩以及检举严重浪费能源行为的单位和个人，给予表彰和奖励。
指定主体实际经办的核对
-/
def check_1787aa1f89ec_39 : Rule :=
  ⟨"市和县（市）区人民政府", "市和县（市）区人民政府", "对在节能管理、节能科学技术研究和推广应用中有显著成绩以及检举严重浪费能源行为的单位和个人，给予表彰和奖励", .routine⟩
theorem rule_1787aa1f89ec_39 (e : Evidence) :
    completed check_1787aa1f89ec_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_1787aa1f89ec_39.scope = .yes ∧
    e.identity check_1787aa1f89ec_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1787aa1f89ec_39.office check_1787aa1f89ec_39.task = .yes ∧
    e.recorded check_1787aa1f89ec_39.office check_1787aa1f89ec_39.task = .yes ∧ routeCheck check_1787aa1f89ec_39.route e = .yes :=
  completed_iff check_1787aa1f89ec_39 e
example : tests check_1787aa1f89ec_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第六条（节选）　商务部门依法组织编制菜市场专项规划及其实施方案，负责对菜市场专项规划及其实施方案的落实进行监督管理，并做好食用农产品流通追溯体系建设和运行管理。
指定主体实际经办的核对
-/
def check_e4bc445c2a98_6 : Rule :=
  ⟨"商务部门", "商务部门", "依法组织编制菜市场专项规划及其实施方案，负责对菜市场专项规划及其实施方案的落实进行监督管理，并做好食用农产品流通追溯体系建设和运行管理", .routine⟩
theorem rule_e4bc445c2a98_6 (e : Evidence) :
    completed check_e4bc445c2a98_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_e4bc445c2a98_6.scope = .yes ∧
    e.identity check_e4bc445c2a98_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e4bc445c2a98_6.office check_e4bc445c2a98_6.task = .yes ∧
    e.recorded check_e4bc445c2a98_6.office check_e4bc445c2a98_6.task = .yes ∧ routeCheck check_e4bc445c2a98_6.route e = .yes :=
  completed_iff check_e4bc445c2a98_6 e
example : tests check_e4bc445c2a98_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

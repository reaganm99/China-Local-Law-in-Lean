import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第十八条（节选）　市、县、区人民政府每年组织行政审批机关对行政审批事项的实施情况及存在的必要性进行评价，分别对实施的行政审批事项予以保留、调整。
指定主体实际经办的核对
-/
def check_0e9bc235eedd_18 : Rule :=
  ⟨"市、县、区人民政府每年组织行政审批机关", "市、县、区人民政府每年组织行政审批机关", "对行政审批事项的实施情况及存在的必要性进行评价，分别对实施的行政审批事项予以保留、调整", .routine⟩
theorem rule_0e9bc235eedd_18 (e : Evidence) :
    completed check_0e9bc235eedd_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_0e9bc235eedd_18.scope = .yes ∧
    e.identity check_0e9bc235eedd_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0e9bc235eedd_18.office check_0e9bc235eedd_18.task = .yes ∧
    e.recorded check_0e9bc235eedd_18.office check_0e9bc235eedd_18.task = .yes ∧ routeCheck check_0e9bc235eedd_18.route e = .yes :=
  completed_iff check_0e9bc235eedd_18 e
example : tests check_0e9bc235eedd_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三十四条（节选）　住宅小区内业主共有的道路或者其他场地停车收费标准和停放规则由业主大会决定。
指定主体作出决定的核对
-/
def check_07db8bafcc31_34 : Rule :=
  ⟨"住宅小区内业主共有的道路或者其他场地停车收费标准和停放规则由", "业主大会", "决定", .decision⟩
theorem rule_07db8bafcc31_34 (e : Evidence) :
    completed check_07db8bafcc31_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_07db8bafcc31_34.scope = .yes ∧
    e.identity check_07db8bafcc31_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07db8bafcc31_34.office check_07db8bafcc31_34.task = .yes ∧
    e.recorded check_07db8bafcc31_34.office check_07db8bafcc31_34.task = .yes ∧ routeCheck check_07db8bafcc31_34.route e = .yes :=
  completed_iff check_07db8bafcc31_34 e
example : tests check_07db8bafcc31_34 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第二条（节选）　限制养犬区的具体范围由市、县人民政府和毛集社会发展综合实验区管理委员会确定、调整，并向社会公布。
指定主体实际经办的核对
-/
def check_78121957ff9c_2 : Rule :=
  ⟨"限制养犬区的具体范围由", "市、县人民政府和毛集社会发展综合实验区管理委员会", "确定、调整，并向社会公布", .routine⟩
theorem rule_78121957ff9c_2 (e : Evidence) :
    completed check_78121957ff9c_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_78121957ff9c_2.scope = .yes ∧
    e.identity check_78121957ff9c_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78121957ff9c_2.office check_78121957ff9c_2.task = .yes ∧
    e.recorded check_78121957ff9c_2.office check_78121957ff9c_2.task = .yes ∧ routeCheck check_78121957ff9c_2.route e = .yes :=
  completed_iff check_78121957ff9c_2 e
example : tests check_78121957ff9c_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第二十二条（节选）　新建、改建、扩建的道路、桥梁、隧道、广场、住宅区等地名标志由建设单位设置后移交有关管理责任人管理。
指定主体实际经办的核对
-/
def check_d817c29c4d9b_22 : Rule :=
  ⟨"新建、改建、扩建的道路、桥梁、隧道、广场、住宅区等地名标志由", "建设单位", "设置后移交有关管理责任人管理", .routine⟩
theorem rule_d817c29c4d9b_22 (e : Evidence) :
    completed check_d817c29c4d9b_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_d817c29c4d9b_22.scope = .yes ∧
    e.identity check_d817c29c4d9b_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d817c29c4d9b_22.office check_d817c29c4d9b_22.task = .yes ∧
    e.recorded check_d817c29c4d9b_22.office check_d817c29c4d9b_22.task = .yes ∧ routeCheck check_d817c29c4d9b_22.route e = .yes :=
  completed_iff check_d817c29c4d9b_22 e
example : tests check_d817c29c4d9b_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第十六条（节选）　具体标准和规范由寿县人民政府制定，并向社会公布。
指定主体实际经办的核对
-/
def check_946d9b13395d_16 : Rule :=
  ⟨"具体标准和规范由", "寿县人民政府", "制定，并向社会公布", .routine⟩
theorem rule_946d9b13395d_16 (e : Evidence) :
    completed check_946d9b13395d_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_946d9b13395d_16.scope = .yes ∧
    e.identity check_946d9b13395d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_946d9b13395d_16.office check_946d9b13395d_16.task = .yes ∧
    e.recorded check_946d9b13395d_16.office check_946d9b13395d_16.task = .yes ∧ routeCheck check_946d9b13395d_16.route e = .yes :=
  completed_iff check_946d9b13395d_16 e
example : tests check_946d9b13395d_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第三条（节选）　本市构建政府组织实施、部门分工负责、社会积极参与的文明行为促进工作机制，保障文明行为促进工作持续、有效开展。
指定主体实际经办的核对
-/
def check_8331c10064b1_3 : Rule :=
  ⟨"本市构建政府", "本市构建政府", "组织实施、部门分工负责、社会积极参与的文明行为促进工作机制，保障文明行为促进工作持续、有效开展", .routine⟩
theorem rule_8331c10064b1_3 (e : Evidence) :
    completed check_8331c10064b1_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_8331c10064b1_3.scope = .yes ∧
    e.identity check_8331c10064b1_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8331c10064b1_3.office check_8331c10064b1_3.task = .yes ∧
    e.recorded check_8331c10064b1_3.office check_8331c10064b1_3.task = .yes ∧ routeCheck check_8331c10064b1_3.route e = .yes :=
  completed_iff check_8331c10064b1_3 e
example : tests check_8331c10064b1_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第二十七条（节选）　建立健全政府向社会力量购买法治宣传教育服务机制，鼓励采用项目化等市场运作形式开展法治宣传教育。
指定主体实际经办的核对
-/
def check_ab71613475ed_27 : Rule :=
  ⟨"建立健全政府", "建立健全政府", "向社会力量购买法治宣传教育服务机制，鼓励采用项目化等市场运作形式开展法治宣传教育", .routine⟩
theorem rule_ab71613475ed_27 (e : Evidence) :
    completed check_ab71613475ed_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_ab71613475ed_27.scope = .yes ∧
    e.identity check_ab71613475ed_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ab71613475ed_27.office check_ab71613475ed_27.task = .yes ∧
    e.recorded check_ab71613475ed_27.office check_ab71613475ed_27.task = .yes ∧ routeCheck check_ab71613475ed_27.route e = .yes :=
  completed_iff check_ab71613475ed_27 e
example : tests check_ab71613475ed_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第十六条（节选）　市人民政府对在本市发展创业的科技创新人才，给予创业启动经费、办公用房租金补贴和创业贷款贴息。
指定主体实际经办的核对
-/
def check_f6f7d46389e4_16 : Rule :=
  ⟨"市人民政府", "市人民政府", "对在本市发展创业的科技创新人才，给予创业启动经费、办公用房租金补贴和创业贷款贴息", .routine⟩
theorem rule_f6f7d46389e4_16 (e : Evidence) :
    completed check_f6f7d46389e4_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_f6f7d46389e4_16.scope = .yes ∧
    e.identity check_f6f7d46389e4_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f6f7d46389e4_16.office check_f6f7d46389e4_16.task = .yes ∧
    e.recorded check_f6f7d46389e4_16.office check_f6f7d46389e4_16.task = .yes ∧ routeCheck check_f6f7d46389e4_16.route e = .yes :=
  completed_iff check_f6f7d46389e4_16 e
example : tests check_f6f7d46389e4_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

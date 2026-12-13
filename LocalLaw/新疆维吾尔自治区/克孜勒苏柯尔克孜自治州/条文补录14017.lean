import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十二条（节选）　供热用热合同的示范文本，由县（市）人民政府住房和城乡建设主管部门会同市场监督部门监制。
指定主体共同办理的核对
-/
def check_787e04958ef7_22 : Rule :=
  ⟨"供热用热合同的示范文本，由", "县（市）人民政府住房和城乡建设主管部门", "会同市场监督部门监制", .coordination⟩
theorem rule_787e04958ef7_22 (e : Evidence) :
    completed check_787e04958ef7_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_787e04958ef7_22.scope = .yes ∧
    e.identity check_787e04958ef7_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_787e04958ef7_22.office check_787e04958ef7_22.task = .yes ∧
    e.recorded check_787e04958ef7_22.office check_787e04958ef7_22.task = .yes ∧ routeCheck check_787e04958ef7_22.route e = .yes :=
  completed_iff check_787e04958ef7_22 e
example : tests check_787e04958ef7_22 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十三条（节选）　提前供热或者延长供热产生的供热费用，由县（市）人民政府予以适当补贴。
指定主体实际经办的核对
-/
def check_787e04958ef7_23 : Rule :=
  ⟨"提前供热或者延长供热产生的供热费用，由", "县（市）人民政府", "予以适当补贴", .routine⟩
theorem rule_787e04958ef7_23 (e : Evidence) :
    completed check_787e04958ef7_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_787e04958ef7_23.scope = .yes ∧
    e.identity check_787e04958ef7_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_787e04958ef7_23.office check_787e04958ef7_23.task = .yes ∧
    e.recorded check_787e04958ef7_23.office check_787e04958ef7_23.task = .yes ∧ routeCheck check_787e04958ef7_23.route e = .yes :=
  completed_iff check_787e04958ef7_23 e
example : tests check_787e04958ef7_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第五条（节选）　州、县（市）人民政府住房和城乡建设主管部门负责公共停车场、向社会提供停车服务的专用停车场、居民住宅区内停车场管理的统筹、协调、监督、指导工作。
指定主体实际经办的核对
-/
def check_f50eb2e5cae2_5 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设主管部门", "州、县（市）人民政府住房和城乡建设主管部门", "负责公共停车场、向社会提供停车服务的专用停车场、居民住宅区内停车场管理的统筹、协调、监督、指导工作", .routine⟩
theorem rule_f50eb2e5cae2_5 (e : Evidence) :
    completed check_f50eb2e5cae2_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_f50eb2e5cae2_5.scope = .yes ∧
    e.identity check_f50eb2e5cae2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f50eb2e5cae2_5.office check_f50eb2e5cae2_5.task = .yes ∧
    e.recorded check_f50eb2e5cae2_5.office check_f50eb2e5cae2_5.task = .yes ∧ routeCheck check_f50eb2e5cae2_5.route e = .yes :=
  completed_iff check_f50eb2e5cae2_5 e
example : tests check_f50eb2e5cae2_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第四条（节选）　自治州、县（市）人民政府住房和城乡建设主管部门负责本行政区域内的燃气管理工作，会同有关部门建立智慧燃气安全管理系统和燃气经营企业行为联动监管体系，实现信用信息、监管信息数据共享和管理联动，提升燃气管理信息化水平。
指定主体实际经办的核对
-/
def check_3751c6989b44_4 : Rule :=
  ⟨"自治州、县（市）人民政府住房和城乡建设主管部门", "自治州、县（市）人民政府住房和城乡建设主管部门", "负责本行政区域内的燃气管理工作，会同有关部门建立智慧燃气安全管理系统和燃气经营企业行为联动监管体系，实现信用信息、监管信息数据共享和管理联动，提升燃气管理信息化水平", .routine⟩
theorem rule_3751c6989b44_4 (e : Evidence) :
    completed check_3751c6989b44_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_3751c6989b44_4.scope = .yes ∧
    e.identity check_3751c6989b44_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3751c6989b44_4.office check_3751c6989b44_4.task = .yes ∧
    e.recorded check_3751c6989b44_4.office check_3751c6989b44_4.task = .yes ∧ routeCheck check_3751c6989b44_4.route e = .yes :=
  completed_iff check_3751c6989b44_4 e
example : tests check_3751c6989b44_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第十七条（节选）　燃气计量装置使用到规定年限后，由燃气经营者负责更换，所需费用计入经营成本。
指定主体实际经办的核对
-/
def check_3751c6989b44_17 : Rule :=
  ⟨"燃气计量装置使用到规定年限后，由", "燃气经营者", "负责更换，所需费用计入经营成本", .routine⟩
theorem rule_3751c6989b44_17 (e : Evidence) :
    completed check_3751c6989b44_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_3751c6989b44_17.scope = .yes ∧
    e.identity check_3751c6989b44_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3751c6989b44_17.office check_3751c6989b44_17.task = .yes ∧
    e.recorded check_3751c6989b44_17.office check_3751c6989b44_17.task = .yes ∧ routeCheck check_3751c6989b44_17.route e = .yes :=
  completed_iff check_3751c6989b44_17 e
example : tests check_3751c6989b44_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第十六条（节选）　支持符合条件的绿色矿山企业在境内沪深北交易所上市以及到新三板、区域性股权市场挂牌。
指定主体实际经办的核对
-/
def check_fd538ac1607f_16 : Rule :=
  ⟨"支持符合条件的绿色矿山企业", "支持符合条件的绿色矿山企业", "在境内沪深北交易所上市以及到新三板、区域性股权市场挂牌", .routine⟩
theorem rule_fd538ac1607f_16 (e : Evidence) :
    completed check_fd538ac1607f_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_fd538ac1607f_16.scope = .yes ∧
    e.identity check_fd538ac1607f_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fd538ac1607f_16.office check_fd538ac1607f_16.task = .yes ∧
    e.recorded check_fd538ac1607f_16.office check_fd538ac1607f_16.task = .yes ∧ routeCheck check_fd538ac1607f_16.route e = .yes :=
  completed_iff check_fd538ac1607f_16 e
example : tests check_fd538ac1607f_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第六条（节选）　发展改革、财政、人民银行、审计、国有资产管理、金融监管等部门按照各自职责，做好与中小企业款项和农民工工资支付保障相关的项目审批、资金监管、审计监督、国有企业监管、金融服务等工作，配合相关部门推进防范和治理工作。
指定主体实际经办的核对
-/
def check_dc6cc4a09377_6 : Rule :=
  ⟨"发展改革、财政、人民银行、审计、国有资产管理、金融监管等部门", "发展改革、财政、人民银行、审计、国有资产管理、金融监管等部门", "按照各自职责，做好与中小企业款项和农民工工资支付保障相关的项目审批、资金监管、审计监督、国有企业监管、金融服务等工作，配合相关部门推进防范和治理工作", .routine⟩
theorem rule_dc6cc4a09377_6 (e : Evidence) :
    completed check_dc6cc4a09377_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_dc6cc4a09377_6.scope = .yes ∧
    e.identity check_dc6cc4a09377_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dc6cc4a09377_6.office check_dc6cc4a09377_6.task = .yes ∧
    e.recorded check_dc6cc4a09377_6.office check_dc6cc4a09377_6.task = .yes ∧ routeCheck check_dc6cc4a09377_6.route e = .yes :=
  completed_iff check_dc6cc4a09377_6 e
example : tests check_dc6cc4a09377_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
原文节选
第二条（节选）　生态环境部门负责本行政区域内餐饮服务业环境污染防治的统一监督管理，监测餐饮服务业油烟、噪音等污染。
指定主体实际经办的核对
-/
def check_fe5cde4812da_2 : Rule :=
  ⟨"生态环境部门", "生态环境部门", "负责本行政区域内餐饮服务业环境污染防治的统一监督管理，监测餐饮服务业油烟、噪音等污染", .routine⟩
theorem rule_fe5cde4812da_2 (e : Evidence) :
    completed check_fe5cde4812da_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_fe5cde4812da_2.scope = .yes ∧
    e.identity check_fe5cde4812da_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fe5cde4812da_2.office check_fe5cde4812da_2.task = .yes ∧
    e.recorded check_fe5cde4812da_2.office check_fe5cde4812da_2.task = .yes ∧ routeCheck check_fe5cde4812da_2.route e = .yes :=
  completed_iff check_fe5cde4812da_2 e
example : tests check_fe5cde4812da_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

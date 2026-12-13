import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第三十一条（节选）　鼓励中小企业在研发设计、生产制造、运营管理、市场开拓等环节，加强应用物联网、工业互联网、大数据、人工智能、虚拟现实（VR）、区块链等新一代信息技术，通过智能化、绿色化、信息化改造，加快技术升级、装备更新和产品迭代，改进工艺流程，提高生产效率，促进转型升级。
指定主体实际经办的核对
-/
def check_b953d58365b5_31 : Rule :=
  ⟨"鼓励中小企业", "鼓励中小企业", "在研发设计、生产制造、运营管理、市场开拓等环节，加强应用物联网、工业互联网、大数据、人工智能、虚拟现实（VR）、区块链等新一代信息技术，通过智能化、绿色化、信息化改造，加快技术升级、装备更新和产品迭代，改进工艺流程，提高生产效率，促进转型升级", .routine⟩
theorem rule_b953d58365b5_31 (e : Evidence) :
    completed check_b953d58365b5_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_b953d58365b5_31.scope = .yes ∧
    e.identity check_b953d58365b5_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b953d58365b5_31.office check_b953d58365b5_31.task = .yes ∧
    e.recorded check_b953d58365b5_31.office check_b953d58365b5_31.task = .yes ∧ routeCheck check_b953d58365b5_31.route e = .yes :=
  completed_iff check_b953d58365b5_31 e
example : tests check_b953d58365b5_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十八条（节选）　省人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员和委员的人选，由主任会议在常务委员会组成人员中提名，常务委员会任免。
指定主体实际经办的核对
-/
def check_ee171fc82013_18 : Rule :=
  ⟨"省人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员和委员的人选，由", "主任会议", "在常务委员会组成人员中提名，常务委员会任免", .routine⟩
theorem rule_ee171fc82013_18 (e : Evidence) :
    completed check_ee171fc82013_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee171fc82013_18.scope = .yes ∧
    e.identity check_ee171fc82013_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee171fc82013_18.office check_ee171fc82013_18.task = .yes ∧
    e.recorded check_ee171fc82013_18.office check_ee171fc82013_18.task = .yes ∧ routeCheck check_ee171fc82013_18.route e = .yes :=
  completed_iff check_ee171fc82013_18 e
example : tests check_ee171fc82013_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第八条（节选）　省人民政府对未达到国家和本省要求的优化营商环境目标或者在全省营商环境评价中排名靠后的设区的市、县（市、区）人民政府主要负责人实行约谈，督促其优化营商环境。
指定主体实际经办的核对
-/
def check_abfeea60a4d5_8 : Rule :=
  ⟨"省人民政府", "省人民政府", "对未达到国家和本省要求的优化营商环境目标或者在全省营商环境评价中排名靠后的设区的市、县（市、区）人民政府主要负责人实行约谈，督促其优化营商环境", .routine⟩
theorem rule_abfeea60a4d5_8 (e : Evidence) :
    completed check_abfeea60a4d5_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_abfeea60a4d5_8.scope = .yes ∧
    e.identity check_abfeea60a4d5_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_abfeea60a4d5_8.office check_abfeea60a4d5_8.task = .yes ∧
    e.recorded check_abfeea60a4d5_8.office check_abfeea60a4d5_8.task = .yes ∧ routeCheck check_abfeea60a4d5_8.route e = .yes :=
  completed_iff check_abfeea60a4d5_8 e
example : tests check_abfeea60a4d5_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第八条（节选）　协调机制在国家安全机关设立办公室，负责日常工作。
指定主体实际经办的核对
-/
def check_a2d805f53855_8 : Rule :=
  ⟨"协调机制在国家安全机关", "协调机制在国家安全机关", "设立办公室，负责日常工作", .routine⟩
theorem rule_a2d805f53855_8 (e : Evidence) :
    completed check_a2d805f53855_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2d805f53855_8.scope = .yes ∧
    e.identity check_a2d805f53855_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2d805f53855_8.office check_a2d805f53855_8.task = .yes ∧
    e.recorded check_a2d805f53855_8.office check_a2d805f53855_8.task = .yes ∧ routeCheck check_a2d805f53855_8.route e = .yes :=
  completed_iff check_a2d805f53855_8 e
example : tests check_a2d805f53855_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二十条（节选）　私营企业在信贷、土地使用、用水、用电、上市融资、进出口经营权、使用外汇、参与政府采购和招标投标、高新技术企业认定、申报政府计划项目、科技奖励、取得许可证和资质等级证书以及引进人才等方面，享有与国有企业、集体企业同等的待遇。
指定主体实际经办的核对
-/
def check_68b5880eb965_20 : Rule :=
  ⟨"私营企业", "私营企业", "在信贷、土地使用、用水、用电、上市融资、进出口经营权、使用外汇、参与政府采购和招标投标、高新技术企业认定、申报政府计划项目、科技奖励、取得许可证和资质等级证书以及引进人才等方面，享有与国有企业、集体企业同等的待遇", .routine⟩
theorem rule_68b5880eb965_20 (e : Evidence) :
    completed check_68b5880eb965_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_68b5880eb965_20.scope = .yes ∧
    e.identity check_68b5880eb965_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68b5880eb965_20.office check_68b5880eb965_20.task = .yes ∧
    e.recorded check_68b5880eb965_20.office check_68b5880eb965_20.task = .yes ∧ routeCheck check_68b5880eb965_20.route e = .yes :=
  completed_iff check_68b5880eb965_20 e
example : tests check_68b5880eb965_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第四条（节选）　本条例所指司法鉴定业务范围包括法医类鉴定、物证类鉴定、声像资料鉴定、环境损害鉴定以及由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他类鉴定事项。
指定主体实际经办的核对
-/
def check_f31bf9506cb9_4 : Rule :=
  ⟨"本条例所指司法鉴定业务范围包括法医类鉴定、物证类鉴定、声像资料鉴定、环境损害鉴定以及由", "国务院司法行政部门商最高人民法院、最高人民检察院", "确定的其他类鉴定事项", .routine⟩
theorem rule_f31bf9506cb9_4 (e : Evidence) :
    completed check_f31bf9506cb9_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f31bf9506cb9_4.scope = .yes ∧
    e.identity check_f31bf9506cb9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f31bf9506cb9_4.office check_f31bf9506cb9_4.task = .yes ∧
    e.recorded check_f31bf9506cb9_4.office check_f31bf9506cb9_4.task = .yes ∧ routeCheck check_f31bf9506cb9_4.route e = .yes :=
  completed_iff check_f31bf9506cb9_4 e
example : tests check_f31bf9506cb9_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第六条（节选）　省司法行政部门负责指导、管理和监督全省司法鉴定工作，负责本省鉴定机构和鉴定人的登记、名册编制和公告工作。
指定主体实际经办的核对
-/
def check_f31bf9506cb9_6 : Rule :=
  ⟨"省司法行政部门", "省司法行政部门", "负责指导、管理和监督全省司法鉴定工作，负责本省鉴定机构和鉴定人的登记、名册编制和公告工作", .routine⟩
theorem rule_f31bf9506cb9_6 (e : Evidence) :
    completed check_f31bf9506cb9_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f31bf9506cb9_6.scope = .yes ∧
    e.identity check_f31bf9506cb9_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f31bf9506cb9_6.office check_f31bf9506cb9_6.task = .yes ∧
    e.recorded check_f31bf9506cb9_6.office check_f31bf9506cb9_6.task = .yes ∧ routeCheck check_f31bf9506cb9_6.route e = .yes :=
  completed_iff check_f31bf9506cb9_6 e
example : tests check_f31bf9506cb9_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第三十九条（节选）　省、设区的市司法行政部门根据鉴定机构和鉴定人执业状况和实际需要，制定本行政区域司法鉴定监督检查计划，确定监督检查的重点、方式并组织实施。
指定主体实际经办的核对
-/
def check_f31bf9506cb9_39 : Rule :=
  ⟨"省、设区的市司法行政部门", "省、设区的市司法行政部门", "根据鉴定机构和鉴定人执业状况和实际需要，制定本行政区域司法鉴定监督检查计划，确定监督检查的重点、方式并组织实施", .routine⟩
theorem rule_f31bf9506cb9_39 (e : Evidence) :
    completed check_f31bf9506cb9_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_f31bf9506cb9_39.scope = .yes ∧
    e.identity check_f31bf9506cb9_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f31bf9506cb9_39.office check_f31bf9506cb9_39.task = .yes ∧
    e.recorded check_f31bf9506cb9_39.office check_f31bf9506cb9_39.task = .yes ∧ routeCheck check_f31bf9506cb9_39.route e = .yes :=
  completed_iff check_f31bf9506cb9_39 e
example : tests check_f31bf9506cb9_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十一条（节选）　台湾同胞投资企业在购买机器设备、原材料及辅料等物资以及获得土地、水、电、气、资金、技术、人力资源、数据、货物运输、广告、通信等服务方面，享受本省企业同等待遇。
指定主体实际经办的核对
-/
def check_287fae14f6aa_11 : Rule :=
  ⟨"台湾同胞投资企业", "台湾同胞投资企业", "在购买机器设备、原材料及辅料等物资以及获得土地、水、电、气、资金、技术、人力资源、数据、货物运输、广告、通信等服务方面，享受本省企业同等待遇", .routine⟩
theorem rule_287fae14f6aa_11 (e : Evidence) :
    completed check_287fae14f6aa_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_287fae14f6aa_11.scope = .yes ∧
    e.identity check_287fae14f6aa_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_287fae14f6aa_11.office check_287fae14f6aa_11.task = .yes ∧
    e.recorded check_287fae14f6aa_11.office check_287fae14f6aa_11.task = .yes ∧ routeCheck check_287fae14f6aa_11.route e = .yes :=
  completed_iff check_287fae14f6aa_11 e
example : tests check_287fae14f6aa_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第六十五条（节选）　常务委员会办事机构、工作机构和人民代表大会专门委员会按照规定的职责和程序，承担监督公开的具体工作。
指定主体实际经办的核对
-/
def check_269aa5382a83_65 : Rule :=
  ⟨"常务委员会办事机构、工作机构和人民代表大会专门委员会", "常务委员会办事机构、工作机构和人民代表大会专门委员会", "按照规定的职责和程序，承担监督公开的具体工作", .routine⟩
theorem rule_269aa5382a83_65 (e : Evidence) :
    completed check_269aa5382a83_65 e = true ↔ e.sameMatter = true ∧ e.conditions check_269aa5382a83_65.scope = .yes ∧
    e.identity check_269aa5382a83_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_269aa5382a83_65.office check_269aa5382a83_65.task = .yes ∧
    e.recorded check_269aa5382a83_65.office check_269aa5382a83_65.task = .yes ∧ routeCheck check_269aa5382a83_65.route e = .yes :=
  completed_iff check_269aa5382a83_65 e
example : tests check_269aa5382a83_65 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第十五条（节选）　省、设区的市人民政府每年组织自然资源、农业农村和统计等部门对下一级人民政府耕地保护责任目标落实情况进行考核。
指定主体实际经办的核对
-/
def check_a99591739121_15 : Rule :=
  ⟨"省、设区的市人民政府每年组织自然资源、农业农村和统计等部门", "省、设区的市人民政府每年组织自然资源、农业农村和统计等部门", "对下一级人民政府耕地保护责任目标落实情况进行考核", .routine⟩
theorem rule_a99591739121_15 (e : Evidence) :
    completed check_a99591739121_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_a99591739121_15.scope = .yes ∧
    e.identity check_a99591739121_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a99591739121_15.office check_a99591739121_15.task = .yes ∧
    e.recorded check_a99591739121_15.office check_a99591739121_15.task = .yes ∧ routeCheck check_a99591739121_15.route e = .yes :=
  completed_iff check_a99591739121_15 e
example : tests check_a99591739121_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第三十六条（节选）　被审计单位负责人对本单位提供的财务会计资料的真实性和完整性负责。
指定主体实际经办的核对
-/
def check_b27ad4300a79_36 : Rule :=
  ⟨"被审计单位负责人", "被审计单位负责人", "对本单位提供的财务会计资料的真实性和完整性负责", .routine⟩
theorem rule_b27ad4300a79_36 (e : Evidence) :
    completed check_b27ad4300a79_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_b27ad4300a79_36.scope = .yes ∧
    e.identity check_b27ad4300a79_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b27ad4300a79_36.office check_b27ad4300a79_36.task = .yes ∧
    e.recorded check_b27ad4300a79_36.office check_b27ad4300a79_36.task = .yes ∧ routeCheck check_b27ad4300a79_36.route e = .yes :=
  completed_iff check_b27ad4300a79_36 e
example : tests check_b27ad4300a79_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第六条（节选）　生产经营者根据市场供需情况，可依法自主择定市场调节价格的定价策略、作价方法和调价时机。
指定主体实际经办的核对
-/
def check_c771d5297f5d_6 : Rule :=
  ⟨"生产经营者", "生产经营者", "根据市场供需情况，可依法自主择定市场调节价格的定价策略、作价方法和调价时机", .routine⟩
theorem rule_c771d5297f5d_6 (e : Evidence) :
    completed check_c771d5297f5d_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_c771d5297f5d_6.scope = .yes ∧
    e.identity check_c771d5297f5d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c771d5297f5d_6.office check_c771d5297f5d_6.task = .yes ∧
    e.recorded check_c771d5297f5d_6.office check_c771d5297f5d_6.task = .yes ∧ routeCheck check_c771d5297f5d_6.route e = .yes :=
  completed_iff check_c771d5297f5d_6 e
example : tests check_c771d5297f5d_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第七条（节选）　征兵工作所需经费，由各级人民政府纳入本级预算，及时拨付，并随着当地经济发展逐步增加。
指定主体实际经办的核对
-/
def check_b1f4b07838ae_7 : Rule :=
  ⟨"征兵工作所需经费，由", "各级人民政府", "纳入本级预算，及时拨付，并随着当地经济发展逐步增加", .routine⟩
theorem rule_b1f4b07838ae_7 (e : Evidence) :
    completed check_b1f4b07838ae_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_b1f4b07838ae_7.scope = .yes ∧
    e.identity check_b1f4b07838ae_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b1f4b07838ae_7.office check_b1f4b07838ae_7.task = .yes ∧
    e.recorded check_b1f4b07838ae_7.office check_b1f4b07838ae_7.task = .yes ∧ routeCheck check_b1f4b07838ae_7.route e = .yes :=
  completed_iff check_b1f4b07838ae_7 e
example : tests check_b1f4b07838ae_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第三十一条（节选）　政府非税收入票据是执收单位依法执收政府非税收入时向缴款人开具的收款凭证。
指定主体实际经办的核对
-/
def check_1034aad14dff_31 : Rule :=
  ⟨"政府非税收入票据是执收单位", "政府非税收入票据是执收单位", "依法执收政府非税收入时向缴款人开具的收款凭证", .routine⟩
theorem rule_1034aad14dff_31 (e : Evidence) :
    completed check_1034aad14dff_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_1034aad14dff_31.scope = .yes ∧
    e.identity check_1034aad14dff_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1034aad14dff_31.office check_1034aad14dff_31.task = .yes ∧
    e.recorded check_1034aad14dff_31.office check_1034aad14dff_31.task = .yes ∧ routeCheck check_1034aad14dff_31.route e = .yes :=
  completed_iff check_1034aad14dff_31 e
example : tests check_1034aad14dff_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第二十八条（节选）　集中安排残疾人就业的用人单位依法享受税收优惠，并在生产、经营、技术、资金、物资、场地等方面享受扶持。
指定主体实际经办的核对
-/
def check_2d81521eaaf1_28 : Rule :=
  ⟨"集中安排残疾人就业的用人单位", "集中安排残疾人就业的用人单位", "依法享受税收优惠，并在生产、经营、技术、资金、物资、场地等方面享受扶持", .routine⟩
theorem rule_2d81521eaaf1_28 (e : Evidence) :
    completed check_2d81521eaaf1_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d81521eaaf1_28.scope = .yes ∧
    e.identity check_2d81521eaaf1_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d81521eaaf1_28.office check_2d81521eaaf1_28.task = .yes ∧
    e.recorded check_2d81521eaaf1_28.office check_2d81521eaaf1_28.task = .yes ∧ routeCheck check_2d81521eaaf1_28.route e = .yes :=
  completed_iff check_2d81521eaaf1_28 e
example : tests check_2d81521eaaf1_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第六条（节选）　工会、共青团、妇联等群团组织根据章程，引导、组织有关群体积极参与献血工作。
指定主体实际经办的核对
-/
def check_4cf6228e3d8f_6 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", "工会、共青团、妇联等群团组织", "根据章程，引导、组织有关群体积极参与献血工作", .routine⟩
theorem rule_4cf6228e3d8f_6 (e : Evidence) :
    completed check_4cf6228e3d8f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_4cf6228e3d8f_6.scope = .yes ∧
    e.identity check_4cf6228e3d8f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4cf6228e3d8f_6.office check_4cf6228e3d8f_6.task = .yes ∧
    e.recorded check_4cf6228e3d8f_6.office check_4cf6228e3d8f_6.task = .yes ∧ routeCheck check_4cf6228e3d8f_6.route e = .yes :=
  completed_iff check_4cf6228e3d8f_6 e
example : tests check_4cf6228e3d8f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第五十五条（节选）　穿越市区的铁路机车、航空器以及在城区江（河）段夜航的产生噪声污染的船舶，由铁路、民航、海事部门按照各自职责实施监督管理。
指定主体实际经办的核对
-/
def check_d9d8aef24565_55 : Rule :=
  ⟨"穿越市区的铁路机车、航空器以及在城区江（河）段夜航的产生噪声污染的船舶，由", "铁路、民航、海事部门", "按照各自职责实施监督管理", .routine⟩
theorem rule_d9d8aef24565_55 (e : Evidence) :
    completed check_d9d8aef24565_55 e = true ↔ e.sameMatter = true ∧ e.conditions check_d9d8aef24565_55.scope = .yes ∧
    e.identity check_d9d8aef24565_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d9d8aef24565_55.office check_d9d8aef24565_55.task = .yes ∧
    e.recorded check_d9d8aef24565_55.office check_d9d8aef24565_55.task = .yes ∧ routeCheck check_d9d8aef24565_55.route e = .yes :=
  completed_iff check_d9d8aef24565_55 e
example : tests check_d9d8aef24565_55 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第九条（节选）　各级平安建设统筹协调机构负责本行政区域内矛盾纠纷多元化解的调查研究、组织协调、督导检查、考核评估等工作，建立部门联动处理机制。
指定主体实际经办的核对
-/
def check_0c592052d1b8_9 : Rule :=
  ⟨"各级平安建设统筹协调机构", "各级平安建设统筹协调机构", "负责本行政区域内矛盾纠纷多元化解的调查研究、组织协调、督导检查、考核评估等工作，建立部门联动处理机制", .routine⟩
theorem rule_0c592052d1b8_9 (e : Evidence) :
    completed check_0c592052d1b8_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_0c592052d1b8_9.scope = .yes ∧
    e.identity check_0c592052d1b8_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0c592052d1b8_9.office check_0c592052d1b8_9.task = .yes ∧
    e.recorded check_0c592052d1b8_9.office check_0c592052d1b8_9.task = .yes ∧ routeCheck check_0c592052d1b8_9.route e = .yes :=
  completed_iff check_0c592052d1b8_9 e
example : tests check_0c592052d1b8_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二十八条（节选）　股份合作企业根据资金来源和归属设置股权。
指定主体实际经办的核对
-/
def check_05dc7d1961b0_28 : Rule :=
  ⟨"股份合作企业", "股份合作企业", "根据资金来源和归属设置股权", .routine⟩
theorem rule_05dc7d1961b0_28 (e : Evidence) :
    completed check_05dc7d1961b0_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_05dc7d1961b0_28.scope = .yes ∧
    e.identity check_05dc7d1961b0_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_05dc7d1961b0_28.office check_05dc7d1961b0_28.task = .yes ∧
    e.recorded check_05dc7d1961b0_28.office check_05dc7d1961b0_28.task = .yes ∧ routeCheck check_05dc7d1961b0_28.route e = .yes :=
  completed_iff check_05dc7d1961b0_28 e
example : tests check_05dc7d1961b0_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第二条（节选）　血防工作实行政府领导、部门负责、社会参与的工作机制。
指定主体实际经办的核对
-/
def check_aa4bd11ffd86_2 : Rule :=
  ⟨"血防工作实行政府", "血防工作实行政府", "领导、部门负责、社会参与的工作机制", .routine⟩
theorem rule_aa4bd11ffd86_2 (e : Evidence) :
    completed check_aa4bd11ffd86_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa4bd11ffd86_2.scope = .yes ∧
    e.identity check_aa4bd11ffd86_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa4bd11ffd86_2.office check_aa4bd11ffd86_2.task = .yes ∧
    e.recorded check_aa4bd11ffd86_2.office check_aa4bd11ffd86_2.task = .yes ∧ routeCheck check_aa4bd11ffd86_2.route e = .yes :=
  completed_iff check_aa4bd11ffd86_2 e
example : tests check_aa4bd11ffd86_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第五条（节选）　设在乡镇（街道）的司法所协助县级人民政府行政执法监督机构依法开展行政执法监督工作，明确人员承担具体任务。
指定主体实际经办的核对
-/
def check_a6f93a69e05a_5 : Rule :=
  ⟨"设在乡镇（街道）的司法所协助县级人民政府行政执法监督机构", "设在乡镇（街道）的司法所协助县级人民政府行政执法监督机构", "依法开展行政执法监督工作，明确人员承担具体任务", .routine⟩
theorem rule_a6f93a69e05a_5 (e : Evidence) :
    completed check_a6f93a69e05a_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a6f93a69e05a_5.scope = .yes ∧
    e.identity check_a6f93a69e05a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a6f93a69e05a_5.office check_a6f93a69e05a_5.task = .yes ∧
    e.recorded check_a6f93a69e05a_5.office check_a6f93a69e05a_5.task = .yes ∧ routeCheck check_a6f93a69e05a_5.route e = .yes :=
  completed_iff check_a6f93a69e05a_5 e
example : tests check_a6f93a69e05a_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第十条（节选）　分渠以下渠道的管理范围与保护范围，由县（市、区）人民政府根据有关法律、法规及工程实际情况划定。
指定主体实际经办的核对
-/
def check_8b6d3b098901_10 : Rule :=
  ⟨"分渠以下渠道的管理范围与保护范围，由", "县（市、区）人民政府", "根据有关法律、法规及工程实际情况划定", .routine⟩
theorem rule_8b6d3b098901_10 (e : Evidence) :
    completed check_8b6d3b098901_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b6d3b098901_10.scope = .yes ∧
    e.identity check_8b6d3b098901_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b6d3b098901_10.office check_8b6d3b098901_10.task = .yes ∧
    e.recorded check_8b6d3b098901_10.office check_8b6d3b098901_10.task = .yes ∧ routeCheck check_8b6d3b098901_10.route e = .yes :=
  completed_iff check_8b6d3b098901_10 e
example : tests check_8b6d3b098901_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第二十七条（节选）　各级人力资源和社会保障主管部门依法对集体合同履行情况定期进行监督检查，督促未签订集体合同的企业与职工进行平等协商、签订集体合同。
指定主体实际经办的核对
-/
def check_a9f5c93d8fb4_27 : Rule :=
  ⟨"各级人力资源和社会保障主管部门", "各级人力资源和社会保障主管部门", "依法对集体合同履行情况定期进行监督检查，督促未签订集体合同的企业与职工进行平等协商、签订集体合同", .routine⟩
theorem rule_a9f5c93d8fb4_27 (e : Evidence) :
    completed check_a9f5c93d8fb4_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_a9f5c93d8fb4_27.scope = .yes ∧
    e.identity check_a9f5c93d8fb4_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a9f5c93d8fb4_27.office check_a9f5c93d8fb4_27.task = .yes ∧
    e.recorded check_a9f5c93d8fb4_27.office check_a9f5c93d8fb4_27.task = .yes ∧ routeCheck check_a9f5c93d8fb4_27.route e = .yes :=
  completed_iff check_a9f5c93d8fb4_27 e
example : tests check_a9f5c93d8fb4_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第四条（节选）　县（市、区）人民代表大会常务委员会对本级预算草案初步方案及上一年度预算执行情况进行初步审查，提出初步审查意见。
指定主体实际经办的核对
-/
def check_3bed69c150c6_4 : Rule :=
  ⟨"县（市、区）人民代表大会常务委员会", "县（市、区）人民代表大会常务委员会", "对本级预算草案初步方案及上一年度预算执行情况进行初步审查，提出初步审查意见", .routine⟩
theorem rule_3bed69c150c6_4 (e : Evidence) :
    completed check_3bed69c150c6_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_3bed69c150c6_4.scope = .yes ∧
    e.identity check_3bed69c150c6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3bed69c150c6_4.office check_3bed69c150c6_4.task = .yes ∧
    e.recorded check_3bed69c150c6_4.office check_3bed69c150c6_4.task = .yes ∧ routeCheck check_3bed69c150c6_4.route e = .yes :=
  completed_iff check_3bed69c150c6_4 e
example : tests check_3bed69c150c6_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第六条（节选）　县级人民政府市场监督管理部门依法在乡镇或者特定区域设立的派出机构，按照本条例规定的权限，以自己的名义作出具体行政行为，并承担相应的法律责任。
指定主体实际经办的核对
-/
def check_b335a1bc4d0c_6 : Rule :=
  ⟨"县级人民政府市场监督管理部门", "县级人民政府市场监督管理部门", "依法在乡镇或者特定区域设立的派出机构，按照本条例规定的权限，以自己的名义作出具体行政行为，并承担相应的法律责任", .routine⟩
theorem rule_b335a1bc4d0c_6 (e : Evidence) :
    completed check_b335a1bc4d0c_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b335a1bc4d0c_6.scope = .yes ∧
    e.identity check_b335a1bc4d0c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b335a1bc4d0c_6.office check_b335a1bc4d0c_6.task = .yes ∧
    e.recorded check_b335a1bc4d0c_6.office check_b335a1bc4d0c_6.task = .yes ∧ routeCheck check_b335a1bc4d0c_6.route e = .yes :=
  completed_iff check_b335a1bc4d0c_6 e
example : tests check_b335a1bc4d0c_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

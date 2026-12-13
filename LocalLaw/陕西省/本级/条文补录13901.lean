import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第三十一条（节选）　省人民政府有关部门对省重大科学技术项目和省重点项目中的专利问题进行统筹协调和指导，监督检查专利工作落实情况。
指定主体实际经办的核对
-/
def check_f7f5119d8a14_31 : Rule :=
  ⟨"省人民政府有关部门", "省人民政府有关部门", "对省重大科学技术项目和省重点项目中的专利问题进行统筹协调和指导，监督检查专利工作落实情况", .routine⟩
theorem rule_f7f5119d8a14_31 (e : Evidence) :
    completed check_f7f5119d8a14_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_f7f5119d8a14_31.scope = .yes ∧
    e.identity check_f7f5119d8a14_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f7f5119d8a14_31.office check_f7f5119d8a14_31.task = .yes ∧
    e.recorded check_f7f5119d8a14_31.office check_f7f5119d8a14_31.task = .yes ∧ routeCheck check_f7f5119d8a14_31.route e = .yes :=
  completed_iff check_f7f5119d8a14_31 e
example : tests check_f7f5119d8a14_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第四十一条（节选）　省、设区的市和有条件的县级人民政府管理专利工作的部门建立健全专利公共服务体系，设立展示与交易转化平台，支持建立专利交易机构，建立重点行业、支柱产业专利专业信息数据库，进行专利信息加工和战略分析，为专利创造和应用提供政策指导、展示交易、技术咨询、信息共享、市场开发等公共服务。
指定主体实际经办的核对
-/
def check_f7f5119d8a14_41 : Rule :=
  ⟨"省、设区的市和有条件的县级人民政府", "省、设区的市和有条件的县级人民政府", "管理专利工作的部门建立健全专利公共服务体系，设立展示与交易转化平台，支持建立专利交易机构，建立重点行业、支柱产业专利专业信息数据库，进行专利信息加工和战略分析，为专利创造和应用提供政策指导、展示交易、技术咨询、信息共享、市场开发等公共服务", .routine⟩
theorem rule_f7f5119d8a14_41 (e : Evidence) :
    completed check_f7f5119d8a14_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_f7f5119d8a14_41.scope = .yes ∧
    e.identity check_f7f5119d8a14_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f7f5119d8a14_41.office check_f7f5119d8a14_41.task = .yes ∧
    e.recorded check_f7f5119d8a14_41.office check_f7f5119d8a14_41.task = .yes ∧ routeCheck check_f7f5119d8a14_41.route e = .yes :=
  completed_iff check_f7f5119d8a14_41 e
example : tests check_f7f5119d8a14_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第二十九条（节选）　乡镇企业行政管理部门对农村的个体工商户和以农民投资为主的私营企业实行综合管理，制定发展规划，协调与有关方面的关系，提供经济技术咨询和信息服务，指导、监督其执行有关法律、法规。
指定主体实际经办的核对
-/
def check_2b3f3302ce0d_29 : Rule :=
  ⟨"乡镇企业行政管理部门", "乡镇企业行政管理部门", "对农村的个体工商户和以农民投资为主的私营企业实行综合管理，制定发展规划，协调与有关方面的关系，提供经济技术咨询和信息服务，指导、监督其执行有关法律、法规", .routine⟩
theorem rule_2b3f3302ce0d_29 (e : Evidence) :
    completed check_2b3f3302ce0d_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b3f3302ce0d_29.scope = .yes ∧
    e.identity check_2b3f3302ce0d_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b3f3302ce0d_29.office check_2b3f3302ce0d_29.task = .yes ∧
    e.recorded check_2b3f3302ce0d_29.office check_2b3f3302ce0d_29.task = .yes ∧ routeCheck check_2b3f3302ce0d_29.route e = .yes :=
  completed_iff check_2b3f3302ce0d_29 e
example : tests check_2b3f3302ce0d_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第三条（节选）　省人民政府根据本省经济、社会发展水平,定期发布最低工资标准和年度工资指导线。
指定主体实际经办的核对
-/
def check_0abbfd823baa_3 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据本省经济、社会发展水平,定期发布最低工资标准和年度工资指导线", .routine⟩
theorem rule_0abbfd823baa_3 (e : Evidence) :
    completed check_0abbfd823baa_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_0abbfd823baa_3.scope = .yes ∧
    e.identity check_0abbfd823baa_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0abbfd823baa_3.office check_0abbfd823baa_3.task = .yes ∧
    e.recorded check_0abbfd823baa_3.office check_0abbfd823baa_3.task = .yes ∧ routeCheck check_0abbfd823baa_3.route e = .yes :=
  completed_iff check_0abbfd823baa_3 e
example : tests check_0abbfd823baa_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第四条（节选）　用人单位根据省人民政府发布的工资指导线,结合本单位的经济效益,建立正常的工资增长机制,逐步提高劳动者的工资水平。
指定主体实际经办的核对
-/
def check_0abbfd823baa_4 : Rule :=
  ⟨"用人单位", "用人单位", "根据省人民政府发布的工资指导线,结合本单位的经济效益,建立正常的工资增长机制,逐步提高劳动者的工资水平", .routine⟩
theorem rule_0abbfd823baa_4 (e : Evidence) :
    completed check_0abbfd823baa_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_0abbfd823baa_4.scope = .yes ∧
    e.identity check_0abbfd823baa_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0abbfd823baa_4.office check_0abbfd823baa_4.task = .yes ∧
    e.recorded check_0abbfd823baa_4.office check_0abbfd823baa_4.task = .yes ∧ routeCheck check_0abbfd823baa_4.route e = .yes :=
  completed_iff check_0abbfd823baa_4 e
example : tests check_0abbfd823baa_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第五条（节选）　〔工会职责〕地方总工会、产业工会指导和帮助企业开展民主管理活动。
指定主体实际经办的核对
-/
def check_e69b71c6de7d_5 : Rule :=
  ⟨"〔工会职责〕地方总工会、产业工会指导和帮助企业", "〔工会职责〕地方总工会、产业工会指导和帮助企业", "开展民主管理活动", .routine⟩
theorem rule_e69b71c6de7d_5 (e : Evidence) :
    completed check_e69b71c6de7d_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e69b71c6de7d_5.scope = .yes ∧
    e.identity check_e69b71c6de7d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e69b71c6de7d_5.office check_e69b71c6de7d_5.task = .yes ∧
    e.recorded check_e69b71c6de7d_5.office check_e69b71c6de7d_5.task = .yes ∧ routeCheck check_e69b71c6de7d_5.route e = .yes :=
  completed_iff check_e69b71c6de7d_5 e
example : tests check_e69b71c6de7d_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第二十三条（节选）　劳动行政主管部门依法对企业集体合同的履行情况进行监督检查，上级工会对企业集体合同的履行情况进行监督。
指定主体实际经办的核对
-/
def check_2ad3164c83ee_23 : Rule :=
  ⟨"劳动行政主管部门", "劳动行政主管部门", "依法对企业集体合同的履行情况进行监督检查，上级工会对企业集体合同的履行情况进行监督", .routine⟩
theorem rule_2ad3164c83ee_23 (e : Evidence) :
    completed check_2ad3164c83ee_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_2ad3164c83ee_23.scope = .yes ∧
    e.identity check_2ad3164c83ee_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2ad3164c83ee_23.office check_2ad3164c83ee_23.task = .yes ∧
    e.recorded check_2ad3164c83ee_23.office check_2ad3164c83ee_23.task = .yes ∧ routeCheck check_2ad3164c83ee_23.route e = .yes :=
  completed_iff check_2ad3164c83ee_23 e
example : tests check_2ad3164c83ee_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第七条（节选）　〔协同职责〕有关机关和组织按照各自职责协同做好公共信用信息的征集、披露、使用及相关工作。
指定主体实际经办的核对
-/
def check_dc5012fa6e24_7 : Rule :=
  ⟨"〔协同职责〕有关机关和组织", "〔协同职责〕有关机关和组织", "按照各自职责协同做好公共信用信息的征集、披露、使用及相关工作", .routine⟩
theorem rule_dc5012fa6e24_7 (e : Evidence) :
    completed check_dc5012fa6e24_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_dc5012fa6e24_7.scope = .yes ∧
    e.identity check_dc5012fa6e24_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dc5012fa6e24_7.office check_dc5012fa6e24_7.task = .yes ∧
    e.recorded check_dc5012fa6e24_7.office check_dc5012fa6e24_7.task = .yes ∧ routeCheck check_dc5012fa6e24_7.route e = .yes :=
  completed_iff check_dc5012fa6e24_7 e
example : tests check_dc5012fa6e24_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五条（节选）　省人民政府交通运输主管部门主管全省公路工作。
指定主体实际经办的核对
-/
def check_d932bb9df816_5 : Rule :=
  ⟨"省人民政府交通运输主管部门", "省人民政府交通运输主管部门", "主管全省公路工作", .routine⟩
theorem rule_d932bb9df816_5 (e : Evidence) :
    completed check_d932bb9df816_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d932bb9df816_5.scope = .yes ∧
    e.identity check_d932bb9df816_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d932bb9df816_5.office check_d932bb9df816_5.task = .yes ∧
    e.recorded check_d932bb9df816_5.office check_d932bb9df816_5.task = .yes ∧ routeCheck check_d932bb9df816_5.route e = .yes :=
  completed_iff check_d932bb9df816_5 e
example : tests check_d932bb9df816_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第五条（节选）　民政部门养老服务发展（指导）机构承担养老服务技术指导、业务培训、信息管理、质量评价和标准推广等有关工作。
指定主体实际经办的核对
-/
def check_a2b3d4085241_5 : Rule :=
  ⟨"民政部门养老服务发展（指导）机构", "民政部门养老服务发展（指导）机构", "承担养老服务技术指导、业务培训、信息管理、质量评价和标准推广等有关工作", .routine⟩
theorem rule_a2b3d4085241_5 (e : Evidence) :
    completed check_a2b3d4085241_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a2b3d4085241_5.scope = .yes ∧
    e.identity check_a2b3d4085241_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a2b3d4085241_5.office check_a2b3d4085241_5.task = .yes ∧
    e.recorded check_a2b3d4085241_5.office check_a2b3d4085241_5.task = .yes ∧ routeCheck check_a2b3d4085241_5.route e = .yes :=
  completed_iff check_a2b3d4085241_5 e
example : tests check_a2b3d4085241_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第二十六条（节选）　审计机关对国家建设项目进行概预算执行审计、竣工决算审计、绩效审计等。
指定主体实际经办的核对
-/
def check_17f1625481ff_26 : Rule :=
  ⟨"审计机关", "审计机关", "对国家建设项目进行概预算执行审计、竣工决算审计、绩效审计等", .routine⟩
theorem rule_17f1625481ff_26 (e : Evidence) :
    completed check_17f1625481ff_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_17f1625481ff_26.scope = .yes ∧
    e.identity check_17f1625481ff_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_17f1625481ff_26.office check_17f1625481ff_26.task = .yes ∧
    e.recorded check_17f1625481ff_26.office check_17f1625481ff_26.task = .yes ∧ routeCheck check_17f1625481ff_26.route e = .yes :=
  completed_iff check_17f1625481ff_26 e
example : tests check_17f1625481ff_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第二十九条（节选）　审计机关在真实性、合法性审计的基础上，开展国家建设项目绩效审计。
指定主体实际经办的核对
-/
def check_17f1625481ff_29 : Rule :=
  ⟨"审计机关", "审计机关", "在真实性、合法性审计的基础上，开展国家建设项目绩效审计", .routine⟩
theorem rule_17f1625481ff_29 (e : Evidence) :
    completed check_17f1625481ff_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_17f1625481ff_29.scope = .yes ∧
    e.identity check_17f1625481ff_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_17f1625481ff_29.office check_17f1625481ff_29.task = .yes ∧
    e.recorded check_17f1625481ff_29.office check_17f1625481ff_29.task = .yes ∧ routeCheck check_17f1625481ff_29.route e = .yes :=
  completed_iff check_17f1625481ff_29 e
example : tests check_17f1625481ff_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第十六条（节选）　企业合并、兼并、转让的，其欠缴和应缴纳的职工基本养老保险费及利息由合并、兼并或者转让后的企业负责缴纳。
指定主体实际经办的核对
-/
def check_2445d4f8a228_16 : Rule :=
  ⟨"企业合并、兼并、转让的，其欠缴和应缴纳的职工基本养老保险费及利息由", "合并、兼并或者转让后的企业", "负责缴纳", .routine⟩
theorem rule_2445d4f8a228_16 (e : Evidence) :
    completed check_2445d4f8a228_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_2445d4f8a228_16.scope = .yes ∧
    e.identity check_2445d4f8a228_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2445d4f8a228_16.office check_2445d4f8a228_16.task = .yes ∧
    e.recorded check_2445d4f8a228_16.office check_2445d4f8a228_16.task = .yes ∧ routeCheck check_2445d4f8a228_16.route e = .yes :=
  completed_iff check_2445d4f8a228_16 e
example : tests check_2445d4f8a228_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十七条（节选）　企业和职工缴纳基本养老保险费满十五年的，从职工办理退休手续次月起，由社会保险经办机构按月足额发给基本养老金，直至死亡。
指定主体实际经办的核对
-/
def check_2445d4f8a228_27 : Rule :=
  ⟨"企业和职工缴纳基本养老保险费满十五年的，从职工办理退休手续次月起，由", "社会保险经办机构", "按月足额发给基本养老金，直至死亡", .routine⟩
theorem rule_2445d4f8a228_27 (e : Evidence) :
    completed check_2445d4f8a228_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_2445d4f8a228_27.scope = .yes ∧
    e.identity check_2445d4f8a228_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2445d4f8a228_27.office check_2445d4f8a228_27.task = .yes ∧
    e.recorded check_2445d4f8a228_27.office check_2445d4f8a228_27.task = .yes ∧ routeCheck check_2445d4f8a228_27.route e = .yes :=
  completed_iff check_2445d4f8a228_27 e
example : tests check_2445d4f8a228_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十九条（节选）　各级社会保险经办机构开展业务工作所需经费，列入省级财政预算。
指定主体实际经办的核对
-/
def check_2445d4f8a228_39 : Rule :=
  ⟨"各级社会保险经办机构", "各级社会保险经办机构", "开展业务工作所需经费，列入省级财政预算", .routine⟩
theorem rule_2445d4f8a228_39 (e : Evidence) :
    completed check_2445d4f8a228_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_2445d4f8a228_39.scope = .yes ∧
    e.identity check_2445d4f8a228_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2445d4f8a228_39.office check_2445d4f8a228_39.task = .yes ∧
    e.recorded check_2445d4f8a228_39.office check_2445d4f8a228_39.task = .yes ∧ routeCheck check_2445d4f8a228_39.route e = .yes :=
  completed_iff check_2445d4f8a228_39 e
example : tests check_2445d4f8a228_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第五条（节选）　省大数据主管部门依照本条例规定和省人民政府的授权，统筹大数据工作，编制并组织实施全省数字政府、数字经济规划及重大工程和项目建设，推进数字产业发展，以及数据资源管理等工作。
指定主体实际经办的核对
-/
def check_81c10b79a073_5 : Rule :=
  ⟨"省大数据主管部门", "省大数据主管部门", "依照本条例规定和省人民政府的授权，统筹大数据工作，编制并组织实施全省数字政府、数字经济规划及重大工程和项目建设，推进数字产业发展，以及数据资源管理等工作", .routine⟩
theorem rule_81c10b79a073_5 (e : Evidence) :
    completed check_81c10b79a073_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_81c10b79a073_5.scope = .yes ∧
    e.identity check_81c10b79a073_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81c10b79a073_5.office check_81c10b79a073_5.task = .yes ∧
    e.recorded check_81c10b79a073_5.office check_81c10b79a073_5.task = .yes ∧ routeCheck check_81c10b79a073_5.route e = .yes :=
  completed_iff check_81c10b79a073_5 e
example : tests check_81c10b79a073_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第六十四条（节选）　（五）其他有关部门负责本行业、本领域大数据安全相关监督管理。
指定主体实际经办的核对
-/
def check_81c10b79a073_64 : Rule :=
  ⟨"（五）其他有关部门", "（五）其他有关部门", "负责本行业、本领域大数据安全相关监督管理", .routine⟩
theorem rule_81c10b79a073_64 (e : Evidence) :
    completed check_81c10b79a073_64 e = true ↔ e.sameMatter = true ∧ e.conditions check_81c10b79a073_64.scope = .yes ∧
    e.identity check_81c10b79a073_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81c10b79a073_64.office check_81c10b79a073_64.task = .yes ∧
    e.recorded check_81c10b79a073_64.office check_81c10b79a073_64.task = .yes ∧ routeCheck check_81c10b79a073_64.route e = .yes :=
  completed_iff check_81c10b79a073_64 e
example : tests check_81c10b79a073_64 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第三十八条（节选）　农民专业合作社依法享受国家规定的对农业生产、加工、流通、服务和其他涉农经济活动相应的税收优惠。
指定主体实际经办的核对
-/
def check_b9076149f48b_38 : Rule :=
  ⟨"农民专业合作社", "农民专业合作社", "依法享受国家规定的对农业生产、加工、流通、服务和其他涉农经济活动相应的税收优惠", .routine⟩
theorem rule_b9076149f48b_38 (e : Evidence) :
    completed check_b9076149f48b_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_b9076149f48b_38.scope = .yes ∧
    e.identity check_b9076149f48b_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b9076149f48b_38.office check_b9076149f48b_38.task = .yes ∧
    e.recorded check_b9076149f48b_38.office check_b9076149f48b_38.task = .yes ∧ routeCheck check_b9076149f48b_38.route e = .yes :=
  completed_iff check_b9076149f48b_38 e
example : tests check_b9076149f48b_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第七条（节选）　常务委员会按照民主集中制原则，集体行使监督职权，实行正确监督、有效监督、依法监督。
指定主体实际经办的核对
-/
def check_221747cf4789_7 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制原则，集体行使监督职权，实行正确监督、有效监督、依法监督", .routine⟩
theorem rule_221747cf4789_7 (e : Evidence) :
    completed check_221747cf4789_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_221747cf4789_7.scope = .yes ∧
    e.identity check_221747cf4789_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_221747cf4789_7.office check_221747cf4789_7.task = .yes ∧
    e.recorded check_221747cf4789_7.office check_221747cf4789_7.task = .yes ∧ routeCheck check_221747cf4789_7.route e = .yes :=
  completed_iff check_221747cf4789_7 e
example : tests check_221747cf4789_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第二条（节选）　不设区的市、市辖区的人民政府或者它的派出机关对居民委员会的工作给予指导、支持和帮助。
指定主体实际经办的核对
-/
def check_2d59d7ef1b29_2 : Rule :=
  ⟨"不设区的市、市辖区的人民政府或者它的派出机关", "不设区的市、市辖区的人民政府或者它的派出机关", "对居民委员会的工作给予指导、支持和帮助", .routine⟩
theorem rule_2d59d7ef1b29_2 (e : Evidence) :
    completed check_2d59d7ef1b29_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d59d7ef1b29_2.scope = .yes ∧
    e.identity check_2d59d7ef1b29_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d59d7ef1b29_2.office check_2d59d7ef1b29_2.task = .yes ∧
    e.recorded check_2d59d7ef1b29_2.office check_2d59d7ef1b29_2.task = .yes ∧ routeCheck check_2d59d7ef1b29_2.route e = .yes :=
  completed_iff check_2d59d7ef1b29_2 e
example : tests check_2d59d7ef1b29_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第七条（节选）　省人民政府设立慈善奖，每两年评选表彰一次。
指定主体实际经办的核对
-/
def check_ede803ddb212_7 : Rule :=
  ⟨"省人民政府", "省人民政府", "设立慈善奖，每两年评选表彰一次", .routine⟩
theorem rule_ede803ddb212_7 (e : Evidence) :
    completed check_ede803ddb212_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_ede803ddb212_7.scope = .yes ∧
    e.identity check_ede803ddb212_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ede803ddb212_7.office check_ede803ddb212_7.task = .yes ∧
    e.recorded check_ede803ddb212_7.office check_ede803ddb212_7.task = .yes ∧ routeCheck check_ede803ddb212_7.route e = .yes :=
  completed_iff check_ede803ddb212_7 e
example : tests check_ede803ddb212_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第四十三条（节选）　评标由招标人依法组建的评标委员会负责。
指定主体实际经办的核对
-/
def check_cea0dbc5abea_43 : Rule :=
  ⟨"评标由", "招标人依法组建的评标委员会", "负责", .routine⟩
theorem rule_cea0dbc5abea_43 (e : Evidence) :
    completed check_cea0dbc5abea_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_cea0dbc5abea_43.scope = .yes ∧
    e.identity check_cea0dbc5abea_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cea0dbc5abea_43.office check_cea0dbc5abea_43.task = .yes ∧
    e.recorded check_cea0dbc5abea_43.office check_cea0dbc5abea_43.task = .yes ∧ routeCheck check_cea0dbc5abea_43.route e = .yes :=
  completed_iff check_cea0dbc5abea_43 e
example : tests check_cea0dbc5abea_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第二十六条（节选）　鼓励居民委员会、村民委员会设立未成年人关爱服务场所，开展日常照料、家庭教育指导、心理健康引导等关爱服务活动。
指定主体实际经办的核对
-/
def check_22c5cd8c48b6_26 : Rule :=
  ⟨"鼓励居民委员会、村民委员会", "鼓励居民委员会、村民委员会", "设立未成年人关爱服务场所，开展日常照料、家庭教育指导、心理健康引导等关爱服务活动", .routine⟩
theorem rule_22c5cd8c48b6_26 (e : Evidence) :
    completed check_22c5cd8c48b6_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_22c5cd8c48b6_26.scope = .yes ∧
    e.identity check_22c5cd8c48b6_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_22c5cd8c48b6_26.office check_22c5cd8c48b6_26.task = .yes ∧
    e.recorded check_22c5cd8c48b6_26.office check_22c5cd8c48b6_26.task = .yes ∧ routeCheck check_22c5cd8c48b6_26.route e = .yes :=
  completed_iff check_22c5cd8c48b6_26 e
example : tests check_22c5cd8c48b6_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第六条（节选）　省三门峡库区管理机构在所管辖的范围内，受黄河流域管理机构和省水行政主管部门委托，行使防洪工程管理维护、防汛技术服务、库区水文勘测等管理职责。
指定主体实际经办的核对
-/
def check_0fe6b905fee2_6 : Rule :=
  ⟨"省三门峡库区管理机构", "省三门峡库区管理机构", "在所管辖的范围内，受黄河流域管理机构和省水行政主管部门委托，行使防洪工程管理维护、防汛技术服务、库区水文勘测等管理职责", .routine⟩
theorem rule_0fe6b905fee2_6 (e : Evidence) :
    completed check_0fe6b905fee2_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_0fe6b905fee2_6.scope = .yes ∧
    e.identity check_0fe6b905fee2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0fe6b905fee2_6.office check_0fe6b905fee2_6.task = .yes ∧
    e.recorded check_0fe6b905fee2_6.office check_0fe6b905fee2_6.task = .yes ∧ routeCheck check_0fe6b905fee2_6.route e = .yes :=
  completed_iff check_0fe6b905fee2_6 e
example : tests check_0fe6b905fee2_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第二十七条（节选）　被批准服现役的应征公民，是机关、团体、企业事业组织工作人员的，由原单位发给离职当月的全部工资、奖金以及各种补贴。
指定主体实际经办的核对
-/
def check_bdb3d05b3392_27 : Rule :=
  ⟨"被批准服现役的应征公民，是机关、团体、企业事业组织工作人员的，由", "原单位", "发给离职当月的全部工资、奖金以及各种补贴", .routine⟩
theorem rule_bdb3d05b3392_27 (e : Evidence) :
    completed check_bdb3d05b3392_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_bdb3d05b3392_27.scope = .yes ∧
    e.identity check_bdb3d05b3392_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bdb3d05b3392_27.office check_bdb3d05b3392_27.task = .yes ∧
    e.recorded check_bdb3d05b3392_27.office check_bdb3d05b3392_27.task = .yes ∧ routeCheck check_bdb3d05b3392_27.route e = .yes :=
  completed_iff check_bdb3d05b3392_27 e
example : tests check_bdb3d05b3392_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三十三条（节选）　退回人员返回原征集地后，由原征集地人民政府按照有关规定纳入社会保障体系，享受相应待遇。
指定主体实际经办的核对
-/
def check_bdb3d05b3392_33 : Rule :=
  ⟨"退回人员返回原征集地后，由", "原征集地人民政府", "按照有关规定纳入社会保障体系，享受相应待遇", .routine⟩
theorem rule_bdb3d05b3392_33 (e : Evidence) :
    completed check_bdb3d05b3392_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_bdb3d05b3392_33.scope = .yes ∧
    e.identity check_bdb3d05b3392_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bdb3d05b3392_33.office check_bdb3d05b3392_33.task = .yes ∧
    e.recorded check_bdb3d05b3392_33.office check_bdb3d05b3392_33.task = .yes ∧ routeCheck check_bdb3d05b3392_33.route e = .yes :=
  completed_iff check_bdb3d05b3392_33 e
example : tests check_bdb3d05b3392_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第五条（节选）　省、设区的市人民政府标准化行政主管部门依法履行组织制定地方标准的职责。
指定主体实际经办的核对
-/
def check_68fd06760ad0_5 : Rule :=
  ⟨"省、设区的市人民政府标准化行政主管部门", "省、设区的市人民政府标准化行政主管部门", "依法履行组织制定地方标准的职责", .routine⟩
theorem rule_68fd06760ad0_5 (e : Evidence) :
    completed check_68fd06760ad0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_68fd06760ad0_5.scope = .yes ∧
    e.identity check_68fd06760ad0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68fd06760ad0_5.office check_68fd06760ad0_5.task = .yes ∧
    e.recorded check_68fd06760ad0_5.office check_68fd06760ad0_5.task = .yes ∧ routeCheck check_68fd06760ad0_5.route e = .yes :=
  completed_iff check_68fd06760ad0_5 e
example : tests check_68fd06760ad0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第四十条（节选）　省标准化行政主管部门对全省标准化技术委员会统一规划、组建、监督和管理。
指定主体实际经办的核对
-/
def check_68fd06760ad0_40 : Rule :=
  ⟨"省标准化行政主管部门", "省标准化行政主管部门", "对全省标准化技术委员会统一规划、组建、监督和管理", .routine⟩
theorem rule_68fd06760ad0_40 (e : Evidence) :
    completed check_68fd06760ad0_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_68fd06760ad0_40.scope = .yes ∧
    e.identity check_68fd06760ad0_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68fd06760ad0_40.office check_68fd06760ad0_40.task = .yes ∧
    e.recorded check_68fd06760ad0_40.office check_68fd06760ad0_40.task = .yes ∧ routeCheck check_68fd06760ad0_40.route e = .yes :=
  completed_iff check_68fd06760ad0_40 e
example : tests check_68fd06760ad0_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第十五条（节选）　省气象主管机构会同省发展和改革（能源）、环境保护、农业、林业、水利等行政主管部门根据气候资源综合调查评估结论，组织编制本省气候资源综合区划，太阳能、风能等单项气候资源区划和农业、林业等专业气候资源区划，为生态环境保护、防汛抗旱以及能源、农业、林业产业布局提供决策依据。
指定主体共同办理的核对
-/
def check_d97334135891_15 : Rule :=
  ⟨"省气象主管机构", "省气象主管机构", "会同省发展和改革（能源）、环境保护、农业、林业、水利等行政主管部门根据气候资源综合调查评估结论，组织编制本省气候资源综合区划，太阳能、风能等单项气候资源区划和农业、林业等专业气候资源区划，为生态环境保护、防汛抗旱以及能源、农业、林业产业布局提供决策依据", .coordination⟩
theorem rule_d97334135891_15 (e : Evidence) :
    completed check_d97334135891_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_d97334135891_15.scope = .yes ∧
    e.identity check_d97334135891_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d97334135891_15.office check_d97334135891_15.task = .yes ∧
    e.recorded check_d97334135891_15.office check_d97334135891_15.task = .yes ∧ routeCheck check_d97334135891_15.route e = .yes :=
  completed_iff check_d97334135891_15 e
example : tests check_d97334135891_15 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第四条（节选）　省人民政府对汉江、丹江流域陕西段的水环境质量负总责。
指定主体实际经办的核对
-/
def check_57107dad1d56_4 : Rule :=
  ⟨"省人民政府", "省人民政府", "对汉江、丹江流域陕西段的水环境质量负总责", .routine⟩
theorem rule_57107dad1d56_4 (e : Evidence) :
    completed check_57107dad1d56_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_57107dad1d56_4.scope = .yes ∧
    e.identity check_57107dad1d56_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_57107dad1d56_4.office check_57107dad1d56_4.task = .yes ∧
    e.recorded check_57107dad1d56_4.office check_57107dad1d56_4.task = .yes ∧ routeCheck check_57107dad1d56_4.route e = .yes :=
  completed_iff check_57107dad1d56_4 e
example : tests check_57107dad1d56_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第四条（节选）　各类开发区（新区、工业园区等）管理机构在各自区域范围内做好治理货物运输车辆超限超载的相关工作。
指定主体实际经办的核对
-/
def check_11747e6df200_4 : Rule :=
  ⟨"各类开发区（新区、工业园区等）管理机构", "各类开发区（新区、工业园区等）管理机构", "在各自区域范围内做好治理货物运输车辆超限超载的相关工作", .routine⟩
theorem rule_11747e6df200_4 (e : Evidence) :
    completed check_11747e6df200_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_11747e6df200_4.scope = .yes ∧
    e.identity check_11747e6df200_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_11747e6df200_4.office check_11747e6df200_4.task = .yes ∧
    e.recorded check_11747e6df200_4.office check_11747e6df200_4.task = .yes ∧ routeCheck check_11747e6df200_4.route e = .yes :=
  completed_iff check_11747e6df200_4 e
example : tests check_11747e6df200_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第六十三条（节选）　消费者权益保护委员会引导、帮助经营者建立方便快捷的消费投诉处理机制，鼓励其与消费者采用协商和解的方式解决消费争议。
指定主体实际经办的核对
-/
def check_79513a30ca8f_63 : Rule :=
  ⟨"消费者权益保护委员会引导、帮助经营者", "消费者权益保护委员会引导、帮助经营者", "建立方便快捷的消费投诉处理机制，鼓励其与消费者采用协商和解的方式解决消费争议", .routine⟩
theorem rule_79513a30ca8f_63 (e : Evidence) :
    completed check_79513a30ca8f_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_79513a30ca8f_63.scope = .yes ∧
    e.identity check_79513a30ca8f_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_79513a30ca8f_63.office check_79513a30ca8f_63.task = .yes ∧
    e.recorded check_79513a30ca8f_63.office check_79513a30ca8f_63.task = .yes ∧ routeCheck check_79513a30ca8f_63.route e = .yes :=
  completed_iff check_79513a30ca8f_63 e
example : tests check_79513a30ca8f_63 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八条（节选）　社区居民委员会或者村民委员会在街道办事处或者乡（镇）人民政府的指导下做好物业服务管理的相关工作。
指定主体实际经办的核对
-/
def check_8fbd45f5ed53_8 : Rule :=
  ⟨"社区居民委员会或者村民委员会", "社区居民委员会或者村民委员会", "在街道办事处或者乡（镇）人民政府的指导下做好物业服务管理的相关工作", .routine⟩
theorem rule_8fbd45f5ed53_8 (e : Evidence) :
    completed check_8fbd45f5ed53_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_8fbd45f5ed53_8.scope = .yes ∧
    e.identity check_8fbd45f5ed53_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8fbd45f5ed53_8.office check_8fbd45f5ed53_8.task = .yes ∧
    e.recorded check_8fbd45f5ed53_8.office check_8fbd45f5ed53_8.task = .yes ∧ routeCheck check_8fbd45f5ed53_8.route e = .yes :=
  completed_iff check_8fbd45f5ed53_8 e
example : tests check_8fbd45f5ed53_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第三十四条（节选）　鼓励公民、法人和非法人组织通过捐赠、捐助设施设备、资助项目、赞助活动、提供产品和服务等方式参与秦腔艺术保护传承发展，并依法享受税收优惠。
指定主体实际经办的核对
-/
def check_e4bf013a2fbe_34 : Rule :=
  ⟨"鼓励公民、法人和非法人", "鼓励公民、法人和非法人", "组织通过捐赠、捐助设施设备、资助项目、赞助活动、提供产品和服务等方式参与秦腔艺术保护传承发展，并依法享受税收优惠", .routine⟩
theorem rule_e4bf013a2fbe_34 (e : Evidence) :
    completed check_e4bf013a2fbe_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_e4bf013a2fbe_34.scope = .yes ∧
    e.identity check_e4bf013a2fbe_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e4bf013a2fbe_34.office check_e4bf013a2fbe_34.task = .yes ∧
    e.recorded check_e4bf013a2fbe_34.office check_e4bf013a2fbe_34.task = .yes ∧ routeCheck check_e4bf013a2fbe_34.route e = .yes :=
  completed_iff check_e4bf013a2fbe_34 e
example : tests check_e4bf013a2fbe_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第四十九条（节选）　省人民政府对能源消费实行有利于节能的价格和收费政策，引导用能单位节约能源。
指定主体实际经办的核对
-/
def check_4c1341e9c87e_49 : Rule :=
  ⟨"省人民政府", "省人民政府", "对能源消费实行有利于节能的价格和收费政策，引导用能单位节约能源", .routine⟩
theorem rule_4c1341e9c87e_49 (e : Evidence) :
    completed check_4c1341e9c87e_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_4c1341e9c87e_49.scope = .yes ∧
    e.identity check_4c1341e9c87e_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4c1341e9c87e_49.office check_4c1341e9c87e_49.task = .yes ∧
    e.recorded check_4c1341e9c87e_49.office check_4c1341e9c87e_49.task = .yes ∧ routeCheck check_4c1341e9c87e_49.route e = .yes :=
  completed_iff check_4c1341e9c87e_49 e
example : tests check_4c1341e9c87e_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十八条（节选）　邮政企业对信件、单件重量不超过五千克的印刷品、单件重量不超过十千克的包裹的寄递以及邮政汇兑提供邮政普遍服务。
指定主体实际经办的核对
-/
def check_1dd78c77459d_18 : Rule :=
  ⟨"邮政企业", "邮政企业", "对信件、单件重量不超过五千克的印刷品、单件重量不超过十千克的包裹的寄递以及邮政汇兑提供邮政普遍服务", .routine⟩
theorem rule_1dd78c77459d_18 (e : Evidence) :
    completed check_1dd78c77459d_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_1dd78c77459d_18.scope = .yes ∧
    e.identity check_1dd78c77459d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1dd78c77459d_18.office check_1dd78c77459d_18.task = .yes ∧
    e.recorded check_1dd78c77459d_18.office check_1dd78c77459d_18.task = .yes ∧ routeCheck check_1dd78c77459d_18.route e = .yes :=
  completed_iff check_1dd78c77459d_18 e
example : tests check_1dd78c77459d_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十三条（节选）　工商行政管理部门按照市、县（区）邮政企业提供的所属分支机构以及服务网点表册，统一办理年检手续。
指定主体实际经办的核对
-/
def check_1dd78c77459d_33 : Rule :=
  ⟨"工商行政管理部门", "工商行政管理部门", "按照市、县（区）邮政企业提供的所属分支机构以及服务网点表册，统一办理年检手续", .routine⟩
theorem rule_1dd78c77459d_33 (e : Evidence) :
    completed check_1dd78c77459d_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_1dd78c77459d_33.scope = .yes ∧
    e.identity check_1dd78c77459d_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1dd78c77459d_33.office check_1dd78c77459d_33.task = .yes ∧
    e.recorded check_1dd78c77459d_33.office check_1dd78c77459d_33.task = .yes ∧ routeCheck check_1dd78c77459d_33.route e = .yes :=
  completed_iff check_1dd78c77459d_33 e
example : tests check_1dd78c77459d_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

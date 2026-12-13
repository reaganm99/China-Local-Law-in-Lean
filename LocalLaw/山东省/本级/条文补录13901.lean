import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第十七条（节选）　乡镇人民代表大会听取和审议乡镇人民代表大会主席团在闭会期间工作的报告。
指定主体实际经办的核对
-/
def check_f76d631a3164_17 : Rule :=
  ⟨"乡镇人民代表大会", "乡镇人民代表大会", "听取和审议乡镇人民代表大会主席团在闭会期间工作的报告", .routine⟩
theorem rule_f76d631a3164_17 (e : Evidence) :
    completed check_f76d631a3164_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_f76d631a3164_17.scope = .yes ∧
    e.identity check_f76d631a3164_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f76d631a3164_17.office check_f76d631a3164_17.task = .yes ∧
    e.recorded check_f76d631a3164_17.office check_f76d631a3164_17.task = .yes ∧ routeCheck check_f76d631a3164_17.route e = .yes :=
  completed_iff check_f76d631a3164_17 e
example : tests check_f76d631a3164_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第十四条（节选）　利用飞机实施人工影响天气作业，由省气象主管机构向有关航空管制部门申请空域和作业时限。
指定主体实际经办的核对
-/
def check_15bfaf706842_14 : Rule :=
  ⟨"利用飞机实施人工影响天气作业，由", "省气象主管机构", "向有关航空管制部门申请空域和作业时限", .routine⟩
theorem rule_15bfaf706842_14 (e : Evidence) :
    completed check_15bfaf706842_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_15bfaf706842_14.scope = .yes ∧
    e.identity check_15bfaf706842_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_15bfaf706842_14.office check_15bfaf706842_14.task = .yes ∧
    e.recorded check_15bfaf706842_14.office check_15bfaf706842_14.task = .yes ∧ routeCheck check_15bfaf706842_14.route e = .yes :=
  completed_iff check_15bfaf706842_14 e
example : tests check_15bfaf706842_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第十七条（节选）　听证机构在听证人中确定一名主持人主持立法听证会。
指定主体实际经办的核对
-/
def check_a853768c455c_17 : Rule :=
  ⟨"听证机构", "听证机构", "在听证人中确定一名主持人主持立法听证会", .routine⟩
theorem rule_a853768c455c_17 (e : Evidence) :
    completed check_a853768c455c_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_a853768c455c_17.scope = .yes ∧
    e.identity check_a853768c455c_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a853768c455c_17.office check_a853768c455c_17.task = .yes ∧
    e.recorded check_a853768c455c_17.office check_a853768c455c_17.task = .yes ∧ routeCheck check_a853768c455c_17.route e = .yes :=
  completed_iff check_a853768c455c_17 e
example : tests check_a853768c455c_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第六条（节选）　上级人民政府国有资产监督管理机构依法对下级人民政府的国有资产监督管理工作进行指导和监督。
指定主体实际经办的核对
-/
def check_d4ffc7ba2a70_6 : Rule :=
  ⟨"上级人民政府国有资产监督管理机构", "上级人民政府国有资产监督管理机构", "依法对下级人民政府的国有资产监督管理工作进行指导和监督", .routine⟩
theorem rule_d4ffc7ba2a70_6 (e : Evidence) :
    completed check_d4ffc7ba2a70_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4ffc7ba2a70_6.scope = .yes ∧
    e.identity check_d4ffc7ba2a70_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4ffc7ba2a70_6.office check_d4ffc7ba2a70_6.task = .yes ∧
    e.recorded check_d4ffc7ba2a70_6.office check_d4ffc7ba2a70_6.task = .yes ∧ routeCheck check_d4ffc7ba2a70_6.route e = .yes :=
  completed_iff check_d4ffc7ba2a70_6 e
example : tests check_d4ffc7ba2a70_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第十六条（节选）　人事和农业行政主管部门对农业技术推广人员应按国家有关规定，评定技术职称，聘任技术职务。
指定主体实际经办的核对
-/
def check_207bebde888f_16 : Rule :=
  ⟨"人事和农业行政主管部门", "人事和农业行政主管部门", "对农业技术推广人员应按国家有关规定，评定技术职称，聘任技术职务", .routine⟩
theorem rule_207bebde888f_16 (e : Evidence) :
    completed check_207bebde888f_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_207bebde888f_16.scope = .yes ∧
    e.identity check_207bebde888f_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_207bebde888f_16.office check_207bebde888f_16.task = .yes ∧
    e.recorded check_207bebde888f_16.office check_207bebde888f_16.task = .yes ∧ routeCheck check_207bebde888f_16.route e = .yes :=
  completed_iff check_207bebde888f_16 e
example : tests check_207bebde888f_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第十三条（节选）　县乡两级人民代表大会代表名额，由本级选举委员会根据本行政区域所辖各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
指定主体实际经办的核对
-/
def check_1e09e07284c3_13 : Rule :=
  ⟨"县乡两级人民代表大会代表名额，由", "本级选举委员会", "根据本行政区域所辖各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配", .routine⟩
theorem rule_1e09e07284c3_13 (e : Evidence) :
    completed check_1e09e07284c3_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_1e09e07284c3_13.scope = .yes ∧
    e.identity check_1e09e07284c3_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1e09e07284c3_13.office check_1e09e07284c3_13.task = .yes ∧
    e.recorded check_1e09e07284c3_13.office check_1e09e07284c3_13.task = .yes ∧ routeCheck check_1e09e07284c3_13.route e = .yes :=
  completed_iff check_1e09e07284c3_13 e
example : tests check_1e09e07284c3_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第五十条（节选）　选举结束，由选举委员会根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和本细则的规定，确认选举是否有效，公布当选代表名单。
指定主体实际经办的核对
-/
def check_1e09e07284c3_50 : Rule :=
  ⟨"选举结束，由", "选举委员会", "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和本细则的规定，确认选举是否有效，公布当选代表名单", .routine⟩
theorem rule_1e09e07284c3_50 (e : Evidence) :
    completed check_1e09e07284c3_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_1e09e07284c3_50.scope = .yes ∧
    e.identity check_1e09e07284c3_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1e09e07284c3_50.office check_1e09e07284c3_50.task = .yes ∧
    e.recorded check_1e09e07284c3_50.office check_1e09e07284c3_50.task = .yes ∧ routeCheck check_1e09e07284c3_50.route e = .yes :=
  completed_iff check_1e09e07284c3_50 e
example : tests check_1e09e07284c3_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第五条（节选）　省、设区的市人民政府生态环境主管部门对本行政区域固体废物污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_0655d78b77ae_5 : Rule :=
  ⟨"省、设区的市人民政府生态环境主管部门", "省、设区的市人民政府生态环境主管部门", "对本行政区域固体废物污染防治工作实施统一监督管理", .routine⟩
theorem rule_0655d78b77ae_5 (e : Evidence) :
    completed check_0655d78b77ae_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0655d78b77ae_5.scope = .yes ∧
    e.identity check_0655d78b77ae_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0655d78b77ae_5.office check_0655d78b77ae_5.task = .yes ∧
    e.recorded check_0655d78b77ae_5.office check_0655d78b77ae_5.task = .yes ∧ routeCheck check_0655d78b77ae_5.route e = .yes :=
  completed_iff check_0655d78b77ae_5 e
example : tests check_0655d78b77ae_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第七十二条（节选）　省人民代表大会常务委员会对地方性法规作出的解释同地方性法规具有同等效力。
指定主体实际经办的核对
-/
def check_0a3ad8d73c99_72 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "对地方性法规作出的解释同地方性法规具有同等效力", .routine⟩
theorem rule_0a3ad8d73c99_72 (e : Evidence) :
    completed check_0a3ad8d73c99_72 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a3ad8d73c99_72.scope = .yes ∧
    e.identity check_0a3ad8d73c99_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a3ad8d73c99_72.office check_0a3ad8d73c99_72.task = .yes ∧
    e.recorded check_0a3ad8d73c99_72.office check_0a3ad8d73c99_72.task = .yes ∧ routeCheck check_0a3ad8d73c99_72.route e = .yes :=
  completed_iff check_0a3ad8d73c99_72 e
example : tests check_0a3ad8d73c99_72 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第七十五条（节选）　省人民代表大会常务委员会设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务。
指定主体实际经办的核对
-/
def check_0a3ad8d73c99_75 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "设立地方立法研究服务基地、聘请专家顾问，注重发挥其作用和专业优势，为地方立法提供智力支持和咨询服务", .routine⟩
theorem rule_0a3ad8d73c99_75 (e : Evidence) :
    completed check_0a3ad8d73c99_75 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a3ad8d73c99_75.scope = .yes ∧
    e.identity check_0a3ad8d73c99_75.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a3ad8d73c99_75.office check_0a3ad8d73c99_75.task = .yes ∧
    e.recorded check_0a3ad8d73c99_75.office check_0a3ad8d73c99_75.task = .yes ∧ routeCheck check_0a3ad8d73c99_75.route e = .yes :=
  completed_iff check_0a3ad8d73c99_75 e
example : tests check_0a3ad8d73c99_75 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五十一条（节选）　省人民政府根据需要依法决定设立劳动人事争议仲裁委员会，设区的市、县（市、区）人民政府根据需要依法指导设立农村土地承包仲裁委员会，及时化解劳动人事争议和农村土地承包经营纠纷。
指定主体实际经办的核对
-/
def check_9c7edd3960be_51 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据需要依法决定设立劳动人事争议仲裁委员会，设区的市、县（市、区）人民政府根据需要依法指导设立农村土地承包仲裁委员会，及时化解劳动人事争议和农村土地承包经营纠纷", .routine⟩
theorem rule_9c7edd3960be_51 (e : Evidence) :
    completed check_9c7edd3960be_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c7edd3960be_51.scope = .yes ∧
    e.identity check_9c7edd3960be_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c7edd3960be_51.office check_9c7edd3960be_51.task = .yes ∧
    e.recorded check_9c7edd3960be_51.office check_9c7edd3960be_51.task = .yes ∧ routeCheck check_9c7edd3960be_51.route e = .yes :=
  completed_iff check_9c7edd3960be_51 e
example : tests check_9c7edd3960be_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第三十五条（节选）　网信部门依照法律、行政法规的规定，负责统筹协调网络数据安全和相关监督管理工作。
指定主体实际经办的核对
-/
def check_039a7bf182e0_35 : Rule :=
  ⟨"网信部门", "网信部门", "依照法律、行政法规的规定，负责统筹协调网络数据安全和相关监督管理工作", .routine⟩
theorem rule_039a7bf182e0_35 (e : Evidence) :
    completed check_039a7bf182e0_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_039a7bf182e0_35.scope = .yes ∧
    e.identity check_039a7bf182e0_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_039a7bf182e0_35.office check_039a7bf182e0_35.task = .yes ∧
    e.recorded check_039a7bf182e0_35.office check_039a7bf182e0_35.task = .yes ∧ routeCheck check_039a7bf182e0_35.route e = .yes :=
  completed_iff check_039a7bf182e0_35 e
example : tests check_039a7bf182e0_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第十五条（节选）　各级工会建立经费审查委员会。
指定主体实际经办的核对
-/
def check_b99f33e7e036_15 : Rule :=
  ⟨"各级工会", "各级工会", "建立经费审查委员会", .routine⟩
theorem rule_b99f33e7e036_15 (e : Evidence) :
    completed check_b99f33e7e036_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_b99f33e7e036_15.scope = .yes ∧
    e.identity check_b99f33e7e036_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b99f33e7e036_15.office check_b99f33e7e036_15.task = .yes ∧
    e.recorded check_b99f33e7e036_15.office check_b99f33e7e036_15.task = .yes ∧ routeCheck check_b99f33e7e036_15.route e = .yes :=
  completed_iff check_b99f33e7e036_15 e
example : tests check_b99f33e7e036_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第十三条（节选）　申办残疾人证，免交残疾鉴定费和工本费，所需经费由财政负担。
指定主体实际经办的核对
-/
def check_e6aa27b1e2a6_13 : Rule :=
  ⟨"申办残疾人证，免交残疾鉴定费和工本费，所需经费由", "财政", "负担", .routine⟩
theorem rule_e6aa27b1e2a6_13 (e : Evidence) :
    completed check_e6aa27b1e2a6_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6aa27b1e2a6_13.scope = .yes ∧
    e.identity check_e6aa27b1e2a6_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6aa27b1e2a6_13.office check_e6aa27b1e2a6_13.task = .yes ∧
    e.recorded check_e6aa27b1e2a6_13.office check_e6aa27b1e2a6_13.task = .yes ∧ routeCheck check_e6aa27b1e2a6_13.route e = .yes :=
  completed_iff check_e6aa27b1e2a6_13 e
example : tests check_e6aa27b1e2a6_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第二十六条（节选）　省人民政府渔业行政主管部门按照统一规划设立海珍品增养殖区，并加强对海珍品增养殖区的监督管理。
指定主体实际经办的核对
-/
def check_18009cbf8e22_26 : Rule :=
  ⟨"省人民政府渔业行政主管部门", "省人民政府渔业行政主管部门", "按照统一规划设立海珍品增养殖区，并加强对海珍品增养殖区的监督管理", .routine⟩
theorem rule_18009cbf8e22_26 (e : Evidence) :
    completed check_18009cbf8e22_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_18009cbf8e22_26.scope = .yes ∧
    e.identity check_18009cbf8e22_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_18009cbf8e22_26.office check_18009cbf8e22_26.task = .yes ∧
    e.recorded check_18009cbf8e22_26.office check_18009cbf8e22_26.task = .yes ∧ routeCheck check_18009cbf8e22_26.route e = .yes :=
  completed_iff check_18009cbf8e22_26 e
example : tests check_18009cbf8e22_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第五条（节选）　工会依法对矿山安全生产工作进行民主监督，维护职工合法权益。
指定主体实际经办的核对
-/
def check_79f283f17670_5 : Rule :=
  ⟨"工会", "工会", "依法对矿山安全生产工作进行民主监督，维护职工合法权益", .routine⟩
theorem rule_79f283f17670_5 (e : Evidence) :
    completed check_79f283f17670_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_79f283f17670_5.scope = .yes ∧
    e.identity check_79f283f17670_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_79f283f17670_5.office check_79f283f17670_5.task = .yes ∧
    e.recorded check_79f283f17670_5.office check_79f283f17670_5.task = .yes ∧ routeCheck check_79f283f17670_5.route e = .yes :=
  completed_iff check_79f283f17670_5 e
example : tests check_79f283f17670_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第六十条（节选）　审计机关和财政、人力资源社会保障部门依法对就业专项资金的管理和使用情况进行监督检查。
指定主体实际经办的核对
-/
def check_b44000a27e24_60 : Rule :=
  ⟨"审计机关和财政、人力资源社会保障部门", "审计机关和财政、人力资源社会保障部门", "依法对就业专项资金的管理和使用情况进行监督检查", .routine⟩
theorem rule_b44000a27e24_60 (e : Evidence) :
    completed check_b44000a27e24_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_b44000a27e24_60.scope = .yes ∧
    e.identity check_b44000a27e24_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b44000a27e24_60.office check_b44000a27e24_60.task = .yes ∧
    e.recorded check_b44000a27e24_60.office check_b44000a27e24_60.task = .yes ∧ routeCheck check_b44000a27e24_60.route e = .yes :=
  completed_iff check_b44000a27e24_60 e
example : tests check_b44000a27e24_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第四条（节选）　对在征兵工作中表现突出的个人和成绩显著的单位，由当地人民政府或者主管部门给予表彰奖励。
指定主体实际经办的核对
-/
def check_75da99fbd1ba_4 : Rule :=
  ⟨"对在征兵工作中表现突出的个人和成绩显著的单位，由", "当地人民政府或者主管部门", "给予表彰奖励", .routine⟩
theorem rule_75da99fbd1ba_4 (e : Evidence) :
    completed check_75da99fbd1ba_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_75da99fbd1ba_4.scope = .yes ∧
    e.identity check_75da99fbd1ba_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_75da99fbd1ba_4.office check_75da99fbd1ba_4.task = .yes ∧
    e.recorded check_75da99fbd1ba_4.office check_75da99fbd1ba_4.task = .yes ∧ routeCheck check_75da99fbd1ba_4.route e = .yes :=
  completed_iff check_75da99fbd1ba_4 e
example : tests check_75da99fbd1ba_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第八条（节选）　机关、团体、企业事业单位和其他社会组织根据法治宣传教育规划，制定本单位年度工作计划，明确专职或者兼职工作人员，结合工作职能和特点开展法治宣传教育。
指定主体实际经办的核对
-/
def check_4a81bc7ce7e2_8 : Rule :=
  ⟨"机关、团体、企业事业单位和其他社会组织", "机关、团体、企业事业单位和其他社会组织", "根据法治宣传教育规划，制定本单位年度工作计划，明确专职或者兼职工作人员，结合工作职能和特点开展法治宣传教育", .routine⟩
theorem rule_4a81bc7ce7e2_8 (e : Evidence) :
    completed check_4a81bc7ce7e2_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a81bc7ce7e2_8.scope = .yes ∧
    e.identity check_4a81bc7ce7e2_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a81bc7ce7e2_8.office check_4a81bc7ce7e2_8.task = .yes ∧
    e.recorded check_4a81bc7ce7e2_8.office check_4a81bc7ce7e2_8.task = .yes ∧ routeCheck check_4a81bc7ce7e2_8.route e = .yes :=
  completed_iff check_4a81bc7ce7e2_8 e
example : tests check_4a81bc7ce7e2_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三十四条（节选）　生活垃圾主管部门会同有关部门，根据国家和省有关规定和要求，结合本地区人口、地域、生活垃圾产生量、处理目标等情况，组织编制本地区生活垃圾设施建设专项规划，统筹安排生活垃圾设施的布局、用地、规模和建设时序。
指定主体共同办理的核对
-/
def check_199caf521fb5_34 : Rule :=
  ⟨"生活垃圾主管部门", "生活垃圾主管部门", "会同有关部门，根据国家和省有关规定和要求，结合本地区人口、地域、生活垃圾产生量、处理目标等情况，组织编制本地区生活垃圾设施建设专项规划，统筹安排生活垃圾设施的布局、用地、规模和建设时序", .coordination⟩
theorem rule_199caf521fb5_34 (e : Evidence) :
    completed check_199caf521fb5_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_199caf521fb5_34.scope = .yes ∧
    e.identity check_199caf521fb5_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_199caf521fb5_34.office check_199caf521fb5_34.task = .yes ∧
    e.recorded check_199caf521fb5_34.office check_199caf521fb5_34.task = .yes ∧ routeCheck check_199caf521fb5_34.route e = .yes :=
  completed_iff check_199caf521fb5_34 e
example : tests check_199caf521fb5_34 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第六条（节选）　乡镇人民政府、街道办事处依照有关法律、法规的规定，协助做好管辖区域内管道保护的相关工作。
指定主体实际经办的核对
-/
def check_f8adb0b432aa_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "依照有关法律、法规的规定，协助做好管辖区域内管道保护的相关工作", .routine⟩
theorem rule_f8adb0b432aa_6 (e : Evidence) :
    completed check_f8adb0b432aa_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f8adb0b432aa_6.scope = .yes ∧
    e.identity check_f8adb0b432aa_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f8adb0b432aa_6.office check_f8adb0b432aa_6.task = .yes ∧
    e.recorded check_f8adb0b432aa_6.office check_f8adb0b432aa_6.task = .yes ∧ routeCheck check_f8adb0b432aa_6.route e = .yes :=
  completed_iff check_f8adb0b432aa_6 e
example : tests check_f8adb0b432aa_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第三条（节选）　税收保障工作坚持政府领导、财税主管、部门合作、社会协同、公众参与的原则。
指定主体实际经办的核对
-/
def check_9dc624140249_3 : Rule :=
  ⟨"税收保障工作坚持政府", "税收保障工作坚持政府", "领导、财税主管、部门合作、社会协同、公众参与的原则", .routine⟩
theorem rule_9dc624140249_3 (e : Evidence) :
    completed check_9dc624140249_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_9dc624140249_3.scope = .yes ∧
    e.identity check_9dc624140249_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9dc624140249_3.office check_9dc624140249_3.task = .yes ∧
    e.recorded check_9dc624140249_3.office check_9dc624140249_3.task = .yes ∧ routeCheck check_9dc624140249_3.route e = .yes :=
  completed_iff check_9dc624140249_3 e
example : tests check_9dc624140249_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第三十七条（节选）　省人民政府对能源消费实行有利于节能的价格政策，引导用能单位和个人节能。
指定主体实际经办的核对
-/
def check_62624f09fc8b_37 : Rule :=
  ⟨"省人民政府", "省人民政府", "对能源消费实行有利于节能的价格政策，引导用能单位和个人节能", .routine⟩
theorem rule_62624f09fc8b_37 (e : Evidence) :
    completed check_62624f09fc8b_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_62624f09fc8b_37.scope = .yes ∧
    e.identity check_62624f09fc8b_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_62624f09fc8b_37.office check_62624f09fc8b_37.task = .yes ∧
    e.recorded check_62624f09fc8b_37.office check_62624f09fc8b_37.task = .yes ∧ routeCheck check_62624f09fc8b_37.route e = .yes :=
  completed_iff check_62624f09fc8b_37 e
example : tests check_62624f09fc8b_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第八条（节选）　省人民政府财政部门对会计师事务所和资产评估、政府采购代理等机构的保持设立条件情况和执业质量等事项进行财政监督。
指定主体实际经办的核对
-/
def check_cd437c1825a7_8 : Rule :=
  ⟨"省人民政府财政部门", "省人民政府财政部门", "对会计师事务所和资产评估、政府采购代理等机构的保持设立条件情况和执业质量等事项进行财政监督", .routine⟩
theorem rule_cd437c1825a7_8 (e : Evidence) :
    completed check_cd437c1825a7_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_cd437c1825a7_8.scope = .yes ∧
    e.identity check_cd437c1825a7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cd437c1825a7_8.office check_cd437c1825a7_8.task = .yes ∧
    e.recorded check_cd437c1825a7_8.office check_cd437c1825a7_8.task = .yes ∧ routeCheck check_cd437c1825a7_8.route e = .yes :=
  completed_iff check_cd437c1825a7_8 e
example : tests check_cd437c1825a7_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第二十三条（节选）　城市公共汽（电）车客运线路运营权实行期限制，具体期限由设区的市或者县（市、区）人民政府确定。
指定主体实际经办的核对
-/
def check_9086c9792e3b_23 : Rule :=
  ⟨"城市公共汽（电）车客运线路运营权实行期限制，具体期限由", "设区的市或者县（市、区）人民政府", "确定", .routine⟩
theorem rule_9086c9792e3b_23 (e : Evidence) :
    completed check_9086c9792e3b_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_9086c9792e3b_23.scope = .yes ∧
    e.identity check_9086c9792e3b_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9086c9792e3b_23.office check_9086c9792e3b_23.task = .yes ∧
    e.recorded check_9086c9792e3b_23.office check_9086c9792e3b_23.task = .yes ∧ routeCheck check_9086c9792e3b_23.route e = .yes :=
  completed_iff check_9086c9792e3b_23 e
example : tests check_9086c9792e3b_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第二十七条（节选）　出租汽车客运经营权实行期限制，具体期限由设区的市或者县（市、区）人民政府确定。
指定主体实际经办的核对
-/
def check_9086c9792e3b_27 : Rule :=
  ⟨"出租汽车客运经营权实行期限制，具体期限由", "设区的市或者县（市、区）人民政府", "确定", .routine⟩
theorem rule_9086c9792e3b_27 (e : Evidence) :
    completed check_9086c9792e3b_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_9086c9792e3b_27.scope = .yes ∧
    e.identity check_9086c9792e3b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9086c9792e3b_27.office check_9086c9792e3b_27.task = .yes ∧
    e.recorded check_9086c9792e3b_27.office check_9086c9792e3b_27.task = .yes ∧ routeCheck check_9086c9792e3b_27.route e = .yes :=
  completed_iff check_9086c9792e3b_27 e
example : tests check_9086c9792e3b_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第二十二条（节选）　省卫生行政部门制定组织库的设置和审查标准，并对组织库实行定期检查。
指定主体实际经办的核对
-/
def check_f5adfa62d31a_22 : Rule :=
  ⟨"省卫生行政部门", "省卫生行政部门", "制定组织库的设置和审查标准，并对组织库实行定期检查", .routine⟩
theorem rule_f5adfa62d31a_22 (e : Evidence) :
    completed check_f5adfa62d31a_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_f5adfa62d31a_22.scope = .yes ∧
    e.identity check_f5adfa62d31a_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f5adfa62d31a_22.office check_f5adfa62d31a_22.task = .yes ∧
    e.recorded check_f5adfa62d31a_22.office check_f5adfa62d31a_22.task = .yes ∧ routeCheck check_f5adfa62d31a_22.route e = .yes :=
  completed_iff check_f5adfa62d31a_22 e
example : tests check_f5adfa62d31a_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第二十九条（节选）　黄河防汛抢险动用国家储备物资，由各级黄河河务部门按照规定权限调拨。
指定主体实际经办的核对
-/
def check_cf0311615987_29 : Rule :=
  ⟨"黄河防汛抢险动用国家储备物资，由", "各级黄河河务部门", "按照规定权限调拨", .routine⟩
theorem rule_cf0311615987_29 (e : Evidence) :
    completed check_cf0311615987_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_cf0311615987_29.scope = .yes ∧
    e.identity check_cf0311615987_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cf0311615987_29.office check_cf0311615987_29.task = .yes ∧
    e.recorded check_cf0311615987_29.office check_cf0311615987_29.task = .yes ∧ routeCheck check_cf0311615987_29.route e = .yes :=
  completed_iff check_cf0311615987_29 e
example : tests check_cf0311615987_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

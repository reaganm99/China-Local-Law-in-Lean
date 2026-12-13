import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第七十二条（节选）　相关行政主管部门应当按照规定及时共享脱敏后的业主名册等信息。
适用语境与履行义务
-/
def check_0d36b2fd5de1_72 : Rule :=
  ⟨"相关行政主管部门", "相关行政主管部门", "", "按照规定及时共享脱敏后的业主名册等信息", .duty⟩
theorem rule_0d36b2fd5de1_72 (e : Evidence) :
    review check_0d36b2fd5de1_72 e = outcome check_0d36b2fd5de1_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d36b2fd5de1_72.context = .yes ∧ e.party check_0d36b2fd5de1_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d36b2fd5de1_72.action = .yes ∧ qualification check_0d36b2fd5de1_72 e = .yes :=
  review_iff check_0d36b2fd5de1_72 e
example : tests check_0d36b2fd5de1_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第四条（节选）　国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工应当按时、足额缴存住房公积金。
适用语境与履行义务
-/
def check_3bb4f3e4859a_4 : Rule :=
  ⟨"国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工", "国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工", "", "按时、足额缴存住房公积金", .duty⟩
theorem rule_3bb4f3e4859a_4 (e : Evidence) :
    review check_3bb4f3e4859a_4 e = outcome check_3bb4f3e4859a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bb4f3e4859a_4.context = .yes ∧ e.party check_3bb4f3e4859a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bb4f3e4859a_4.action = .yes ∧ qualification check_3bb4f3e4859a_4 e = .yes :=
  review_iff check_3bb4f3e4859a_4 e
example : tests check_3bb4f3e4859a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第十五条（节选）　养犬登记应当遵循便民原则。
适用语境与履行义务
-/
def check_7856588b0f28_15 : Rule :=
  ⟨"养犬登记", "养犬登记", "", "遵循便民原则", .duty⟩
theorem rule_7856588b0f28_15 (e : Evidence) :
    review check_7856588b0f28_15 e = outcome check_7856588b0f28_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7856588b0f28_15.context = .yes ∧ e.party check_7856588b0f28_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7856588b0f28_15.action = .yes ∧ qualification check_7856588b0f28_15 e = .yes :=
  review_iff check_7856588b0f28_15 e
example : tests check_7856588b0f28_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第二十六条（节选）　重点管理区养犬应当按年度缴纳养犬管理费。
适用语境与履行义务
-/
def check_7856588b0f28_26 : Rule :=
  ⟨"重点管理区养犬", "重点管理区养犬", "", "按年度缴纳养犬管理费", .duty⟩
theorem rule_7856588b0f28_26 (e : Evidence) :
    review check_7856588b0f28_26 e = outcome check_7856588b0f28_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7856588b0f28_26.context = .yes ∧ e.party check_7856588b0f28_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7856588b0f28_26.action = .yes ∧ qualification check_7856588b0f28_26 e = .yes :=
  review_iff check_7856588b0f28_26 e
example : tests check_7856588b0f28_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第十一条（节选）　编制国土空间规划应当体现战略性、科学性、协调性和操作性，与国民经济和社会发展规划相衔接，明确空间格局、用途管制、实施措施等要求，深化落实主体功能区战略，科学布局农业、生态、城镇等功能空间，划定落实耕地和永久基本农田、生态保护红线、城镇开发边界等控制线，统筹产业发展目标与资源环境承载能力，平衡国土空间开发、保护、利用、修复，实现空间资源集约高效利用。
适用语境与履行义务
-/
def check_569a40208a01_11 : Rule :=
  ⟨"编制国土空间规划", "编制国土空间规划", "", "体现战略性、科学性、协调性和操作性，与国民经济和社会发展规划相衔接，明确空间格局、用途管制、实施措施等要求，深化落实主体功能区战略，科学布局农业、生态、城镇等功能空间，划定落实耕地和永久基本农田、生态保护红线、城镇开发边界等控制线，统筹产业发展目标与资源环境承载能力，平衡国土空间开发、保护、利用、修复，实现空间资源集约高效利用", .duty⟩
theorem rule_569a40208a01_11 (e : Evidence) :
    review check_569a40208a01_11 e = outcome check_569a40208a01_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_569a40208a01_11.context = .yes ∧ e.party check_569a40208a01_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_569a40208a01_11.action = .yes ∧ qualification check_569a40208a01_11 e = .yes :=
  review_iff check_569a40208a01_11 e
example : tests check_569a40208a01_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十六条（节选）　用人单位不得采取不合理的调岗、降薪等方式，逼迫或者变相逼迫孕期女职工离职。
适用语境与禁止行为
-/
def check_b4f23f7b5c93_36 : Rule :=
  ⟨"用人单位", "用人单位", "", "采取不合理的调岗、降薪等方式，逼迫或者变相逼迫孕期女职工离职", .ban⟩
theorem rule_b4f23f7b5c93_36 (e : Evidence) :
    review check_b4f23f7b5c93_36 e = outcome check_b4f23f7b5c93_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4f23f7b5c93_36.context = .yes ∧ e.party check_b4f23f7b5c93_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4f23f7b5c93_36.action = .yes ∧ qualification check_b4f23f7b5c93_36 e = .yes :=
  review_iff check_b4f23f7b5c93_36 e
example : tests check_b4f23f7b5c93_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第十三条（节选）　安全生产委员会至少每季度召开一次会议，会议应当有书面记录。
适用语境与履行义务
-/
def check_6ccc1caf355f_13 : Rule :=
  ⟨"安全生产委员会至少每季度召开一次会议", "会议", "", "有书面记录", .duty⟩
theorem rule_6ccc1caf355f_13 (e : Evidence) :
    review check_6ccc1caf355f_13 e = outcome check_6ccc1caf355f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_13.context = .yes ∧ e.party check_6ccc1caf355f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_13.action = .yes ∧ qualification check_6ccc1caf355f_13 e = .yes :=
  review_iff check_6ccc1caf355f_13 e
example : tests check_6ccc1caf355f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十三条（节选）　生产经营单位应当将安全评价报告和整改方案落实情况及时报送负有安全生产监督管理职责的部门。
适用语境与履行义务
-/
def check_6ccc1caf355f_33 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "将安全评价报告和整改方案落实情况及时报送负有安全生产监督管理职责的部门", .duty⟩
theorem rule_6ccc1caf355f_33 (e : Evidence) :
    review check_6ccc1caf355f_33 e = outcome check_6ccc1caf355f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_33.context = .yes ∧ e.party check_6ccc1caf355f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_33.action = .yes ∧ qualification check_6ccc1caf355f_33 e = .yes :=
  review_iff check_6ccc1caf355f_33 e
example : tests check_6ccc1caf355f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十五条（节选）　发包方、出租方应当对承包方、承租方的安全生产工作进行统一协调和管理。
适用语境与履行义务
-/
def check_6ccc1caf355f_35 : Rule :=
  ⟨"发包方、出租方", "发包方、出租方", "", "对承包方、承租方的安全生产工作进行统一协调和管理", .duty⟩
theorem rule_6ccc1caf355f_35 (e : Evidence) :
    review check_6ccc1caf355f_35 e = outcome check_6ccc1caf355f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_35.context = .yes ∧ e.party check_6ccc1caf355f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_35.action = .yes ∧ qualification check_6ccc1caf355f_35 e = .yes :=
  review_iff check_6ccc1caf355f_35 e
example : tests check_6ccc1caf355f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第四十九条（节选）　生产经营单位不得因其内部人员的举报行为，采用降低其工资、福利等待遇或者解除、变更劳动合同等方式对举报人进行打击报复。
适用语境与禁止行为
-/
def check_6ccc1caf355f_49 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "因其内部人员的举报行为，采用降低其工资、福利等待遇或者解除、变更劳动合同等方式对举报人进行打击报复", .ban⟩
theorem rule_6ccc1caf355f_49 (e : Evidence) :
    review check_6ccc1caf355f_49 e = outcome check_6ccc1caf355f_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_49.context = .yes ∧ e.party check_6ccc1caf355f_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_49.action = .yes ∧ qualification check_6ccc1caf355f_49 e = .yes :=
  review_iff check_6ccc1caf355f_49 e
example : tests check_6ccc1caf355f_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第十条（节选）　房屋使用人、管理人应当配合房屋所有权人履行房屋使用安全责任。
适用语境与履行义务
-/
def check_6d2f56e34b06_10 : Rule :=
  ⟨"房屋使用人、管理人", "房屋使用人、管理人", "", "配合房屋所有权人履行房屋使用安全责任", .duty⟩
theorem rule_6d2f56e34b06_10 (e : Evidence) :
    review check_6d2f56e34b06_10 e = outcome check_6d2f56e34b06_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d2f56e34b06_10.context = .yes ∧ e.party check_6d2f56e34b06_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d2f56e34b06_10.action = .yes ∧ qualification check_6d2f56e34b06_10 e = .yes :=
  review_iff check_6d2f56e34b06_10 e
example : tests check_6d2f56e34b06_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第四十四条（节选）　环境保护行政主管部门应当配合排水行政主管部门建立数据共享机制，实现对直接或者间接向水体排放污染物的企业事业单位和其他生产经营者相关监测数据共享。
适用语境与履行义务
-/
def check_6c0d80ebec7c_44 : Rule :=
  ⟨"环境保护行政主管部门", "环境保护行政主管部门", "", "配合排水行政主管部门建立数据共享机制，实现对直接或者间接向水体排放污染物的企业事业单位和其他生产经营者相关监测数据共享", .duty⟩
theorem rule_6c0d80ebec7c_44 (e : Evidence) :
    review check_6c0d80ebec7c_44 e = outcome check_6c0d80ebec7c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c0d80ebec7c_44.context = .yes ∧ e.party check_6c0d80ebec7c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c0d80ebec7c_44.action = .yes ∧ qualification check_6c0d80ebec7c_44 e = .yes :=
  review_iff check_6c0d80ebec7c_44 e
example : tests check_6c0d80ebec7c_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第八条（节选）　关心下一代工作委员会（以下称关工委）、科学技术协会以及有关社会组织应当协助市、区人民政府以及有关国家机关做好未成年人保护工作。
适用语境与履行义务
-/
def check_5e2eff7eb2ce_8 : Rule :=
  ⟨"关心下一代工作委员会（以下称关工委）、科学技术协会以及有关社会组织", "关心下一代工作委员会（以下称关工委）、科学技术协会以及有关社会组织", "", "协助市、区人民政府以及有关国家机关做好未成年人保护工作", .duty⟩
theorem rule_5e2eff7eb2ce_8 (e : Evidence) :
    review check_5e2eff7eb2ce_8 e = outcome check_5e2eff7eb2ce_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e2eff7eb2ce_8.context = .yes ∧ e.party check_5e2eff7eb2ce_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e2eff7eb2ce_8.action = .yes ∧ qualification check_5e2eff7eb2ce_8 e = .yes :=
  review_iff check_5e2eff7eb2ce_8 e
example : tests check_5e2eff7eb2ce_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第十七条（节选）　林地依法转为建设用地，用地单位应当认真履行林木管护责任，加强火源管理。
适用语境与履行义务
-/
def check_70f6535ed6b5_17 : Rule :=
  ⟨"林地依法转为建设用地", "用地单位", "", "认真履行林木管护责任，加强火源管理", .duty⟩
theorem rule_70f6535ed6b5_17 (e : Evidence) :
    review check_70f6535ed6b5_17 e = outcome check_70f6535ed6b5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_70f6535ed6b5_17.context = .yes ∧ e.party check_70f6535ed6b5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70f6535ed6b5_17.action = .yes ∧ qualification check_70f6535ed6b5_17 e = .yes :=
  review_iff check_70f6535ed6b5_17 e
example : tests check_70f6535ed6b5_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第三十三条（节选）　居住建筑的节能改造应当尊重建筑所有权人意愿，逐步实施。
适用语境与履行义务
-/
def check_4ac63fd6c002_33 : Rule :=
  ⟨"居住建筑的节能改造", "居住建筑的节能改造", "", "尊重建筑所有权人意愿，逐步实施", .duty⟩
theorem rule_4ac63fd6c002_33 (e : Evidence) :
    review check_4ac63fd6c002_33 e = outcome check_4ac63fd6c002_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ac63fd6c002_33.context = .yes ∧ e.party check_4ac63fd6c002_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ac63fd6c002_33.action = .yes ∧ qualification check_4ac63fd6c002_33 e = .yes :=
  review_iff check_4ac63fd6c002_33 e
example : tests check_4ac63fd6c002_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十二条（节选）　区人民政府和江北新区管理机构，镇人民政府、街道办事处应当对水库集水区域内的产业结构进行优化调整，加强水库集水区域环境保护基础设施建设，逐步扩大集水区域截污管网覆盖面，实现雨水、污水分流，配备生活污水、垃圾收集设施，并进行集中处理。
适用语境与履行义务
-/
def check_92795730f937_22 : Rule :=
  ⟨"区人民政府和江北新区管理机构", "镇人民政府、街道办事处", "", "对水库集水区域内的产业结构进行优化调整，加强水库集水区域环境保护基础设施建设，逐步扩大集水区域截污管网覆盖面，实现雨水、污水分流，配备生活污水、垃圾收集设施，并进行集中处理", .duty⟩
theorem rule_92795730f937_22 (e : Evidence) :
    review check_92795730f937_22 e = outcome check_92795730f937_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_92795730f937_22.context = .yes ∧ e.party check_92795730f937_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92795730f937_22.action = .yes ∧ qualification check_92795730f937_22 e = .yes :=
  review_iff check_92795730f937_22 e
example : tests check_92795730f937_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第三条（节选）　水环境保护应当坚持政府主导、公众参与，预防为主、防治结合，控源截污、系统治理，分级保护、分类管理，严格控制并削减水污染物排放总量，优先保护饮用水水源，推进水生态治理工程建设，预防、控制和减少水环境污染和生态破坏。
适用语境与履行义务
-/
def check_ef787242ea2c_3 : Rule :=
  ⟨"水环境保护", "水环境保护", "", "坚持政府主导、公众参与，预防为主、防治结合，控源截污、系统治理，分级保护、分类管理，严格控制并削减水污染物排放总量，优先保护饮用水水源，推进水生态治理工程建设，预防、控制和减少水环境污染和生态破坏", .duty⟩
theorem rule_ef787242ea2c_3 (e : Evidence) :
    review check_ef787242ea2c_3 e = outcome check_ef787242ea2c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef787242ea2c_3.context = .yes ∧ e.party check_ef787242ea2c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef787242ea2c_3.action = .yes ∧ qualification check_ef787242ea2c_3 e = .yes :=
  review_iff check_ef787242ea2c_3 e
example : tests check_ef787242ea2c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第十九条（节选）　开发区、工业园区（工业集中区）应当配套建设污水集中处理设施和污水管网。
适用语境与履行义务
-/
def check_ef787242ea2c_19 : Rule :=
  ⟨"开发区、工业园区（工业集中区）", "开发区、工业园区（工业集中区）", "", "配套建设污水集中处理设施和污水管网", .duty⟩
theorem rule_ef787242ea2c_19 (e : Evidence) :
    review check_ef787242ea2c_19 e = outcome check_ef787242ea2c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef787242ea2c_19.context = .yes ∧ e.party check_ef787242ea2c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef787242ea2c_19.action = .yes ∧ qualification check_ef787242ea2c_19 e = .yes :=
  review_iff check_ef787242ea2c_19 e
example : tests check_ef787242ea2c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三十九条（节选）　宾馆、饭店厨房油烟气管道以及大型商业综合体共用油烟气管道应当每季度至少清洗一次，并建立油烟气管道清洗记录。
适用语境与履行义务
-/
def check_46663b52e1c9_39 : Rule :=
  ⟨"宾馆、饭店厨房油烟气管道以及大型商业综合体共用油烟气管道", "宾馆、饭店厨房油烟气管道以及大型商业综合体共用油烟气管道", "", "每季度至少清洗一次，并建立油烟气管道清洗记录", .duty⟩
theorem rule_46663b52e1c9_39 (e : Evidence) :
    review check_46663b52e1c9_39 e = outcome check_46663b52e1c9_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_39.context = .yes ∧ e.party check_46663b52e1c9_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_39.action = .yes ∧ qualification check_46663b52e1c9_39 e = .yes :=
  review_iff check_46663b52e1c9_39 e
example : tests check_46663b52e1c9_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第十六条（节选）　一般湿地名录应当明确湿地的名称、面积、保护范围、主管部门、管护责任单位等事项。
适用语境与履行义务
-/
def check_917950f65257_16 : Rule :=
  ⟨"一般湿地名录", "一般湿地名录", "", "明确湿地的名称、面积、保护范围、主管部门、管护责任单位等事项", .duty⟩
theorem rule_917950f65257_16 (e : Evidence) :
    review check_917950f65257_16 e = outcome check_917950f65257_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_917950f65257_16.context = .yes ∧ e.party check_917950f65257_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_917950f65257_16.action = .yes ∧ qualification check_917950f65257_16 e = .yes :=
  review_iff check_917950f65257_16 e
example : tests check_917950f65257_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第二十九条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当采取措施，根据分类管理原则，鼓励、引导湿地周边区域的单位和个人依法、科学利用湿地资源，适度控制种植养殖等湿地利用规模。
适用语境与履行义务
-/
def check_917950f65257_29 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构及其有关部门", "市、区人民政府和江北新区管理机构及其有关部门", "", "采取措施，根据分类管理原则，鼓励、引导湿地周边区域的单位和个人依法、科学利用湿地资源，适度控制种植养殖等湿地利用规模", .duty⟩
theorem rule_917950f65257_29 (e : Evidence) :
    review check_917950f65257_29 e = outcome check_917950f65257_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_917950f65257_29.context = .yes ∧ e.party check_917950f65257_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_917950f65257_29.action = .yes ∧ qualification check_917950f65257_29 e = .yes :=
  review_iff check_917950f65257_29 e
example : tests check_917950f65257_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第二十二条（节选）　血站应当向献血工作信息平台录入献血者及其亲属姓名、献血时间、献血量等信息，作为献血者及其亲属用血时核销相关费用的依据。
适用语境与履行义务
-/
def check_64ce80d6b047_22 : Rule :=
  ⟨"血站", "血站", "", "向献血工作信息平台录入献血者及其亲属姓名、献血时间、献血量等信息，作为献血者及其亲属用血时核销相关费用的依据", .duty⟩
theorem rule_64ce80d6b047_22 (e : Evidence) :
    review check_64ce80d6b047_22 e = outcome check_64ce80d6b047_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ce80d6b047_22.context = .yes ∧ e.party check_64ce80d6b047_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ce80d6b047_22.action = .yes ∧ qualification check_64ce80d6b047_22 e = .yes :=
  review_iff check_64ce80d6b047_22 e
example : tests check_64ce80d6b047_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二十三条（节选）　确定失信信息应当考虑社会信用主体违法、违约的主观意图、行为情节和危害后果。
适用语境与履行义务
-/
def check_515e0fb155dc_23 : Rule :=
  ⟨"确定失信信息", "确定失信信息", "", "考虑社会信用主体违法、违约的主观意图、行为情节和危害后果", .duty⟩
theorem rule_515e0fb155dc_23 (e : Evidence) :
    review check_515e0fb155dc_23 e = outcome check_515e0fb155dc_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_515e0fb155dc_23.context = .yes ∧ e.party check_515e0fb155dc_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_515e0fb155dc_23.action = .yes ∧ qualification check_515e0fb155dc_23 e = .yes :=
  review_iff check_515e0fb155dc_23 e
example : tests check_515e0fb155dc_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第五十四条（节选）　有关单位应当为志愿服务活动提供必要的场所和其他便利条件。
适用语境与履行义务
-/
def check_5567adcc145b_54 : Rule :=
  ⟨"有关单位", "有关单位", "", "为志愿服务活动提供必要的场所和其他便利条件", .duty⟩
theorem rule_5567adcc145b_54 (e : Evidence) :
    review check_5567adcc145b_54 e = outcome check_5567adcc145b_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_5567adcc145b_54.context = .yes ∧ e.party check_5567adcc145b_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5567adcc145b_54.action = .yes ∧ qualification check_5567adcc145b_54 e = .yes :=
  review_iff check_5567adcc145b_54 e
example : tests check_5567adcc145b_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第五十九条（节选）　政府有关部门应当按照法律、行政法规、国家和省有关规定，将网格化服务管理有关的业务信息、数据资料接入社区治理一体化平台，为网格化服务管理提供数据支撑。
适用语境与履行义务
-/
def check_5567adcc145b_59 : Rule :=
  ⟨"政府有关部门", "政府有关部门", "", "按照法律、行政法规、国家和省有关规定，将网格化服务管理有关的业务信息、数据资料接入社区治理一体化平台，为网格化服务管理提供数据支撑", .duty⟩
theorem rule_5567adcc145b_59 (e : Evidence) :
    review check_5567adcc145b_59 e = outcome check_5567adcc145b_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_5567adcc145b_59.context = .yes ∧ e.party check_5567adcc145b_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5567adcc145b_59.action = .yes ∧ qualification check_5567adcc145b_59 e = .yes :=
  review_iff check_5567adcc145b_59 e
example : tests check_5567adcc145b_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第十三条（节选）　已建设管廊且在廊内已预留管线位置的区域，预留管线应当全部入廊。
适用语境与履行义务
-/
def check_6713cf1183f8_13 : Rule :=
  ⟨"已建设管廊且在廊内已预留管线位置的区域", "预留管线", "", "全部入廊", .duty⟩
theorem rule_6713cf1183f8_13 (e : Evidence) :
    review check_6713cf1183f8_13 e = outcome check_6713cf1183f8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6713cf1183f8_13.context = .yes ∧ e.party check_6713cf1183f8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6713cf1183f8_13.action = .yes ∧ qualification check_6713cf1183f8_13 e = .yes :=
  review_iff check_6713cf1183f8_13 e
example : tests check_6713cf1183f8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第三十一条（节选）　相关单位应当给予协助和配合。
适用语境与履行义务
-/
def check_e3b6f3942ad4_31 : Rule :=
  ⟨"相关单位", "相关单位", "", "给予协助和配合", .duty⟩
theorem rule_e3b6f3942ad4_31 (e : Evidence) :
    review check_e3b6f3942ad4_31 e = outcome check_e3b6f3942ad4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3b6f3942ad4_31.context = .yes ∧ e.party check_e3b6f3942ad4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3b6f3942ad4_31.action = .yes ∧ qualification check_e3b6f3942ad4_31 e = .yes :=
  review_iff check_e3b6f3942ad4_31 e
example : tests check_e3b6f3942ad4_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第十六条（节选）　市红十字会应当将遗体接受单位名单向社会公布。
适用语境与履行义务
-/
def check_54df3155a453_16 : Rule :=
  ⟨"市红十字会", "市红十字会", "", "将遗体接受单位名单向社会公布", .duty⟩
theorem rule_54df3155a453_16 (e : Evidence) :
    review check_54df3155a453_16 e = outcome check_54df3155a453_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_54df3155a453_16.context = .yes ∧ e.party check_54df3155a453_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54df3155a453_16.action = .yes ∧ qualification check_54df3155a453_16 e = .yes :=
  review_iff check_54df3155a453_16 e
example : tests check_54df3155a453_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第十六条（节选）　红领巾广场、共青团路和忠魂亭由少先队员、共青团员和共产党员以捐赠、义务劳动等方式建造，是传承红色基因的重要标志和象征，受法律保护，任何单位和个人不得变更其名称和用途。
适用语境与禁止行为
-/
def check_3cadbf8f573a_16 : Rule :=
  ⟨"红领巾广场、共青团路和忠魂亭由少先队员、共青团员和共产党员以捐赠、义务劳动等方式建造，是传承红色基因的重要标志和象征，受法律保护", "任何单位和个人", "", "变更其名称和用途", .ban⟩
theorem rule_3cadbf8f573a_16 (e : Evidence) :
    review check_3cadbf8f573a_16 e = outcome check_3cadbf8f573a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cadbf8f573a_16.context = .yes ∧ e.party check_3cadbf8f573a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cadbf8f573a_16.action = .yes ∧ qualification check_3cadbf8f573a_16 e = .yes :=
  review_iff check_3cadbf8f573a_16 e
example : tests check_3cadbf8f573a_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

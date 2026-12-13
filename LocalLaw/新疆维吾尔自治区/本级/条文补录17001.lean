import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十一条（节选）　政务服务数据共享交换平台管理单位和行政机关应当加强网络安全防护，保障政务服务数据共享交换系统安全。
同一主体整组行为的履行义务
-/
def check_cd4ddf46377b_31 : Rule :=
  ⟨"本条适用范围与共同条件", "政务服务数据共享交换平台管理单位和行政机关", "", "加强网络安全防护，保障政务服务数据共享交换系统安全", .duty⟩
theorem rule_cd4ddf46377b_31 (e : Evidence) :
    review check_cd4ddf46377b_31 e = outcome check_cd4ddf46377b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_31.context = .yes ∧ e.party check_cd4ddf46377b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_31.action = .yes ∧ qualification check_cd4ddf46377b_31 e = .yes :=
  review_iff check_cd4ddf46377b_31 e
example : tests check_cd4ddf46377b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十三条（节选）　网络安全服务机构应当按照相关法律、法规和行业标准提供客观、公正的风险评估服务，并对其出具的网络安全风险评估报告承担相应的法律责任。
同一主体整组行为的履行义务
-/
def check_379f0cf36cae_13 : Rule :=
  ⟨"本条适用范围与共同条件", "网络安全服务机构", "", "按照相关法律、法规和行业标准提供客观、公正的风险评估服务，并对其出具的网络安全风险评估报告承担相应的法律责任", .duty⟩
theorem rule_379f0cf36cae_13 (e : Evidence) :
    review check_379f0cf36cae_13 e = outcome check_379f0cf36cae_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_379f0cf36cae_13.context = .yes ∧ e.party check_379f0cf36cae_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_379f0cf36cae_13.action = .yes ∧ qualification check_379f0cf36cae_13 e = .yes :=
  review_iff check_379f0cf36cae_13 e
example : tests check_379f0cf36cae_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十四条（节选）　网信部门应当会同公安机关加强网络安全服务机构的建设和管理，提升网络安全服务机构能力水平，发挥其在关键信息基础设施安全保护中的作用。
同一主体整组行为的履行义务
-/
def check_379f0cf36cae_14 : Rule :=
  ⟨"本条适用范围与共同条件", "网信部门", "", "会同公安机关加强网络安全服务机构的建设和管理，提升网络安全服务机构能力水平，发挥其在关键信息基础设施安全保护中的作用", .duty⟩
theorem rule_379f0cf36cae_14 (e : Evidence) :
    review check_379f0cf36cae_14 e = outcome check_379f0cf36cae_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_379f0cf36cae_14.context = .yes ∧ e.party check_379f0cf36cae_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_379f0cf36cae_14.action = .yes ∧ qualification check_379f0cf36cae_14 e = .yes :=
  review_iff check_379f0cf36cae_14 e
example : tests check_379f0cf36cae_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十八条（节选）　旅游景区（点）管理机构和经营者应当加强旅游安全管理，制定突发事件应急救援预案，配置旅游安全防护设施，并对游客流量、流向作出预测预报，及时采取控制和疏导措施。
同一主体整组行为的履行义务
-/
def check_f852ae56985f_28 : Rule :=
  ⟨"本条适用范围与共同条件", "旅游景区（点）管理机构和经营者", "", "加强旅游安全管理，制定突发事件应急救援预案，配置旅游安全防护设施，并对游客流量、流向作出预测预报，及时采取控制和疏导措施", .duty⟩
theorem rule_f852ae56985f_28 (e : Evidence) :
    review check_f852ae56985f_28 e = outcome check_f852ae56985f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_28.context = .yes ∧ e.party check_f852ae56985f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_28.action = .yes ∧ qualification check_f852ae56985f_28 e = .yes :=
  review_iff check_f852ae56985f_28 e
example : tests check_f852ae56985f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第四十一条（节选）　危险物品的生产、经营、储存单位以及矿山、金属冶炼、城市轨道交通运营、建筑施工单位，应当建立应急救援组织。
同一主体整组行为的履行义务
-/
def check_f852ae56985f_41 : Rule :=
  ⟨"本条适用范围与共同条件", "危险物品的生产、经营、储存单位以及矿山、金属冶炼、城市轨道交通运营、建筑施工单位", "", "建立应急救援组织", .duty⟩
theorem rule_f852ae56985f_41 (e : Evidence) :
    review check_f852ae56985f_41 e = outcome check_f852ae56985f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_41.context = .yes ∧ e.party check_f852ae56985f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_41.action = .yes ∧ qualification check_f852ae56985f_41 e = .yes :=
  review_iff check_f852ae56985f_41 e
example : tests check_f852ae56985f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第四十二条（节选）　生产安全事故发生后，生产经营单位、当地人民政府及负有安全生产监督管理职责的部门应当依法立即启动相关应急救援预案，采取有效措施，组织抢救，防止事故扩大。
同一主体整组行为的履行义务
-/
def check_f852ae56985f_42 : Rule :=
  ⟨"生产安全事故发生后", "生产经营单位、当地人民政府及负有安全生产监督管理职责的部门", "", "依法立即启动相关应急救援预案，采取有效措施，组织抢救，防止事故扩大", .duty⟩
theorem rule_f852ae56985f_42 (e : Evidence) :
    review check_f852ae56985f_42 e = outcome check_f852ae56985f_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_f852ae56985f_42.context = .yes ∧ e.party check_f852ae56985f_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f852ae56985f_42.action = .yes ∧ qualification check_f852ae56985f_42 e = .yes :=
  review_iff check_f852ae56985f_42 e
example : tests check_f852ae56985f_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十三条（节选）　县级以上人民政府应当加强科技成果转化人才培养引进，科学技术、教育等部门采取措施培养技术经纪人、技术经理人等；
同一主体整组行为的履行义务
-/
def check_949a73e321a1_13 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强科技成果转化人才培养引进，科学技术、教育等部门采取措施培养技术经纪人、技术经理人等", .duty⟩
theorem rule_949a73e321a1_13 (e : Evidence) :
    review check_949a73e321a1_13 e = outcome check_949a73e321a1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_949a73e321a1_13.context = .yes ∧ e.party check_949a73e321a1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_949a73e321a1_13.action = .yes ∧ qualification check_949a73e321a1_13 e = .yes :=
  review_iff check_949a73e321a1_13 e
example : tests check_949a73e321a1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十四条（节选）　从自治区外调入动物用于饲养、屠宰的，到达目的地后，调入动物的单位或者个人应当在二十四小时之内报告县级人民政府动物卫生监督机构。
同一主体整组行为的履行义务
-/
def check_63e1be03f22c_24 : Rule :=
  ⟨"从自治区外调入动物用于饲养、屠宰的，到达目的地后", "调入动物的单位或者个人", "", "在二十四小时之内报告县级人民政府动物卫生监督机构", .duty⟩
theorem rule_63e1be03f22c_24 (e : Evidence) :
    review check_63e1be03f22c_24 e = outcome check_63e1be03f22c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_63e1be03f22c_24.context = .yes ∧ e.party check_63e1be03f22c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63e1be03f22c_24.action = .yes ∧ qualification check_63e1be03f22c_24 e = .yes :=
  review_iff check_63e1be03f22c_24 e
example : tests check_63e1be03f22c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第九条（节选）　县级以上人民政府、承担国家安全战略物资储备任务的单位应当根据维护国家安全工作需要，加强装备、物资等配备，落实安全防范措施，建立健全装备、物资的筹措、转运、储备、管理与供应制度。
同一主体整组行为的履行义务
-/
def check_3eae60db6476_9 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府、承担国家安全战略物资储备任务的单位", "", "根据维护国家安全工作需要，加强装备、物资等配备，落实安全防范措施，建立健全装备、物资的筹措、转运、储备、管理与供应制度", .duty⟩
theorem rule_3eae60db6476_9 (e : Evidence) :
    review check_3eae60db6476_9 e = outcome check_3eae60db6476_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eae60db6476_9.context = .yes ∧ e.party check_3eae60db6476_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eae60db6476_9.action = .yes ∧ qualification check_3eae60db6476_9 e = .yes :=
  review_iff check_3eae60db6476_9 e
example : tests check_3eae60db6476_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十一条（节选）　高速公路、城市快速路管理机构应当保证高速公路、城市快速路安全防护设施的齐全有效。
同一主体整组行为的履行义务
-/
def check_bed1f4886268_41 : Rule :=
  ⟨"本条适用范围与共同条件", "高速公路、城市快速路管理机构", "", "保证高速公路、城市快速路安全防护设施的齐全有效", .duty⟩
theorem rule_bed1f4886268_41 (e : Evidence) :
    review check_bed1f4886268_41 e = outcome check_bed1f4886268_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_41.context = .yes ∧ e.party check_bed1f4886268_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_41.action = .yes ∧ qualification check_bed1f4886268_41 e = .yes :=
  review_iff check_bed1f4886268_41 e
example : tests check_bed1f4886268_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第二十条（节选）　终止人工繁育野生动物的单位或者个人，应当依法处置繁育的野生动物，并及时向原批准或者备案机关申请办理终止繁育手续。
同一主体整组行为的履行义务
-/
def check_305ee87dcfeb_20 : Rule :=
  ⟨"本条适用范围与共同条件", "终止人工繁育野生动物的单位或者个人", "", "依法处置繁育的野生动物，并及时向原批准或者备案机关申请办理终止繁育手续", .duty⟩
theorem rule_305ee87dcfeb_20 (e : Evidence) :
    review check_305ee87dcfeb_20 e = outcome check_305ee87dcfeb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_20.context = .yes ∧ e.party check_305ee87dcfeb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_20.action = .yes ∧ qualification check_305ee87dcfeb_20 e = .yes :=
  review_iff check_305ee87dcfeb_20 e
example : tests check_305ee87dcfeb_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十九条（节选）　各级人民政府应当加强对交通运输、文化旅游、餐饮食品、网络传媒等领域新业态的安全监督管理，明确相关主管部门，督促相关经营者落实安全防范措施，提高安全防范和抗风险能力，保障消费者与经营者合法权益，促进新业态持续健康发展。
同一主体整组行为的履行义务
-/
def check_3daff42bd4b6_29 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "加强对交通运输、文化旅游、餐饮食品、网络传媒等领域新业态的安全监督管理，明确相关主管部门，督促相关经营者落实安全防范措施，提高安全防范和抗风险能力，保障消费者与经营者合法权益，促进新业态持续健康发展", .duty⟩
theorem rule_3daff42bd4b6_29 (e : Evidence) :
    review check_3daff42bd4b6_29 e = outcome check_3daff42bd4b6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3daff42bd4b6_29.context = .yes ∧ e.party check_3daff42bd4b6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3daff42bd4b6_29.action = .yes ∧ qualification check_3daff42bd4b6_29 e = .yes :=
  review_iff check_3daff42bd4b6_29 e
example : tests check_3daff42bd4b6_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十九条（节选）　教育行政部门应当加强安全教育和安全管理，将安全、应急等知识和技能纳入校长、教师培训和中小学安全教育内容，提升校园安全防范意识和能力。
同一主体整组行为的履行义务
-/
def check_5206f77c34a1_39 : Rule :=
  ⟨"本条适用范围与共同条件", "教育行政部门", "", "加强安全教育和安全管理，将安全、应急等知识和技能纳入校长、教师培训和中小学安全教育内容，提升校园安全防范意识和能力", .duty⟩
theorem rule_5206f77c34a1_39 (e : Evidence) :
    review check_5206f77c34a1_39 e = outcome check_5206f77c34a1_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_39.context = .yes ∧ e.party check_5206f77c34a1_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_39.action = .yes ∧ qualification check_5206f77c34a1_39 e = .yes :=
  review_iff check_5206f77c34a1_39 e
example : tests check_5206f77c34a1_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第六条（节选）　禁毒委员会成员单位应当依法履行禁毒工作职责，各负其责、密切配合，定期向本级禁毒委员会报告禁毒工作情况。
同一主体整组行为的履行义务
-/
def check_2931ddd6b3a4_6 : Rule :=
  ⟨"本条适用范围与共同条件", "禁毒委员会成员单位", "", "依法履行禁毒工作职责，各负其责、密切配合，定期向本级禁毒委员会报告禁毒工作情况", .duty⟩
theorem rule_2931ddd6b3a4_6 (e : Evidence) :
    review check_2931ddd6b3a4_6 e = outcome check_2931ddd6b3a4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_6.context = .yes ∧ e.party check_2931ddd6b3a4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_6.action = .yes ∧ qualification check_2931ddd6b3a4_6 e = .yes :=
  review_iff check_2931ddd6b3a4_6 e
example : tests check_2931ddd6b3a4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第十一条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当加强对本单位人员的禁毒宣传教育和管理，并结合工作实际，积极参与社会性禁毒宣传教育工作。
同一主体整组行为的履行义务
-/
def check_2931ddd6b3a4_11 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关、社会团体、企业事业单位和其他组织", "", "加强对本单位人员的禁毒宣传教育和管理，并结合工作实际，积极参与社会性禁毒宣传教育工作", .duty⟩
theorem rule_2931ddd6b3a4_11 (e : Evidence) :
    review check_2931ddd6b3a4_11 e = outcome check_2931ddd6b3a4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_11.context = .yes ∧ e.party check_2931ddd6b3a4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_11.action = .yes ∧ qualification check_2931ddd6b3a4_11 e = .yes :=
  review_iff check_2931ddd6b3a4_11 e
example : tests check_2931ddd6b3a4_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十六条（节选）　公安、交通、铁路、民航等部门应当加强公共交通运输工具驾驶资格和从业资质申领的审核管理，防止吸毒人员驾驶公共交通工具。
同一主体整组行为的履行义务
-/
def check_2931ddd6b3a4_26 : Rule :=
  ⟨"本条适用范围与共同条件", "公安、交通、铁路、民航等部门", "", "加强公共交通运输工具驾驶资格和从业资质申领的审核管理，防止吸毒人员驾驶公共交通工具", .duty⟩
theorem rule_2931ddd6b3a4_26 (e : Evidence) :
    review check_2931ddd6b3a4_26 e = outcome check_2931ddd6b3a4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_26.context = .yes ∧ e.party check_2931ddd6b3a4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_26.action = .yes ∧ qualification check_2931ddd6b3a4_26 e = .yes :=
  review_iff check_2931ddd6b3a4_26 e
example : tests check_2931ddd6b3a4_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处及其指定的基层组织开展社区戒毒、社区康复工作，戒毒人员的家属和戒毒人员就医、就业、就学的单位应当予以配合。
同一主体整组行为的履行义务
-/
def check_2931ddd6b3a4_32 : Rule :=
  ⟨"乡镇人民政府、街道办事处及其指定的基层组织开展社区戒毒、社区康复工作", "戒毒人员的家属和戒毒人员就医、就业、就学的单位", "", "予以配合", .duty⟩
theorem rule_2931ddd6b3a4_32 (e : Evidence) :
    review check_2931ddd6b3a4_32 e = outcome check_2931ddd6b3a4_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_32.context = .yes ∧ e.party check_2931ddd6b3a4_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_32.action = .yes ∧ qualification check_2931ddd6b3a4_32 e = .yes :=
  review_iff check_2931ddd6b3a4_32 e
example : tests check_2931ddd6b3a4_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十二条（节选）　自治区人民政府和边境所在的州、市（地）人民政府（行政公署），县（市、区）人民政府以及有关部门可以根据国家相关部门批准，依法开展禁毒国际交流与合作。
同一主体整组行为的选择办理
-/
def check_2931ddd6b3a4_42 : Rule :=
  ⟨"自治区人民政府和边境所在的州、市（地）人民政府（行政公署）", "县（市、区）人民政府以及有关部门", "", "根据国家相关部门批准，依法开展禁毒国际交流与合作", .choice⟩
theorem rule_2931ddd6b3a4_42 (e : Evidence) :
    review check_2931ddd6b3a4_42 e = outcome check_2931ddd6b3a4_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_42.context = .yes ∧ e.party check_2931ddd6b3a4_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_42.action = .yes ∧ qualification check_2931ddd6b3a4_42 e = .yes :=
  review_iff check_2931ddd6b3a4_42 e
example : tests check_2931ddd6b3a4_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十四条（节选）　县级以上人民政府应当加强禁毒队伍建设，配备与禁毒工作任务相适应的禁毒工作力量。
同一主体整组行为的履行义务
-/
def check_2931ddd6b3a4_44 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强禁毒队伍建设，配备与禁毒工作任务相适应的禁毒工作力量", .duty⟩
theorem rule_2931ddd6b3a4_44 (e : Evidence) :
    review check_2931ddd6b3a4_44 e = outcome check_2931ddd6b3a4_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_44.context = .yes ∧ e.party check_2931ddd6b3a4_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_44.action = .yes ∧ qualification check_2931ddd6b3a4_44 e = .yes :=
  review_iff check_2931ddd6b3a4_44 e
example : tests check_2931ddd6b3a4_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十七条（节选）　各相关单位应当向毒情综合信息平台及时、准确传送本单位与禁毒工作相关的信息和数据。
同一主体整组行为的履行义务
-/
def check_2931ddd6b3a4_47 : Rule :=
  ⟨"本条适用范围与共同条件", "各相关单位", "", "向毒情综合信息平台及时、准确传送本单位与禁毒工作相关的信息和数据", .duty⟩
theorem rule_2931ddd6b3a4_47 (e : Evidence) :
    review check_2931ddd6b3a4_47 e = outcome check_2931ddd6b3a4_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_47.context = .yes ∧ e.party check_2931ddd6b3a4_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_47.action = .yes ∧ qualification check_2931ddd6b3a4_47 e = .yes :=
  review_iff check_2931ddd6b3a4_47 e
example : tests check_2931ddd6b3a4_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十八条（节选）　各级人民政府和有关部门可以通过政府购买服务方式，向社会力量购买禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务。
同一主体整组行为的选择办理
-/
def check_2931ddd6b3a4_48 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和有关部门", "", "通过政府购买服务方式，向社会力量购买禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务", .choice⟩
theorem rule_2931ddd6b3a4_48 (e : Evidence) :
    review check_2931ddd6b3a4_48 e = outcome check_2931ddd6b3a4_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_48.context = .yes ∧ e.party check_2931ddd6b3a4_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_48.action = .yes ∧ qualification check_2931ddd6b3a4_48 e = .yes :=
  review_iff check_2931ddd6b3a4_48 e
example : tests check_2931ddd6b3a4_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第六条（节选）　县级以上人民政府应当将红十字应急救援工作纳入政府突发事件应急处置体系，将红十字备灾救灾物资储备及仓储设施、应急救援队伍、信息化建设等列入当地防灾减灾规划，加强红十字会备灾救灾基础设施建设和救灾救援能力建设。
同一主体整组行为的履行义务
-/
def check_e1d3c94569c8_6 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将红十字应急救援工作纳入政府突发事件应急处置体系，将红十字备灾救灾物资储备及仓储设施、应急救援队伍、信息化建设等列入当地防灾减灾规划，加强红十字会备灾救灾基础设施建设和救灾救援能力建设", .duty⟩
theorem rule_e1d3c94569c8_6 (e : Evidence) :
    review check_e1d3c94569c8_6 e = outcome check_e1d3c94569c8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d3c94569c8_6.context = .yes ∧ e.party check_e1d3c94569c8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d3c94569c8_6.action = .yes ∧ qualification check_e1d3c94569c8_6 e = .yes :=
  review_iff check_e1d3c94569c8_6 e
example : tests check_e1d3c94569c8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第七条（节选）　县级以上人民政府应当支持红十字会建立红十字应急救护培训体系，加强应急救护阵地建设，加大应急救护师资队伍培训，普及应急救护和防灾避险知识，开展应急救护技能培训和演练，推动应急救护培训进学校、进机关、进企业、进社区、进乡村，提高基层群众自救互救能力。
同一主体整组行为的履行义务
-/
def check_e1d3c94569c8_7 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "支持红十字会建立红十字应急救护培训体系，加强应急救护阵地建设，加大应急救护师资队伍培训，普及应急救护和防灾避险知识，开展应急救护技能培训和演练，推动应急救护培训进学校、进机关、进企业、进社区、进乡村，提高基层群众自救互救能力", .duty⟩
theorem rule_e1d3c94569c8_7 (e : Evidence) :
    review check_e1d3c94569c8_7 e = outcome check_e1d3c94569c8_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d3c94569c8_7.context = .yes ∧ e.party check_e1d3c94569c8_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d3c94569c8_7.action = .yes ∧ qualification check_e1d3c94569c8_7 e = .yes :=
  review_iff check_e1d3c94569c8_7 e
example : tests check_e1d3c94569c8_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当对吸毒人员做好宣传及帮教工作。
同一主体整组行为的履行义务
-/
def check_ff72401dd178_33 : Rule :=
  ⟨"本条适用范围与共同条件", "乡（镇）人民政府、街道办事处", "", "对吸毒人员做好宣传及帮教工作", .duty⟩
theorem rule_ff72401dd178_33 (e : Evidence) :
    review check_ff72401dd178_33 e = outcome check_ff72401dd178_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_33.context = .yes ∧ e.party check_ff72401dd178_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_33.action = .yes ∧ qualification check_ff72401dd178_33 e = .yes :=
  review_iff check_ff72401dd178_33 e
example : tests check_ff72401dd178_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第三十条（节选）　县级以上人民政府及有关部门应当依法建立健全质量安全事故报告制度，开展质量事故上报、应急处置、调查处理、案件移送等工作。
同一主体整组行为的履行义务
-/
def check_a65e1a4bdf0d_30 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及有关部门", "", "依法建立健全质量安全事故报告制度，开展质量事故上报、应急处置、调查处理、案件移送等工作", .duty⟩
theorem rule_a65e1a4bdf0d_30 (e : Evidence) :
    review check_a65e1a4bdf0d_30 e = outcome check_a65e1a4bdf0d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65e1a4bdf0d_30.context = .yes ∧ e.party check_a65e1a4bdf0d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65e1a4bdf0d_30.action = .yes ∧ qualification check_a65e1a4bdf0d_30 e = .yes :=
  review_iff check_a65e1a4bdf0d_30 e
example : tests check_a65e1a4bdf0d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第十七条（节选）　铁路线路安全保护区内既有的建筑物、构筑物危及铁路运输安全的，铁路运输企业应当书面告知其所有权人、管理人或者使用人采取必要的安全防护措施，及时排除安全隐患；
同一主体整组行为的履行义务
-/
def check_4dbc59060259_17 : Rule :=
  ⟨"铁路线路安全保护区内既有的建筑物、构筑物危及铁路运输安全的", "铁路运输企业", "", "书面告知其所有权人、管理人或者使用人采取必要的安全防护措施，及时排除安全隐患", .duty⟩
theorem rule_4dbc59060259_17 (e : Evidence) :
    review check_4dbc59060259_17 e = outcome check_4dbc59060259_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_17.context = .yes ∧ e.party check_4dbc59060259_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_17.action = .yes ∧ qualification check_4dbc59060259_17 e = .yes :=
  review_iff check_4dbc59060259_17 e
example : tests check_4dbc59060259_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十条（节选）　企业工会有权参与对本企业发生的伤亡事故和其他严重危害劳动者安全与健康问题的调查，并会同企业和协助有关部门妥善处理。
同一主体整组行为的行使权利
-/
def check_f13fb516ab1d_20 : Rule :=
  ⟨"本条适用范围与共同条件", "企业工会", "", "参与对本企业发生的伤亡事故和其他严重危害劳动者安全与健康问题的调查，并会同企业和协助有关部门妥善处理", .right⟩
theorem rule_f13fb516ab1d_20 (e : Evidence) :
    review check_f13fb516ab1d_20 e = outcome check_f13fb516ab1d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f13fb516ab1d_20.context = .yes ∧ e.party check_f13fb516ab1d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f13fb516ab1d_20.action = .yes ∧ qualification check_f13fb516ab1d_20 e = .yes :=
  review_iff check_f13fb516ab1d_20 e
example : tests check_f13fb516ab1d_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十一条（节选）　自治区人民政府交通运输主管部门应当根据经济和社会发展以及国防建设的需要，按照国家高速公路网规划、自治区综合交通运输规划要求，会同发展改革、公安、自然资源、生态环境、林业草原等部门并商高速公路沿线州、市（地）人民政府（行政公署）编制自治区高速公路规划，依法报批后组织实施。
同一主体整组行为的履行义务
-/
def check_da3c012ad40b_11 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府交通运输主管部门", "", "根据经济和社会发展以及国防建设的需要，按照国家高速公路网规划、自治区综合交通运输规划要求，会同发展改革、公安、自然资源、生态环境、林业草原等部门并商高速公路沿线州、市（地）人民政府（行政公署）编制自治区高速公路规划，依法报批后组织实施", .duty⟩
theorem rule_da3c012ad40b_11 (e : Evidence) :
    review check_da3c012ad40b_11 e = outcome check_da3c012ad40b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_11.context = .yes ∧ e.party check_da3c012ad40b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_11.action = .yes ∧ qualification check_da3c012ad40b_11 e = .yes :=
  review_iff check_da3c012ad40b_11 e
example : tests check_da3c012ad40b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

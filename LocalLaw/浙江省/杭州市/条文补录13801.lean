import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第二十条（节选）　大走廊内应当重点发展战略性新兴产业和未来产业，构建具有特色优势的现代化产业体系。
适用语境与履行义务
-/
def check_22c08332ab1d_20 : Rule :=
  ⟨"大走廊内", "大走廊内", "", "重点发展战略性新兴产业和未来产业，构建具有特色优势的现代化产业体系", .duty⟩
theorem rule_22c08332ab1d_20 (e : Evidence) :
    review check_22c08332ab1d_20 e = outcome check_22c08332ab1d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c08332ab1d_20.context = .yes ∧ e.party check_22c08332ab1d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c08332ab1d_20.action = .yes ∧ qualification check_22c08332ab1d_20 e = .yes :=
  review_iff check_22c08332ab1d_20 e
example : tests check_22c08332ab1d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第三十三条（节选）　交通运输主管部门、交通建设工程质量安全监督机构和交通建设工程造价管理机构的工作人员依法实施监督检查时，有权向被检查单位和有关人员了解有关情况，并可查阅、复制有关资料。
适用语境与行使权利
-/
def check_80fadcb6927e_33 : Rule :=
  ⟨"交通运输主管部门、交通建设工程质量安全监督机构和交通建设工程造价管理机构的工作人员依法实施监督检查时", "交通运输主管部门、交通建设工程质量安全监督机构和交通建设工程造价管理机构的工作人员依法实施监督检查时", "", "向被检查单位和有关人员了解有关情况，并可查阅、复制有关资料", .right⟩
theorem rule_80fadcb6927e_33 (e : Evidence) :
    review check_80fadcb6927e_33 e = outcome check_80fadcb6927e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_80fadcb6927e_33.context = .yes ∧ e.party check_80fadcb6927e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80fadcb6927e_33.action = .yes ∧ qualification check_80fadcb6927e_33 e = .yes :=
  review_iff check_80fadcb6927e_33 e
example : tests check_80fadcb6927e_33 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第四十条（节选）　国有土地使用人未按出让合同约定支付土地使用权出让金的，土地行政主管部门有权解除合同，收回提供出让的土地，并可要求违约赔偿。
适用语境与行使权利
-/
def check_05bb26118c4f_40 : Rule :=
  ⟨"国有土地使用人未按出让合同约定支付土地使用权出让金的", "土地行政主管部门", "", "解除合同，收回提供出让的土地，并可要求违约赔偿", .right⟩
theorem rule_05bb26118c4f_40 (e : Evidence) :
    review check_05bb26118c4f_40 e = outcome check_05bb26118c4f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_05bb26118c4f_40.context = .yes ∧ e.party check_05bb26118c4f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05bb26118c4f_40.action = .yes ∧ qualification check_05bb26118c4f_40 e = .yes :=
  review_iff check_05bb26118c4f_40 e
example : tests check_05bb26118c4f_40 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文节选
第七条（节选）　房地产开发企业应当根据法律、法规的规定、国有建设用地使用权出让合同的约定或者划拨决定书的规定，将项目用地范围内的配套设施与房屋建设项目同步设计、同步建设，并按照规定同步交付使用。
适用语境与履行义务
-/
def check_77ddcffda703_7 : Rule :=
  ⟨"房地产开发企业", "房地产开发企业", "", "根据法律、法规的规定、国有建设用地使用权出让合同的约定或者划拨决定书的规定，将项目用地范围内的配套设施与房屋建设项目同步设计、同步建设，并按照规定同步交付使用", .duty⟩
theorem rule_77ddcffda703_7 (e : Evidence) :
    review check_77ddcffda703_7 e = outcome check_77ddcffda703_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_77ddcffda703_7.context = .yes ∧ e.party check_77ddcffda703_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77ddcffda703_7.action = .yes ∧ qualification check_77ddcffda703_7 e = .yes :=
  review_iff check_77ddcffda703_7 e
example : tests check_77ddcffda703_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第十四条（节选）　承办者应当对门票和大型群众性活动使用的证件采取防伪措施，并在活动举办现场出入口公示各种票证样版，方便识别。
适用语境与履行义务
-/
def check_0c25d030c634_14 : Rule :=
  ⟨"承办者", "承办者", "", "对门票和大型群众性活动使用的证件采取防伪措施，并在活动举办现场出入口公示各种票证样版，方便识别", .duty⟩
theorem rule_0c25d030c634_14 (e : Evidence) :
    review check_0c25d030c634_14 e = outcome check_0c25d030c634_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c25d030c634_14.context = .yes ∧ e.party check_0c25d030c634_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c25d030c634_14.action = .yes ∧ qualification check_0c25d030c634_14 e = .yes :=
  review_iff check_0c25d030c634_14 e
example : tests check_0c25d030c634_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第六条（节选）　（八）根据《城市居住区规划设计规范》应当配套的其他公共建筑。
适用语境与履行义务
-/
def check_19a52761a995_6 : Rule :=
  ⟨"（八）根据《城市居住区规划设计规范》", "（八）根据《城市居住区规划设计规范》", "", "配套的其他公共建筑", .duty⟩
theorem rule_19a52761a995_6 (e : Evidence) :
    review check_19a52761a995_6 e = outcome check_19a52761a995_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_19a52761a995_6.context = .yes ∧ e.party check_19a52761a995_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19a52761a995_6.action = .yes ∧ qualification check_19a52761a995_6 e = .yes :=
  review_iff check_19a52761a995_6 e
example : tests check_19a52761a995_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第六条（节选）　工会、共青团、妇联、残联、工商联、计划生育协会等人民团体应当在各自职责范围内协助做好居家养老服务工作。
适用语境与履行义务
-/
def check_c8036594617d_6 : Rule :=
  ⟨"工会、共青团、妇联、残联、工商联、计划生育协会等人民团体", "工会、共青团、妇联、残联、工商联、计划生育协会等人民团体", "", "在各自职责范围内协助做好居家养老服务工作", .duty⟩
theorem rule_c8036594617d_6 (e : Evidence) :
    review check_c8036594617d_6 e = outcome check_c8036594617d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8036594617d_6.context = .yes ∧ e.party check_c8036594617d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8036594617d_6.action = .yes ∧ qualification check_c8036594617d_6 e = .yes :=
  review_iff check_c8036594617d_6 e
example : tests check_c8036594617d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二十八条（节选）　水上活动经营者、管理者或者组织者应当提供符合有关法律、法规和强制性标准的服务场所和设施设备，履行安全风险提示义务。
适用语境与履行义务
-/
def check_c5fc6d525c75_28 : Rule :=
  ⟨"水上活动经营者、管理者或者组织者", "水上活动经营者、管理者或者组织者", "", "提供符合有关法律、法规和强制性标准的服务场所和设施设备，履行安全风险提示义务", .duty⟩
theorem rule_c5fc6d525c75_28 (e : Evidence) :
    review check_c5fc6d525c75_28 e = outcome check_c5fc6d525c75_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5fc6d525c75_28.context = .yes ∧ e.party check_c5fc6d525c75_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5fc6d525c75_28.action = .yes ∧ qualification check_c5fc6d525c75_28 e = .yes :=
  review_iff check_c5fc6d525c75_28 e
example : tests check_c5fc6d525c75_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第二十二条（节选）　因气候变化、自然灾害、湿地利用或者其他原因造成湿地面积减少、生态功能退化或者破坏的，市和区、县（市）人民政府应当采取科学治理手段，以自然恢复为主、人工恢复为辅，通过湿地植被恢复、栖息地修复营造、生态廊道建设、湿地环境整治等措施予以修复。
适用语境与履行义务
-/
def check_c2bb5514f5c1_22 : Rule :=
  ⟨"因气候变化、自然灾害、湿地利用或者其他原因造成湿地面积减少、生态功能退化或者破坏的", "市和区、县（市）人民政府", "", "采取科学治理手段，以自然恢复为主、人工恢复为辅，通过湿地植被恢复、栖息地修复营造、生态廊道建设、湿地环境整治等措施予以修复", .duty⟩
theorem rule_c2bb5514f5c1_22 (e : Evidence) :
    review check_c2bb5514f5c1_22 e = outcome check_c2bb5514f5c1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2bb5514f5c1_22.context = .yes ∧ e.party check_c2bb5514f5c1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2bb5514f5c1_22.action = .yes ∧ qualification check_c2bb5514f5c1_22 e = .yes :=
  review_iff check_c2bb5514f5c1_22 e
example : tests check_c2bb5514f5c1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第八十九条（节选）　物业管理区域实行业主自行管理的，执行机构、管理方案、收费标准和管理期限等事项应当由业主共同决定。
适用语境与履行义务
-/
def check_2b7f3803d975_89 : Rule :=
  ⟨"物业管理区域实行业主自行管理的", "执行机构、管理方案、收费标准和管理期限等事项", "", "由业主共同决定", .duty⟩
theorem rule_2b7f3803d975_89 (e : Evidence) :
    review check_2b7f3803d975_89 e = outcome check_2b7f3803d975_89.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b7f3803d975_89.context = .yes ∧ e.party check_2b7f3803d975_89.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b7f3803d975_89.action = .yes ∧ qualification check_2b7f3803d975_89 e = .yes :=
  review_iff check_2b7f3803d975_89 e
example : tests check_2b7f3803d975_89 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第七十二条（节选）　市和区、县（市）人民政府应当依托科技创新与产业生态优势，促进生态文明领域数字产业上下游企业协同发展，培育绿色新质生产力，推动环境监测、绿色治理技术等关键领域新产品应用。
适用语境与履行义务
-/
def check_f0b4232fc984_72 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "依托科技创新与产业生态优势，促进生态文明领域数字产业上下游企业协同发展，培育绿色新质生产力，推动环境监测、绿色治理技术等关键领域新产品应用", .duty⟩
theorem rule_f0b4232fc984_72 (e : Evidence) :
    review check_f0b4232fc984_72 e = outcome check_f0b4232fc984_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b4232fc984_72.context = .yes ∧ e.party check_f0b4232fc984_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b4232fc984_72.action = .yes ∧ qualification check_f0b4232fc984_72 e = .yes :=
  review_iff check_f0b4232fc984_72 e
example : tests check_f0b4232fc984_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第四条（节选）　居民委员会、村民委员会应当依照法律和本条例的规定开展精神卫生工作，并协助所在地人民政府做好有关精神卫生工作。
适用语境与履行义务
-/
def check_75bf4d77c42c_4 : Rule :=
  ⟨"居民委员会、村民委员会", "居民委员会、村民委员会", "", "依照法律和本条例的规定开展精神卫生工作，并协助所在地人民政府做好有关精神卫生工作", .duty⟩
theorem rule_75bf4d77c42c_4 (e : Evidence) :
    review check_75bf4d77c42c_4 e = outcome check_75bf4d77c42c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_75bf4d77c42c_4.context = .yes ∧ e.party check_75bf4d77c42c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75bf4d77c42c_4.action = .yes ∧ qualification check_75bf4d77c42c_4 e = .yes :=
  review_iff check_75bf4d77c42c_4 e
example : tests check_75bf4d77c42c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第九条（节选）　街道居民议事会和成员的履职期限可以与本区、县（市）人民代表大会任期相同。
适用语境与选择办理
-/
def check_5cd558f4c739_9 : Rule :=
  ⟨"街道居民议事会和成员的履职期限", "街道居民议事会和成员的履职期限", "", "与本区、县（市）人民代表大会任期相同", .choice⟩
theorem rule_5cd558f4c739_9 (e : Evidence) :
    review check_5cd558f4c739_9 e = outcome check_5cd558f4c739_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5cd558f4c739_9.context = .yes ∧ e.party check_5cd558f4c739_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5cd558f4c739_9.action = .yes ∧ qualification check_5cd558f4c739_9 e = .yes :=
  review_iff check_5cd558f4c739_9 e
example : tests check_5cd558f4c739_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第二十八条（节选）　“西湖龙井”地理标志证明商标专用权人应当制定商标管理规则，提升产品外在形态、内在品质以及标识、包装的规范性，定期评估被许可使用人的商标使用情况，提高商标专用权的保护能力。
适用语境与履行义务
-/
def check_102a912afffd_28 : Rule :=
  ⟨"“西湖龙井”地理标志证明商标专用权人", "“西湖龙井”地理标志证明商标专用权人", "", "制定商标管理规则，提升产品外在形态、内在品质以及标识、包装的规范性，定期评估被许可使用人的商标使用情况，提高商标专用权的保护能力", .duty⟩
theorem rule_102a912afffd_28 (e : Evidence) :
    review check_102a912afffd_28 e = outcome check_102a912afffd_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_102a912afffd_28.context = .yes ∧ e.party check_102a912afffd_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_102a912afffd_28.action = .yes ∧ qualification check_102a912afffd_28 e = .yes :=
  review_iff check_102a912afffd_28 e
example : tests check_102a912afffd_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第十条（节选）　机动车驾驶人、所有人或者管理人应当保持设备的正常运行。
适用语境与履行义务
-/
def check_77762c64847f_10 : Rule :=
  ⟨"机动车驾驶人、所有人或者管理人", "机动车驾驶人、所有人或者管理人", "", "保持设备的正常运行", .duty⟩
theorem rule_77762c64847f_10 (e : Evidence) :
    review check_77762c64847f_10 e = outcome check_77762c64847f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_77762c64847f_10.context = .yes ∧ e.party check_77762c64847f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77762c64847f_10.action = .yes ∧ qualification check_77762c64847f_10 e = .yes :=
  review_iff check_77762c64847f_10 e
example : tests check_77762c64847f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第二十条（节选）　高新区应当整合科技创新资源，巩固智能物联核心优势产业，强化人工智能、视觉智能等产业集群引领作用，加快发展具身智能、集成电路、生命健康、智能网联汽车等战略性新兴产业，布局量子技术、低空经济、新型储能等未来产业，建设具有原创性和影响力的特色产业集群。
适用语境与履行义务
-/
def check_d85438399aa2_20 : Rule :=
  ⟨"高新区", "高新区", "", "整合科技创新资源，巩固智能物联核心优势产业，强化人工智能、视觉智能等产业集群引领作用，加快发展具身智能、集成电路、生命健康、智能网联汽车等战略性新兴产业，布局量子技术、低空经济、新型储能等未来产业，建设具有原创性和影响力的特色产业集群", .duty⟩
theorem rule_d85438399aa2_20 (e : Evidence) :
    review check_d85438399aa2_20 e = outcome check_d85438399aa2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d85438399aa2_20.context = .yes ∧ e.party check_d85438399aa2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d85438399aa2_20.action = .yes ∧ qualification check_d85438399aa2_20 e = .yes :=
  review_iff check_d85438399aa2_20 e
example : tests check_d85438399aa2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

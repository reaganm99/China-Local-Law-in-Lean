import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第五十七条（节选）　各级人民法院、人民检察院、公安机关应当依法平等保护从事市场活动经营者的人身权、财产权，严格依法审慎采取强制措施。
明示主体的整句履行义务
-/
def check_b0874dab98fa_57 : Rule :=
  ⟨"各级人民法院、人民检察院、公安机关", "各级人民法院、人民检察院、公安机关", "", "依法平等保护从事市场活动经营者的人身权、财产权，严格依法审慎采取强制措施", .duty⟩
theorem rule_b0874dab98fa_57 (e : Evidence) :
    review check_b0874dab98fa_57 e = outcome check_b0874dab98fa_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0874dab98fa_57.context = .yes ∧ e.party check_b0874dab98fa_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0874dab98fa_57.action = .yes ∧ qualification check_b0874dab98fa_57 e = .yes :=
  review_iff check_b0874dab98fa_57 e
example : tests check_b0874dab98fa_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三十三条（节选）　公安、人社、住建、教育等有关部门应当在引进人才的户籍、住房、子女就学等方面简化办理程序、提供办事便利。
明示主体的整句履行义务
-/
def check_ea0b539ec18d_33 : Rule :=
  ⟨"公安、人社、住建、教育等有关部门", "公安、人社、住建、教育等有关部门", "", "在引进人才的户籍、住房、子女就学等方面简化办理程序、提供办事便利", .duty⟩
theorem rule_ea0b539ec18d_33 (e : Evidence) :
    review check_ea0b539ec18d_33 e = outcome check_ea0b539ec18d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0b539ec18d_33.context = .yes ∧ e.party check_ea0b539ec18d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0b539ec18d_33.action = .yes ∧ qualification check_ea0b539ec18d_33 e = .yes :=
  review_iff check_ea0b539ec18d_33 e
example : tests check_ea0b539ec18d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第三十条（节选）　农业机械安全监督管理机构应当按照规定统计上报农业机械事故。
明示主体的整句履行义务
-/
def check_1da674b2f354_30 : Rule :=
  ⟨"农业机械安全监督管理机构", "农业机械安全监督管理机构", "", "按照规定统计上报农业机械事故", .duty⟩
theorem rule_1da674b2f354_30 (e : Evidence) :
    review check_1da674b2f354_30 e = outcome check_1da674b2f354_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1da674b2f354_30.context = .yes ∧ e.party check_1da674b2f354_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1da674b2f354_30.action = .yes ∧ qualification check_1da674b2f354_30 e = .yes :=
  review_iff check_1da674b2f354_30 e
example : tests check_1da674b2f354_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第九条（节选）　省、设区的市和自治州人民政府司法行政部门应当与同级人民法院、人民检察院、公安等机关建立司法鉴定工作协调机制。
明示主体的整句履行义务
-/
def check_10e746c3e530_9 : Rule :=
  ⟨"省、设区的市和自治州人民政府司法行政部门", "省、设区的市和自治州人民政府司法行政部门", "", "与同级人民法院、人民检察院、公安等机关建立司法鉴定工作协调机制", .duty⟩
theorem rule_10e746c3e530_9 (e : Evidence) :
    review check_10e746c3e530_9 e = outcome check_10e746c3e530_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_10e746c3e530_9.context = .yes ∧ e.party check_10e746c3e530_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10e746c3e530_9.action = .yes ∧ qualification check_10e746c3e530_9 e = .yes :=
  review_iff check_10e746c3e530_9 e
example : tests check_10e746c3e530_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第三十二条（节选）　拟征收土地的所有权人、使用权人应当在征地补偿安置方案公告规定期限内，持不动产权属证明材料办理补偿登记。
明示主体的整句履行义务
-/
def check_97e01ac587f5_32 : Rule :=
  ⟨"拟征收土地的所有权人、使用权人", "拟征收土地的所有权人、使用权人", "", "在征地补偿安置方案公告规定期限内，持不动产权属证明材料办理补偿登记", .duty⟩
theorem rule_97e01ac587f5_32 (e : Evidence) :
    review check_97e01ac587f5_32 e = outcome check_97e01ac587f5_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_97e01ac587f5_32.context = .yes ∧ e.party check_97e01ac587f5_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97e01ac587f5_32.action = .yes ∧ qualification check_97e01ac587f5_32 e = .yes :=
  review_iff check_97e01ac587f5_32 e
example : tests check_97e01ac587f5_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十六条（节选）　人民法院、人民检察院、公安机关和监狱、劳动教养、少年犯管教部门应当尊重违法犯罪妇女的人格尊严，保障其合法权益。
明示主体的整句履行义务
-/
def check_dfad5a081c20_36 : Rule :=
  ⟨"人民法院、人民检察院、公安机关和监狱、劳动教养、少年犯管教部门", "人民法院、人民检察院、公安机关和监狱、劳动教养、少年犯管教部门", "", "尊重违法犯罪妇女的人格尊严，保障其合法权益", .duty⟩
theorem rule_dfad5a081c20_36 (e : Evidence) :
    review check_dfad5a081c20_36 e = outcome check_dfad5a081c20_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfad5a081c20_36.context = .yes ∧ e.party check_dfad5a081c20_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfad5a081c20_36.action = .yes ∧ qualification check_dfad5a081c20_36 e = .yes :=
  review_iff check_dfad5a081c20_36 e
example : tests check_dfad5a081c20_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第二十四条（节选）　开展母婴保健保偿的医疗保健机构应当与投保人签定保健保偿服务合同，明确双方的权利、义务和责任以及保健服务内容、保偿范围和赔偿金额。
明示主体的整句履行义务
-/
def check_6fb228e6e27c_24 : Rule :=
  ⟨"开展母婴保健保偿的医疗保健机构", "开展母婴保健保偿的医疗保健机构", "", "与投保人签定保健保偿服务合同，明确双方的权利、义务和责任以及保健服务内容、保偿范围和赔偿金额", .duty⟩
theorem rule_6fb228e6e27c_24 (e : Evidence) :
    review check_6fb228e6e27c_24 e = outcome check_6fb228e6e27c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fb228e6e27c_24.context = .yes ∧ e.party check_6fb228e6e27c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fb228e6e27c_24.action = .yes ∧ qualification check_6fb228e6e27c_24 e = .yes :=
  review_iff check_6fb228e6e27c_24 e
example : tests check_6fb228e6e27c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第十条（节选）　市（州）、县（市、区）人民政府应当依据上级人民政府下达的指标，优化产业结构，推进循环经济发展。
明示主体的整句履行义务
-/
def check_a8790f13aa39_10 : Rule :=
  ⟨"市（州）、县（市、区）人民政府", "市（州）、县（市、区）人民政府", "", "依据上级人民政府下达的指标，优化产业结构，推进循环经济发展", .duty⟩
theorem rule_a8790f13aa39_10 (e : Evidence) :
    review check_a8790f13aa39_10 e = outcome check_a8790f13aa39_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8790f13aa39_10.context = .yes ∧ e.party check_a8790f13aa39_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8790f13aa39_10.action = .yes ∧ qualification check_a8790f13aa39_10 e = .yes :=
  review_iff check_a8790f13aa39_10 e
example : tests check_a8790f13aa39_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第四十一条（节选）　县级以上人民政府应当根据气象主管机构所属气象台站提供的灾害性天气发生、发展趋势信息以及灾情发展情况，适时调整气象灾害应急预案响应的级别，或者作出解除气象灾害应急预案响应的决定。
明示主体的整句履行义务
-/
def check_6da46b3c6fbf_41 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据气象主管机构所属气象台站提供的灾害性天气发生、发展趋势信息以及灾情发展情况，适时调整气象灾害应急预案响应的级别，或者作出解除气象灾害应急预案响应的决定", .duty⟩
theorem rule_6da46b3c6fbf_41 (e : Evidence) :
    review check_6da46b3c6fbf_41 e = outcome check_6da46b3c6fbf_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_6da46b3c6fbf_41.context = .yes ∧ e.party check_6da46b3c6fbf_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6da46b3c6fbf_41.action = .yes ∧ qualification check_6da46b3c6fbf_41 e = .yes :=
  review_iff check_6da46b3c6fbf_41 e
example : tests check_6da46b3c6fbf_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第十三条（节选）　县级以上人民政府工业和信息化、公安、交通运输、商务、市场监管等部门应当依法加强对货物运输车辆生产、销售、改装、维修、回收拆解企业的监督检查，对发现的不属于本部门监管职责范围的违法行为，及时移送有关部门。
明示主体的整句履行义务
-/
def check_673cae17021f_13 : Rule :=
  ⟨"县级以上人民政府工业和信息化、公安、交通运输、商务、市场监管等部门", "县级以上人民政府工业和信息化、公安、交通运输、商务、市场监管等部门", "", "依法加强对货物运输车辆生产、销售、改装、维修、回收拆解企业的监督检查，对发现的不属于本部门监管职责范围的违法行为，及时移送有关部门", .duty⟩
theorem rule_673cae17021f_13 (e : Evidence) :
    review check_673cae17021f_13 e = outcome check_673cae17021f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_673cae17021f_13.context = .yes ∧ e.party check_673cae17021f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_673cae17021f_13.action = .yes ∧ qualification check_673cae17021f_13 e = .yes :=
  review_iff check_673cae17021f_13 e
example : tests check_673cae17021f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

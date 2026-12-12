import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第十二条（节选）　列入立法计划的拟报省人民代表大会常务委员会审查批准的项目，提案人应当完成起草工作，并在年内提请常务委员会会议审议。
并列行为核对
-/
def check_7e740532c39c_12 : Rule := ⟨"列入立法计划的拟报省人民代表大会常务委员会审查批准的项目，提案人", "完成起草工作", .none, "在年内提请常务委员会会议审议"⟩
theorem rule_7e740532c39c_12 (e : Evidence) :
    review check_7e740532c39c_12 e = .met ↔ fulfilled check_7e740532c39c_12 e :=
  met_iff check_7e740532c39c_12 e
example : tests check_7e740532c39c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第三十六条（节选）　地方性法规案在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_7e740532c39c_36 : Rule := ⟨"地方性法规案在交付表决前，提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_7e740532c39c_36 (e : Evidence) :
    review check_7e740532c39c_36 e = .met ↔ fulfilled check_7e740532c39c_36 e :=
  met_iff check_7e740532c39c_36 e
example : tests check_7e740532c39c_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第四十四条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_7e740532c39c_44 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_7e740532c39c_44 (e : Evidence) :
    review check_7e740532c39c_44 e = .met ↔ fulfilled check_7e740532c39c_44 e :=
  met_iff check_7e740532c39c_44 e
example : tests check_7e740532c39c_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第九条（节选）　排放工业噪声的企业事业单位和其他生产经营者，应当合理布局生产设施、改进生产工艺、使用低噪声设备，采取消声、隔音、减振等措施，减少振动、降低噪声，并依法取得排污许可。
并列依据核对
-/
def check_c2cb99ba4d3c_9 : Rule := ⟨"排放工业噪声的企业事业单位和其他生产经营者，", "合理布局生产设施、改进生产工艺、使用低噪声设备，采取消声、隔音、减振等措施，减少振动、降低噪声", .legalBasis "依法", "取得排污许可"⟩
theorem rule_c2cb99ba4d3c_9 (e : Evidence) :
    review check_c2cb99ba4d3c_9 e = .met ↔ fulfilled check_c2cb99ba4d3c_9 e :=
  met_iff check_c2cb99ba4d3c_9 e
example : tests check_c2cb99ba4d3c_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第十六条（节选）　对已竣工交付使用的住宅楼、以居住为主的综合楼、商铺、办公楼等建筑物内进行室内装修活动，装修人应当提前告知可能会受到噪声影响的居民，并采取有效措施，
并列行为核对
-/
def check_c2cb99ba4d3c_16 : Rule := ⟨"对已竣工交付使用的住宅楼、以居住为主的综合楼、商铺、办公楼等建筑物内进行室内装修活动，装修人", "提前告知可能会受到噪声影响的居民", .none, "采取有效措施"⟩
theorem rule_c2cb99ba4d3c_16 (e : Evidence) :
    review check_c2cb99ba4d3c_16 e = .met ↔ fulfilled check_c2cb99ba4d3c_16 e :=
  met_iff check_c2cb99ba4d3c_16 e
example : tests check_c2cb99ba4d3c_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第十六条（节选）　政府与社会资本合作投资、社会资本投资建设的管廊，应当依法签订协议并确定管廊运营管理单位。
并列行为核对
-/
def check_fc1a75d9e9cf_16 : Rule := ⟨"政府与社会资本合作投资、社会资本投资建设的管廊，", "依法签订协议", .none, "确定管廊运营管理单位"⟩
theorem rule_fc1a75d9e9cf_16 (e : Evidence) :
    review check_fc1a75d9e9cf_16 e = .met ↔ fulfilled check_fc1a75d9e9cf_16 e :=
  met_iff check_fc1a75d9e9cf_16 e
example : tests check_fc1a75d9e9cf_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第五条（节选）　设立房地产开发企业，应当符合有关法律、法规规定的企业设立条件，并向市、县人民政府市场监管主管部门申请登记。
并列行为核对
-/
def check_9fb75a0608cc_5 : Rule := ⟨"设立房地产开发企业，", "符合有关法律、法规规定的企业设立条件", .none, "向市、县人民政府市场监管主管部门申请登记"⟩
theorem rule_9fb75a0608cc_5 (e : Evidence) :
    review check_9fb75a0608cc_5 e = .met ↔ fulfilled check_9fb75a0608cc_5 e :=
  met_iff check_9fb75a0608cc_5 e
example : tests check_9fb75a0608cc_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第六条（节选）　考核结果应当作为政府和各有关部门绩效考核的重要内容，并向社会公布。
并列公开核对
-/
def check_28e72d5853b2_6 : Rule := ⟨"考核结果", "作为政府和各有关部门绩效考核的重要内容", .audience "向社会", "公布"⟩
theorem rule_28e72d5853b2_6 (e : Evidence) :
    review check_28e72d5853b2_6 e = .met ↔ fulfilled check_28e72d5853b2_6 e :=
  met_iff check_28e72d5853b2_6 e
example : tests check_28e72d5853b2_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第十五条（节选）　在城市道路和其他公共场所上空及建筑物、构筑物之间设置架空管线，应当按照谁设置、谁负责的原则，按照市容管理的要求保持整齐、美观，并定期维护。
并列时效核对
-/
def check_c1b654bc03ab_15 : Rule := ⟨"在城市道路和其他公共场所上空及建筑物、构筑物之间设置架空管线，", "按照谁设置、谁负责的原则，按照市容管理的要求保持整齐、美观", .timing "定期", "维护"⟩
theorem rule_c1b654bc03ab_15 (e : Evidence) :
    review check_c1b654bc03ab_15 e = .met ↔ fulfilled check_c1b654bc03ab_15 e :=
  met_iff check_c1b654bc03ab_15 e
example : tests check_c1b654bc03ab_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二十条（节选）　景观灯光设施的所有者、使用者以及管理者，应当保持景观灯光设施的完好，并按照规定的时间启闭景观灯光设施。
并列行为核对
-/
def check_c1b654bc03ab_20 : Rule := ⟨"景观灯光设施的所有者、使用者以及管理者，", "保持景观灯光设施的完好", .none, "按照规定的时间启闭景观灯光设施"⟩
theorem rule_c1b654bc03ab_20 (e : Evidence) :
    review check_c1b654bc03ab_20 e = .met ↔ fulfilled check_c1b654bc03ab_20 e :=
  met_iff check_c1b654bc03ab_20 e
example : tests check_c1b654bc03ab_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第二十九条（节选）　因特殊情况需要挖掘的，应当经市、县（区）人民政府批准，并按照规定交纳城市道路挖掘修复费。
并列行为核对
-/
def check_972e51a6eb71_29 : Rule := ⟨"因特殊情况需要挖掘的，", "经市、县（区）人民政府批准", .none, "按照规定交纳城市道路挖掘修复费"⟩
theorem rule_972e51a6eb71_29 (e : Evidence) :
    review check_972e51a6eb71_29 e = .met ↔ fulfilled check_972e51a6eb71_29 e :=
  met_iff check_972e51a6eb71_29 e
example : tests check_972e51a6eb71_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第二十条（节选）　旅行社应当加强对其设立的分社、服务网点的管理，并依法承担分社、服务网点经营活动的法律责任。
并列依据核对
-/
def check_282bce5024c0_20 : Rule := ⟨"旅行社", "加强对其设立的分社、服务网点的管理", .legalBasis "依法", "承担分社、服务网点经营活动的法律责任"⟩
theorem rule_282bce5024c0_20 (e : Evidence) :
    review check_282bce5024c0_20 e = .met ↔ fulfilled check_282bce5024c0_20 e :=
  met_iff check_282bce5024c0_20 e
example : tests check_282bce5024c0_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三十八条（节选）　农家乐、乡村民宿经营者应当保证房屋安全，具备消防安全条件，符合环境保护、食品安全的规定，并依法办理相关手续。
并列依据核对
-/
def check_282bce5024c0_38 : Rule := ⟨"农家乐、乡村民宿经营者", "保证房屋安全，具备消防安全条件，符合环境保护、食品安全的规定", .legalBasis "依法", "办理相关手续"⟩
theorem rule_282bce5024c0_38 (e : Evidence) :
    review check_282bce5024c0_38 e = .met ↔ fulfilled check_282bce5024c0_38 e :=
  met_iff check_282bce5024c0_38 e
example : tests check_282bce5024c0_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第四条（节选）　物业管理相关主体应当遵守权责一致、质价相符、公平公开的物业服务市场规则，维护享受物业服务并依法付费的市场秩序，
并列依据核对
-/
def check_0e50ab69a8e7_4 : Rule := ⟨"物业管理相关主体", "遵守权责一致、质价相符、公平公开的物业服务市场规则，维护享受物业服务", .legalBasis "依法", "付费的市场秩序"⟩
theorem rule_0e50ab69a8e7_4 (e : Evidence) :
    review check_0e50ab69a8e7_4 e = .met ↔ fulfilled check_0e50ab69a8e7_4 e :=
  met_iff check_0e50ab69a8e7_4 e
example : tests check_0e50ab69a8e7_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第三条（节选）　市、县（区）人民政府应当将生态环境保护工作纳入本级国民经济和社会发展规划，加大保护和改善生态环境、防治污染和其他公害的财政投入，并将其纳入本级财政预算，
并列行为核对
-/
def check_666ea80f18bf_3 : Rule := ⟨"市、县（区）人民政府", "将生态环境保护工作纳入本级国民经济和社会发展规划，加大保护和改善生态环境、防治污染和其他公害的财政投入", .none, "将其纳入本级财政预算"⟩
theorem rule_666ea80f18bf_3 (e : Evidence) :
    review check_666ea80f18bf_3 e = .met ↔ fulfilled check_666ea80f18bf_3 e :=
  met_iff check_666ea80f18bf_3 e
example : tests check_666ea80f18bf_3 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

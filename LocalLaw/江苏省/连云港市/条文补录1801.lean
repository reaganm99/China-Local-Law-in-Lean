import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第十条（节选）　市、东海县人民政府应当根据区域资源禀赋、产业基础以及生态承载能力，合理优化产业布局，
根据实际情况办理
-/
def check_8bf48785989b_10 : Rule := ⟨"市、东海县人民政府", .circumstance, "根据区域资源禀赋、产业基础以及生态承载能力", "合理优化产业布局"⟩
theorem rule_8bf48785989b_10 (e : Evidence) :
    review check_8bf48785989b_10 e = .missing ↔ gap check_8bf48785989b_10 e :=
  gap_iff check_8bf48785989b_10 e
example : tests check_8bf48785989b_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三十七条（节选）　税务、海关、财政、商务等部门应当按照各自职责，及时指导和帮助水晶企业依法享受税费优惠政策，
依明示要求办理
-/
def check_8bf48785989b_37 : Rule := ⟨"税务、海关、财政、商务等部门", .instruction, "按照各自职责", "及时指导和帮助水晶企业依法享受税费优惠政策"⟩
theorem rule_8bf48785989b_37 (e : Evidence) :
    review check_8bf48785989b_37 e = .missing ↔ gap check_8bf48785989b_37 e :=
  gap_iff check_8bf48785989b_37 e
example : tests check_8bf48785989b_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第七条（节选）　市、县（区）人民政府应当根据本市实际制定并公布产业发展规划，推动构建连云港特色的现代化产业体系。
依明示要求办理
-/
def check_ee3cb8939a94_7 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据本市实际制定并公布产业发展规划", "推动构建连云港特色的现代化产业体系"⟩
theorem rule_ee3cb8939a94_7 (e : Evidence) :
    review check_ee3cb8939a94_7 e = .missing ↔ gap check_ee3cb8939a94_7 e :=
  gap_iff check_ee3cb8939a94_7 e
example : tests check_ee3cb8939a94_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第三十七条（节选）　市人民政府有关部门应当根据国家和省有关规定，制定并适时调整涉企轻微违法行为不予行政处罚和涉企一般违法行为从轻减轻行政处罚的清单，
依明示要求办理
-/
def check_ee3cb8939a94_37 : Rule := ⟨"市人民政府有关部门", .instruction, "根据国家和省有关规定", "制定并适时调整涉企轻微违法行为不予行政处罚和涉企一般违法行为从轻减轻行政处罚的清单"⟩
theorem rule_ee3cb8939a94_37 (e : Evidence) :
    review check_ee3cb8939a94_37 e = .missing ↔ gap check_ee3cb8939a94_37 e :=
  gap_iff check_ee3cb8939a94_37 e
example : tests check_ee3cb8939a94_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十九条（节选）　市、县（区）人民政府应当根据本行政区域人口、经济社会发展水平，合理设置教育、医疗、养老和托幼等机构，
根据实际情况办理
-/
def check_ee3cb8939a94_49 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据本行政区域人口、经济社会发展水平", "合理设置教育、医疗、养老和托幼等机构"⟩
theorem rule_ee3cb8939a94_49 (e : Evidence) :
    review check_ee3cb8939a94_49 e = .missing ↔ gap check_ee3cb8939a94_49 e :=
  gap_iff check_ee3cb8939a94_49 e
example : tests check_ee3cb8939a94_49 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第七条（节选）　市、县（区）人民政府应当按照资源互补、信息互通、市场共享、协调发展的原则，开展长三角和淮海经济区区域养老合作，
依明示要求办理
-/
def check_fa42ff21b7f9_7 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照资源互补、信息互通、市场共享、协调发展的原则", "开展长三角和淮海经济区区域养老合作"⟩
theorem rule_fa42ff21b7f9_7 (e : Evidence) :
    review check_fa42ff21b7f9_7 e = .missing ↔ gap check_fa42ff21b7f9_7 e :=
  gap_iff check_fa42ff21b7f9_7 e
example : tests check_fa42ff21b7f9_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第四条（节选）　开发园区、云台山风景名胜区等管理机构应当按照市人民政府赋予的相关职责，做好农贸市场监督管理相关工作。
依明示要求办理
-/
def check_066b49700ce5_4 : Rule := ⟨"开发园区、云台山风景名胜区等管理机构", .instruction, "按照市人民政府赋予的相关职责", "做好农贸市场监督管理相关工作"⟩
theorem rule_066b49700ce5_4 (e : Evidence) :
    review check_066b49700ce5_4 e = .missing ↔ gap check_066b49700ce5_4 e :=
  gap_iff check_066b49700ce5_4 e
example : tests check_066b49700ce5_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第三十六条（节选）　生活垃圾处理设施应当按照国家和省有关规定，配套建设渗滤液、飞灰等处理设施。
依明示要求办理
-/
def check_0159163edfa0_36 : Rule := ⟨"生活垃圾处理设施", .instruction, "按照国家和省有关规定", "配套建设渗滤液、飞灰等处理设施"⟩
theorem rule_0159163edfa0_36 (e : Evidence) :
    review check_0159163edfa0_36 e = .missing ↔ gap check_0159163edfa0_36 e :=
  gap_iff check_0159163edfa0_36 e
example : tests check_0159163edfa0_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第十二条（节选）　市、县（区）人民政府应当按照全域旅游的要求，完善基础设施，
依明示要求办理
-/
def check_1f5b34e1be37_12 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照全域旅游的要求", "完善基础设施"⟩
theorem rule_1f5b34e1be37_12 (e : Evidence) :
    review check_1f5b34e1be37_12 e = .missing ↔ gap check_1f5b34e1be37_12 e :=
  gap_iff check_1f5b34e1be37_12 e
example : tests check_1f5b34e1be37_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第十七条（节选）　交通运输、海事、农业农村等部门应当按照各自职责，支持开通海上旅游航线、沿海环山旅游专线和景区直通车，
依明示要求办理
-/
def check_1f5b34e1be37_17 : Rule := ⟨"交通运输、海事、农业农村等部门", .instruction, "按照各自职责", "支持开通海上旅游航线、沿海环山旅游专线和景区直通车"⟩
theorem rule_1f5b34e1be37_17 (e : Evidence) :
    review check_1f5b34e1be37_17 e = .missing ↔ gap check_1f5b34e1be37_17 e :=
  gap_iff check_1f5b34e1be37_17 e
example : tests check_1f5b34e1be37_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二十五条（节选）　新建、扩建、改建住宅小区，建设单位应当按照本市配建标准，配建电动自行车停放场所和充电设施。
依明示要求办理
-/
def check_e341f0e8bb79_25 : Rule := ⟨"新建、扩建、改建住宅小区，建设单位", .instruction, "按照本市配建标准", "配建电动自行车停放场所和充电设施"⟩
theorem rule_e341f0e8bb79_25 (e : Evidence) :
    review check_e341f0e8bb79_25 e = .missing ↔ gap check_e341f0e8bb79_25 e :=
  gap_iff check_e341f0e8bb79_25 e
example : tests check_e341f0e8bb79_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第四十六条（节选）　开发园区、云台山风景名胜区等管理机构应当按照市人民政府赋予的相关职责，做好消防管理相关工作。
依明示要求办理
-/
def check_e341f0e8bb79_46 : Rule := ⟨"开发园区、云台山风景名胜区等管理机构", .instruction, "按照市人民政府赋予的相关职责", "做好消防管理相关工作"⟩
theorem rule_e341f0e8bb79_46 (e : Evidence) :
    review check_e341f0e8bb79_46 e = .missing ↔ gap check_e341f0e8bb79_46 e :=
  gap_iff check_e341f0e8bb79_46 e
example : tests check_e341f0e8bb79_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第十二条（节选）　市、县（区）人民政府林业主管部门应当根据滨海湿地保护规划，定期组织对滨海湿地保护情况进行科学评估，
依明示要求办理
-/
def check_d34e704fd617_12 : Rule := ⟨"市、县（区）人民政府林业主管部门", .instruction, "根据滨海湿地保护规划", "定期组织对滨海湿地保护情况进行科学评估"⟩
theorem rule_d34e704fd617_12 (e : Evidence) :
    review check_d34e704fd617_12 e = .missing ↔ gap check_d34e704fd617_12 e :=
  gap_iff check_d34e704fd617_12 e
example : tests check_d34e704fd617_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第十八条（节选）　不适宜设立滨海湿地自然保护区、滨海湿地公园、滨海湿地保护小区的滨海湿地，县（区）人民政府林业主管部门应当根据滨海湿地实际情况，采取相应的保护措施，
根据实际情况办理
-/
def check_d34e704fd617_18 : Rule := ⟨"不适宜设立滨海湿地自然保护区、滨海湿地公园、滨海湿地保护小区的滨海湿地，县（区）人民政府林业主管部门", .circumstance, "根据滨海湿地实际情况", "采取相应的保护措施"⟩
theorem rule_d34e704fd617_18 (e : Evidence) :
    review check_d34e704fd617_18 e = .missing ↔ gap check_d34e704fd617_18 e :=
  gap_iff check_d34e704fd617_18 e
example : tests check_d34e704fd617_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第十一条（节选）　市、县（区）人民政府应当根据环境卫生专项规划，制定本地区生活垃圾分类设施的年度建设工作计划并组织实施。
依明示要求办理
-/
def check_27144837d422_11 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据环境卫生专项规划", "制定本地区生活垃圾分类设施的年度建设工作计划并组织实施"⟩
theorem rule_27144837d422_11 (e : Evidence) :
    review check_27144837d422_11 e = .missing ↔ gap check_27144837d422_11 e :=
  gap_iff check_27144837d422_11 e
example : tests check_27144837d422_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第十四条（节选）　市、县（区）人民政府应当按照政府指导、业主自愿、因地制宜、保障安全的原则，支持既有住宅增设电梯。
依明示要求办理
-/
def check_27f5de6fba15_14 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照政府指导、业主自愿、因地制宜、保障安全的原则", "支持既有住宅增设电梯"⟩
theorem rule_27f5de6fba15_14 (e : Evidence) :
    review check_27f5de6fba15_14 e = .missing ↔ gap check_27f5de6fba15_14 e :=
  gap_iff check_27f5de6fba15_14 e
example : tests check_27f5de6fba15_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第十四条（节选）　饮用水水源所在水功能区达不到功能要求的，市、县（区）人民政府生态环境主管部门应当按照饮用水水源安全保障规划和水质保护目标要求，制定本地区的年度重点水污染物排放总量削减和控制计划，
依明示要求办理
-/
def check_52b7c05a78a8_14 : Rule := ⟨"饮用水水源所在水功能区达不到功能要求的，市、县（区）人民政府生态环境主管部门", .instruction, "按照饮用水水源安全保障规划和水质保护目标要求", "制定本地区的年度重点水污染物排放总量削减和控制计划"⟩
theorem rule_52b7c05a78a8_14 (e : Evidence) :
    review check_52b7c05a78a8_14 e = .missing ↔ gap check_52b7c05a78a8_14 e :=
  gap_iff check_52b7c05a78a8_14 e
example : tests check_52b7c05a78a8_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第二十六条（节选）　市、县（区）人民政府应当按照国家和省有关规定要求，组织开展集中式饮用水源地规范化建设和安全保障达标建设。
依明示要求办理
-/
def check_52b7c05a78a8_26 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家和省有关规定要求", "组织开展集中式饮用水源地规范化建设和安全保障达标建设"⟩
theorem rule_52b7c05a78a8_26 (e : Evidence) :
    review check_52b7c05a78a8_26 e = .missing ↔ gap check_52b7c05a78a8_26 e :=
  gap_iff check_52b7c05a78a8_26 e
example : tests check_52b7c05a78a8_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第三十条（节选）　石化产业基地应当按照绿色低碳相关标准要求，科学规划建设集中供热、供冷等综合能源站以及配套的智慧能源服务平台，
依明示要求办理
-/
def check_b1fcfe8310a3_30 : Rule := ⟨"石化产业基地", .instruction, "按照绿色低碳相关标准要求", "科学规划建设集中供热、供冷等综合能源站以及配套的智慧能源服务平台"⟩
theorem rule_b1fcfe8310a3_30 (e : Evidence) :
    review check_b1fcfe8310a3_30 e = .missing ↔ gap check_b1fcfe8310a3_30 e :=
  gap_iff check_b1fcfe8310a3_30 e
example : tests check_b1fcfe8310a3_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

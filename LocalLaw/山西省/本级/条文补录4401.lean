import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三十条（节选）　确因保护和改善人居环境需要无法达到的，由所在地城市、县人民政府城乡建设规划主管部门会同有关部门组织专家进行技术审查，并制定相应的消防安全、防洪排涝、日照通风、景观环境等安全措施和保障方案。
会同分工核对
-/
def check_19d203796cb7_30 : Rule := ⟨"确因保护和改善人居环境需要无法达到的，", "所在地城市、县人民政府城乡建设规划主管部门", .assignment, .joint, "有关部门", "组织专家进行技术审查，并制定相应的消防安全、防洪排涝、日照通风、景观环境等安全措施和保障方案"⟩
theorem rule_19d203796cb7_30 (e : Evidence) :
    review check_19d203796cb7_30 e = outcome .assignment (e check_19d203796cb7_30).performed ∧
      outcome .assignment (e check_19d203796cb7_30).performed ≠ .pending ↔
    corresponds check_19d203796cb7_30 e ∧ outcome .assignment (e check_19d203796cb7_30).performed ≠ .pending :=
  review_iff check_19d203796cb7_30 e
example : tests check_19d203796cb7_30 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第三十一条（节选）　建设用地土壤污染状况调查报告由设区的市人民政府生态环境主管部门会同自然资源等主管部门组织评审；
会同分工核对
-/
def check_a3f3f8843a0e_31 : Rule := ⟨"建设用地土壤污染状况调查报告", "设区的市人民政府生态环境主管部门", .assignment, .joint, "自然资源等主管部门", "组织评审"⟩
theorem rule_a3f3f8843a0e_31 (e : Evidence) :
    review check_a3f3f8843a0e_31 e = outcome .assignment (e check_a3f3f8843a0e_31).performed ∧
      outcome .assignment (e check_a3f3f8843a0e_31).performed ≠ .pending ↔
    corresponds check_a3f3f8843a0e_31 e ∧ outcome .assignment (e check_a3f3f8843a0e_31).performed ≠ .pending :=
  review_iff check_a3f3f8843a0e_31 e
example : tests check_a3f3f8843a0e_31 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第五十一条（节选）　设区的市、县（市、区）人民政府市容环境卫生主管部门、农村垃圾管理部门应当会同有关部门，编制城乡生活垃圾管理应急预案，建立生活垃圾收集、运输、处理应急机制。
会同办理义务核对
-/
def check_87fdbc05e6f0_51 : Rule := ⟨"", "设区的市、县（市、区）人民政府市容环境卫生主管部门、农村垃圾管理部门", .duty, .joint, "有关部门", "编制城乡生活垃圾管理应急预案，建立生活垃圾收集、运输、处理应急机制"⟩
theorem rule_87fdbc05e6f0_51 (e : Evidence) :
    review check_87fdbc05e6f0_51 e = outcome .duty (e check_87fdbc05e6f0_51).performed ∧
      outcome .duty (e check_87fdbc05e6f0_51).performed ≠ .pending ↔
    corresponds check_87fdbc05e6f0_51 e ∧ outcome .duty (e check_87fdbc05e6f0_51).performed ≠ .pending :=
  review_iff check_87fdbc05e6f0_51 e
example : tests check_87fdbc05e6f0_51 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第二十一条（节选）　地方标准实施中需要解释的，由有关行政主管部门会同标准化行政主管部门负责解释。
会同分工核对
-/
def check_53ed42c2849c_21 : Rule := ⟨"地方标准实施中需要解释的，", "有关行政主管部门", .assignment, .joint, "标准化行政主管部门", "负责解释"⟩
theorem rule_53ed42c2849c_21 (e : Evidence) :
    review check_53ed42c2849c_21 e = outcome .assignment (e check_53ed42c2849c_21).performed ∧
      outcome .assignment (e check_53ed42c2849c_21).performed ≠ .pending ↔
    corresponds check_53ed42c2849c_21 e ∧ outcome .assignment (e check_53ed42c2849c_21).performed ≠ .pending :=
  review_iff check_53ed42c2849c_21 e
example : tests check_53ed42c2849c_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第三十四条（节选）　森林公园门票的收费标准，由省价格主管部门会同有关部门，根据体现公益、合理成本、分类定价和公开透明的原则，区别不同性质和特点确定。
会同分工核对
-/
def check_11f5a6be7026_34 : Rule := ⟨"森林公园门票的收费标准，", "省价格主管部门", .assignment, .joint, "有关部门", "根据体现公益、合理成本、分类定价和公开透明的原则，区别不同性质和特点确定"⟩
theorem rule_11f5a6be7026_34 (e : Evidence) :
    review check_11f5a6be7026_34 e = outcome .assignment (e check_11f5a6be7026_34).performed ∧
      outcome .assignment (e check_11f5a6be7026_34).performed ≠ .pending ↔
    corresponds check_11f5a6be7026_34 e ∧ outcome .assignment (e check_11f5a6be7026_34).performed ≠ .pending :=
  review_iff check_11f5a6be7026_34 e
example : tests check_11f5a6be7026_34 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第十六条（节选）　县（市、区）生态环境主管部门应当会同农业农村、自然资源等部门，根据当地实际情况编制农村生活污水处理设施建设规划。
会同办理义务核对
-/
def check_13905b1b4cad_16 : Rule := ⟨"", "县（市、区）生态环境主管部门", .duty, .joint, "农业农村、自然资源等部门", "根据当地实际情况编制农村生活污水处理设施建设规划"⟩
theorem rule_13905b1b4cad_16 (e : Evidence) :
    review check_13905b1b4cad_16 e = outcome .duty (e check_13905b1b4cad_16).performed ∧
      outcome .duty (e check_13905b1b4cad_16).performed ≠ .pending ↔
    corresponds check_13905b1b4cad_16 e ∧ outcome .duty (e check_13905b1b4cad_16).performed ≠ .pending :=
  review_iff check_13905b1b4cad_16 e
example : tests check_13905b1b4cad_16 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第十四条（节选）　省人民政府发展与改革行政主管部门应当会同同级经济和信息化、水行政和环境保护等部门，支持汾河流域内设区的市、县（市、区）人民政府落实主体功能区规划和国家产业结构调整指导目录，加快新兴产业发展；
会同办理义务核对
-/
def check_900383ee45fc_14 : Rule := ⟨"", "省人民政府发展与改革行政主管部门", .duty, .joint, "同级经济和信息化、水行政和环境保护等部门", "支持汾河流域内设区的市、县（市、区）人民政府落实主体功能区规划和国家产业结构调整指导目录，加快新兴产业发展"⟩
theorem rule_900383ee45fc_14 (e : Evidence) :
    review check_900383ee45fc_14 e = outcome .duty (e check_900383ee45fc_14).performed ∧
      outcome .duty (e check_900383ee45fc_14).performed ≠ .pending ↔
    corresponds check_900383ee45fc_14 e ∧ outcome .duty (e check_900383ee45fc_14).performed ≠ .pending :=
  review_iff check_900383ee45fc_14 e
example : tests check_900383ee45fc_14 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第二十二条（节选）　对破坏岩溶地下水系统、危及岩溶地下水续存的采矿活动，由县（市、区）人民政府水行政主管部门会同自然资源部门报请有批准权的人民政府或者有关行政主管部门，依法采取限采、停采或者封闭矿井等措施。
会同分工核对
-/
def check_24e5e4512db4_22 : Rule := ⟨"对破坏岩溶地下水系统、危及岩溶地下水续存的采矿活动，", "县（市、区）人民政府水行政主管部门", .assignment, .joint, "自然资源部门", "报请有批准权的人民政府或者有关行政主管部门，依法采取限采、停采或者封闭矿井等措施"⟩
theorem rule_24e5e4512db4_22 (e : Evidence) :
    review check_24e5e4512db4_22 e = outcome .assignment (e check_24e5e4512db4_22).performed ∧
      outcome .assignment (e check_24e5e4512db4_22).performed ≠ .pending ↔
    corresponds check_24e5e4512db4_22 e ∧ outcome .assignment (e check_24e5e4512db4_22).performed ≠ .pending :=
  review_iff check_24e5e4512db4_22 e
example : tests check_24e5e4512db4_22 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第四十二条（节选）　省人民政府发展改革、农业农村、粮食和储备主管部门应当会同自然资源、市场监督管理、统计等有关部门，建立健全粮食安全监测预警体系和粮食安全信息发布机制，对本行政区域内主要粮食品种的生产、需求、库存、价格等实行动态监测、分析预警。
会同办理义务核对
-/
def check_1921ee1cca1e_42 : Rule := ⟨"", "省人民政府发展改革、农业农村、粮食和储备主管部门", .duty, .joint, "自然资源、市场监督管理、统计等有关部门", "建立健全粮食安全监测预警体系和粮食安全信息发布机制，对本行政区域内主要粮食品种的生产、需求、库存、价格等实行动态监测、分析预警"⟩
theorem rule_1921ee1cca1e_42 (e : Evidence) :
    review check_1921ee1cca1e_42 e = outcome .duty (e check_1921ee1cca1e_42).performed ∧
      outcome .duty (e check_1921ee1cca1e_42).performed ≠ .pending ↔
    corresponds check_1921ee1cca1e_42 e ∧ outcome .duty (e check_1921ee1cca1e_42).performed ≠ .pending :=
  review_iff check_1921ee1cca1e_42 e
example : tests check_1921ee1cca1e_42 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第二十三条（节选）　重点用能单位由省人民政府节能主管部门会同统计等部门定期公布。
会同分工核对
-/
def check_97994a3462b1_23 : Rule := ⟨"重点用能单位", "省人民政府节能主管部门", .assignment, .joint, "统计等部门", "定期公布"⟩
theorem rule_97994a3462b1_23 (e : Evidence) :
    review check_97994a3462b1_23 e = outcome .assignment (e check_97994a3462b1_23).performed ∧
      outcome .assignment (e check_97994a3462b1_23).performed ≠ .pending ↔
    corresponds check_97994a3462b1_23 e ∧ outcome .assignment (e check_97994a3462b1_23).performed ≠ .pending :=
  review_iff check_97994a3462b1_23 e
example : tests check_97994a3462b1_23 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

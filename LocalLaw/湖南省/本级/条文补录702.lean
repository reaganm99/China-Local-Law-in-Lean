import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门应当推进企业、行业、城市、个人、跨境可信数据空间建设运营，推动数据资源安全流通与价值释放。
县级以上职责
-/
def check_466adab482f1_43 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "推进企业、行业、城市、个人、跨境可信数据空间建设运营，推动数据资源安全流通与价值释放", false⟩
theorem rule_466adab482f1_43 (xs : List Entry) :
    review check_466adab482f1_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_466adab482f1_43 x :=
  witness _ _
example : tests check_466adab482f1_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门应当制定完善数据领域人才引进、培育、激励机制，培养数据创新型、应用型、融合型人才。
县级以上职责
-/
def check_466adab482f1_46 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "制定完善数据领域人才引进、培育、激励机制，培养数据创新型、应用型、融合型人才", false⟩
theorem rule_466adab482f1_46 (xs : List Entry) :
    review check_466adab482f1_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_466adab482f1_46 x :=
  witness _ _
example : tests check_466adab482f1_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第五十条（节选）　县级以上人民政府市场监督管理部门应当依职权加强对数据流通交易主体、数据交易场所以及数据流通交易活动的监管，健全反不正当竞争和反垄断监管执法机制，依法及时查处相关违法行为。
县级以上职责
-/
def check_466adab482f1_50 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理部门", "依职权加强对数据流通交易主体、数据交易场所以及数据流通交易活动的监管，健全反不正当竞争和反垄断监管执法机制，依法及时查处相关违法行为", false⟩
theorem rule_466adab482f1_50 (xs : List Entry) :
    review check_466adab482f1_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_466adab482f1_50 x :=
  witness _ _
example : tests check_466adab482f1_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第六条（节选）　县级以上人民政府文物行政部门和教育、科技、新闻、出版、广播电视等行政部门应当做好文物保护的宣传教育工作，提高全社会的文物保护意识。
县级以上职责
-/
def check_62f449e0197c_6 : Rule := ⟨.countyUp, "县级以上人民政府文物行政部门和教育、科技、新闻、出版、广播电视等行政部门", "做好文物保护的宣传教育工作，提高全社会的文物保护意识", false⟩
theorem rule_62f449e0197c_6 (xs : List Entry) :
    review check_62f449e0197c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62f449e0197c_6 x :=
  witness _ _
example : tests check_62f449e0197c_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第四条（节选）　县级以上人民政府自然资源、住房和城乡建设、人力资源和社会保障等部门应当对建设工程项目规划、设计、施工、监理等单位从业人员进行必要的无障碍环境知识培训。
县级以上职责
-/
def check_16f71831bde0_4 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、住房和城乡建设、人力资源和社会保障等部门", "对建设工程项目规划、设计、施工、监理等单位从业人员进行必要的无障碍环境知识培训", false⟩
theorem rule_16f71831bde0_4 (xs : List Entry) :
    review check_16f71831bde0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16f71831bde0_4 x :=
  witness _ _
example : tests check_16f71831bde0_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第二十条（节选）　任何单位和个人不得非法设置收费项目，提高收费标准，扩大收费范围。
普遍禁止
-/
def check_fd04f3864540_20 : Rule := ⟨.publicActors, "任何单位和个人", "非法设置收费项目，提高收费标准，扩大收费范围", true⟩
theorem rule_fd04f3864540_20 (xs : List Entry) :
    review check_fd04f3864540_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd04f3864540_20 x :=
  witness _ _
example : tests check_fd04f3864540_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第十五条（节选）　县级以上人民政府林业行政主管部门应当按照保障林产品质量安全的要求，制定并组织实施林产品质量安全监测计划，依法对林产品进行监督抽查。
县级以上职责
-/
def check_476285bee129_15 : Rule := ⟨.countyUp, "县级以上人民政府林业行政主管部门", "按照保障林产品质量安全的要求，制定并组织实施林产品质量安全监测计划，依法对林产品进行监督抽查", false⟩
theorem rule_476285bee129_15 (xs : List Entry) :
    review check_476285bee129_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_476285bee129_15 x :=
  witness _ _
example : tests check_476285bee129_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当建立健全档案工作制度规范，明确人员管理本单位档案，按照规定向有关档案馆移交档案，并对所属单位和基层群众性自治组织等的档案工作实行监督和指导。
乡镇和街道职责
-/
def check_8a4430e6e9e7_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全档案工作制度规范，明确人员管理本单位档案，按照规定向有关档案馆移交档案，并对所属单位和基层群众性自治组织等的档案工作实行监督和指导", false⟩
theorem rule_8a4430e6e9e7_4 (xs : List Entry) :
    review check_8a4430e6e9e7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a4430e6e9e7_4 x :=
  witness _ _
example : tests check_8a4430e6e9e7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第二十八条（节选）　任何单位和个人不得圈占摄影、摄像位置向摄影、摄像的游客收取费用。
普遍禁止
-/
def check_38973eedc423_28 : Rule := ⟨.publicActors, "任何单位和个人", "圈占摄影、摄像位置向摄影、摄像的游客收取费用", true⟩
theorem rule_38973eedc423_28 (xs : List Entry) :
    review check_38973eedc423_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38973eedc423_28 x :=
  witness _ _
example : tests check_38973eedc423_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第三十一条（节选）　县级以上人民政府林业主管部门应当加强森林公园总体规划执行情况的指导和监督检查，及时发现和纠正违反规定的行为。
县级以上职责
-/
def check_38973eedc423_31 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "加强森林公园总体规划执行情况的指导和监督检查，及时发现和纠正违反规定的行为", false⟩
theorem rule_38973eedc423_31 (xs : List Entry) :
    review check_38973eedc423_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38973eedc423_31 x :=
  witness _ _
example : tests check_38973eedc423_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第十五条（节选）　任何单位和个人不得携带火种、易燃易爆物品以及其他可能引起森林火灾的物品进入森林防火区。
普遍禁止
-/
def check_fed5621a1f4d_15 : Rule := ⟨.publicActors, "任何单位和个人", "携带火种、易燃易爆物品以及其他可能引起森林火灾的物品进入森林防火区", true⟩
theorem rule_fed5621a1f4d_15 (xs : List Entry) :
    review check_fed5621a1f4d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fed5621a1f4d_15 x :=
  witness _ _
example : tests check_fed5621a1f4d_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185298815bb7fd8
原文节选
第二条（节选）　村民委员会、居民委员会应当确定气象灾害信息员，及时传递预警信息，协助做好防灾避灾工作。
村居委员会职责
-/
def check_079f02ecaa64_2 : Rule := ⟨.committees, "村民委员会、居民委员会", "确定气象灾害信息员，及时传递预警信息，协助做好防灾避灾工作", false⟩
theorem rule_079f02ecaa64_2 (xs : List Entry) :
    review check_079f02ecaa64_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_079f02ecaa64_2 x :=
  witness _ _
example : tests check_079f02ecaa64_2 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第九条（节选）　县级以上人民政府或者其授权的部门应当依法确定水利工程产权，颁发产权证书。
县级以上职责
-/
def check_d4af416641b6_9 : Rule := ⟨.countyUp, "县级以上人民政府或者其授权的部门", "依法确定水利工程产权，颁发产权证书", false⟩
theorem rule_d4af416641b6_9 (xs : List Entry) :
    review check_d4af416641b6_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4af416641b6_9 x :=
  witness _ _
example : tests check_d4af416641b6_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第十三条（节选）　县级以上人民政府应急指挥机构、水行政主管部门、水文机构应当按照规定权限及时向社会统一发布水文情报预报预警。
县级以上职责
-/
def check_989158f71ca5_13 : Rule := ⟨.countyUp, "县级以上人民政府应急指挥机构、水行政主管部门、水文机构", "按照规定权限及时向社会统一发布水文情报预报预警", false⟩
theorem rule_989158f71ca5_13 (xs : List Entry) :
    review check_989158f71ca5_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_989158f71ca5_13 x :=
  witness _ _
example : tests check_989158f71ca5_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照规定职责做好本行政区域的水污染防治工作。
乡镇和街道职责
-/
def check_dae270e2313d_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定职责做好本行政区域的水污染防治工作", false⟩
theorem rule_dae270e2313d_3 (xs : List Entry) :
    review check_dae270e2313d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dae270e2313d_3 x :=
  witness _ _
example : tests check_dae270e2313d_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第十八条（节选）　县级以上人民政府住房和城乡建设、城市管理主管部门应当建立污水处理厂、提升泵站、污水管网一体化调度机制。
县级以上职责
-/
def check_dae270e2313d_18 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设、城市管理主管部门", "建立污水处理厂、提升泵站、污水管网一体化调度机制", false⟩
theorem rule_dae270e2313d_18 (xs : List Entry) :
    review check_dae270e2313d_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dae270e2313d_18 x :=
  witness _ _
example : tests check_dae270e2313d_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第十九条（节选）　县级以上人民政府住房和城乡建设主管部门应当会同生态环境等部门建立乡镇污水处理设施运营管理长效机制，保障污水处理设施正常运行。
县级以上职责
-/
def check_dae270e2313d_19 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设主管部门", "会同生态环境等部门建立乡镇污水处理设施运营管理长效机制，保障污水处理设施正常运行", false⟩
theorem rule_dae270e2313d_19 (xs : List Entry) :
    review check_dae270e2313d_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dae270e2313d_19 x :=
  witness _ _
example : tests check_dae270e2313d_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第二十二条（节选）　县级以上人民政府农业农村主管部门应当督促水产养殖户对养殖尾水进行处理后达标排放或者循环利用，在集中连片水产养殖区推广建设尾水生态化治理工程，推进养殖尾水循环利用。
县级以上职责
-/
def check_dae270e2313d_22 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "督促水产养殖户对养殖尾水进行处理后达标排放或者循环利用，在集中连片水产养殖区推广建设尾水生态化治理工程，推进养殖尾水循环利用", false⟩
theorem rule_dae270e2313d_22 (xs : List Entry) :
    review check_dae270e2313d_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dae270e2313d_22 x :=
  witness _ _
example : tests check_dae270e2313d_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助上级人民政府及其有关部门做好辖区内采砂船舶（机具）集中停放、河道采砂纠纷调处、采区现场监督等河道采砂管理工作。
乡镇和街道职责
-/
def check_21f949f58c39_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助上级人民政府及其有关部门做好辖区内采砂船舶（机具）集中停放、河道采砂纠纷调处、采区现场监督等河道采砂管理工作", false⟩
theorem rule_21f949f58c39_5 (xs : List Entry) :
    review check_21f949f58c39_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21f949f58c39_5 x :=
  witness _ _
example : tests check_21f949f58c39_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第十三条（节选）　任何单位和个人不得指使、强令货运车辆驾驶人违法超限超载运输。
普遍禁止
-/
def check_58d2dc9e7847_13 : Rule := ⟨.publicActors, "任何单位和个人", "指使、强令货运车辆驾驶人违法超限超载运输", true⟩
theorem rule_58d2dc9e7847_13 (xs : List Entry) :
    review check_58d2dc9e7847_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58d2dc9e7847_13 x :=
  witness _ _
example : tests check_58d2dc9e7847_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第十六条（节选）　县级以上人民政府交通运输主管部门应当发挥行业协会作用，加强道路货物运输成本价格信息监测和发布，引导运输价格合理形成、运力合理配置和利用，维护道路运输市场正常竞争秩序。
县级以上职责
-/
def check_58d2dc9e7847_16 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "发挥行业协会作用，加强道路货物运输成本价格信息监测和发布，引导运输价格合理形成、运力合理配置和利用，维护道路运输市场正常竞争秩序", false⟩
theorem rule_58d2dc9e7847_16 (xs : List Entry) :
    review check_58d2dc9e7847_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58d2dc9e7847_16 x :=
  witness _ _
example : tests check_58d2dc9e7847_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第四条（节选）　县级以上人民政府应当将法律援助工作纳入国民经济和社会发展规划，将法律援助经费列入同级财政预算，保障法律援助事业与经济、社会协调发展。
县级以上职责
-/
def check_750fb3fb3356_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将法律援助工作纳入国民经济和社会发展规划，将法律援助经费列入同级财政预算，保障法律援助事业与经济、社会协调发展", false⟩
theorem rule_750fb3fb3356_4 (xs : List Entry) :
    review check_750fb3fb3356_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_750fb3fb3356_4 x :=
  witness _ _
example : tests check_750fb3fb3356_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第二十九条（节选）　县级以上人民政府应当对地理信息产业新业态、新模式采取包容审慎的监督管理原则，指导和支持地理信息产业创新发展。
县级以上职责
-/
def check_9f50402cc913_29 : Rule := ⟨.countyUp, "县级以上人民政府", "对地理信息产业新业态、新模式采取包容审慎的监督管理原则，指导和支持地理信息产业创新发展", false⟩
theorem rule_9f50402cc913_29 (xs : List Entry) :
    review check_9f50402cc913_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f50402cc913_29 x :=
  witness _ _
example : tests check_9f50402cc913_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第五十二条（节选）　各级人民政府及其有关行政管理部门应当支持消费者权益保护委员会履行法定职责。
各级职责
-/
def check_9719d3949c56_52 : Rule := ⟨.localLevels, "各级人民政府及其有关行政管理部门", "支持消费者权益保护委员会履行法定职责", false⟩
theorem rule_9719d3949c56_52 (xs : List Entry) :
    review check_9719d3949c56_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9719d3949c56_52 x :=
  witness _ _
example : tests check_9719d3949c56_52 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十一条（节选）　县级以上人民政府应当对在湘江保护工作中做出显著成绩的单位和个人给予表彰奖励。
县级以上职责
-/
def check_e44140fc931c_11 : Rule := ⟨.countyUp, "县级以上人民政府", "对在湘江保护工作中做出显著成绩的单位和个人给予表彰奖励", false⟩
theorem rule_e44140fc931c_11 (xs : List Entry) :
    review check_e44140fc931c_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e44140fc931c_11 x :=
  witness _ _
example : tests check_e44140fc931c_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第三条（节选）　县级以上人民政府应当在人才、技术、资金等方面给予保障，支持乡（镇）人民政府、街道办事处履行环境保护职责。
县级以上职责
-/
def check_42e9a6b7bb1e_3 : Rule := ⟨.countyUp, "县级以上人民政府", "在人才、技术、资金等方面给予保障，支持乡（镇）人民政府、街道办事处履行环境保护职责", false⟩
theorem rule_42e9a6b7bb1e_3 (xs : List Entry) :
    review check_42e9a6b7bb1e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42e9a6b7bb1e_3 x :=
  witness _ _
example : tests check_42e9a6b7bb1e_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第三十四条（节选）　县级以上人民政府应当按照国家有关标准和技术规范划定环境监测站（点）的保护范围，设立标志。
县级以上职责
-/
def check_42e9a6b7bb1e_34 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家有关标准和技术规范划定环境监测站（点）的保护范围，设立标志", false⟩
theorem rule_42e9a6b7bb1e_34 (xs : List Entry) :
    review check_42e9a6b7bb1e_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42e9a6b7bb1e_34 x :=
  witness _ _
example : tests check_42e9a6b7bb1e_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第三十五条（节选）　任何单位和个人不得指使或者变相指使环境监测服务机构弄虚作假。
普遍禁止
-/
def check_42e9a6b7bb1e_35 : Rule := ⟨.publicActors, "任何单位和个人", "指使或者变相指使环境监测服务机构弄虚作假", true⟩
theorem rule_42e9a6b7bb1e_35 (xs : List Entry) :
    review check_42e9a6b7bb1e_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_42e9a6b7bb1e_35 x :=
  witness _ _
example : tests check_42e9a6b7bb1e_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当宣传现场救护基本知识，动员辖区内居民参与现场救护以及相关基本知识与技能培训。
乡镇和街道职责
-/
def check_8d908d3a1c8b_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "宣传现场救护基本知识，动员辖区内居民参与现场救护以及相关基本知识与技能培训", false⟩
theorem rule_8d908d3a1c8b_5 (xs : List Entry) :
    review check_8d908d3a1c8b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d908d3a1c8b_5 x :=
  witness _ _
example : tests check_8d908d3a1c8b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第五条（节选）　县级以上人民政府公安机关应当依法打击、防范盗窃和破坏电力设施等危害电力安全运行的违法犯罪行为。
县级以上职责
-/
def check_bde946273f03_5 : Rule := ⟨.countyUp, "县级以上人民政府公安机关", "依法打击、防范盗窃和破坏电力设施等危害电力安全运行的违法犯罪行为", false⟩
theorem rule_bde946273f03_5 (xs : List Entry) :
    review check_bde946273f03_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bde946273f03_5 x :=
  witness _ _
example : tests check_bde946273f03_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第九条（节选）　任何单位和个人不得擅自变更经批准的电力发展规划。
普遍禁止
-/
def check_bde946273f03_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更经批准的电力发展规划", true⟩
theorem rule_bde946273f03_9 (xs : List Entry) :
    review check_bde946273f03_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bde946273f03_9 x :=
  witness _ _
example : tests check_bde946273f03_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第十七条（节选）　各级人民政府以及有关部门、人民法院、人民检察院应当坚持源头预防，将预防矛盾纠纷贯穿重大决策、行政执法、司法诉讼等全过程，加强舆情监测，及时分析研判风险隐患，减少矛盾纠纷的产生。
各级职责
-/
def check_5972eb4140d5_17 : Rule := ⟨.localLevels, "各级人民政府以及有关部门、人民法院、人民检察院", "坚持源头预防，将预防矛盾纠纷贯穿重大决策、行政执法、司法诉讼等全过程，加强舆情监测，及时分析研判风险隐患，减少矛盾纠纷的产生", false⟩
theorem rule_5972eb4140d5_17 (xs : List Entry) :
    review check_5972eb4140d5_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5972eb4140d5_17 x :=
  witness _ _
example : tests check_5972eb4140d5_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第二十一条（节选）　县级以上人民政府以及有关部门、人民法院、人民检察院应当健全矛盾纠纷隐患排查机制，采取定期和不定期方式开展矛盾纠纷隐患排查，并加强对重点地区、重点领域、重点人群、重点时段的集中排查和多发易发领域的专项排查。
县级以上职责
-/
def check_5972eb4140d5_21 : Rule := ⟨.countyUp, "县级以上人民政府以及有关部门、人民法院、人民检察院", "健全矛盾纠纷隐患排查机制，采取定期和不定期方式开展矛盾纠纷隐患排查，并加强对重点地区、重点领域、重点人群、重点时段的集中排查和多发易发领域的专项排查", false⟩
theorem rule_5972eb4140d5_21 (xs : List Entry) :
    review check_5972eb4140d5_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5972eb4140d5_21 x :=
  witness _ _
example : tests check_5972eb4140d5_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第二十七条（节选）　县级以上人民政府知识产权主管部门应当强化知识产权质量导向，引导自然人、法人和非法人组织依法申请专利和商标注册，依法查处不以保护创新为目的的非正常专利申请行为和不以使用为目的的恶意申请商标注册。
县级以上职责
-/
def check_e35dfb48d30c_27 : Rule := ⟨.countyUp, "县级以上人民政府知识产权主管部门", "强化知识产权质量导向，引导自然人、法人和非法人组织依法申请专利和商标注册，依法查处不以保护创新为目的的非正常专利申请行为和不以使用为目的的恶意申请商标注册", false⟩
theorem rule_e35dfb48d30c_27 (xs : List Entry) :
    review check_e35dfb48d30c_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e35dfb48d30c_27 x :=
  witness _ _
example : tests check_e35dfb48d30c_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第三十二条（节选）　县级以上人民政府负有知识产权管理职责的部门、司法行政部门应当对调解组织开展知识产权纠纷调解提供必要的支持和指导。
县级以上职责
-/
def check_e35dfb48d30c_32 : Rule := ⟨.countyUp, "县级以上人民政府负有知识产权管理职责的部门、司法行政部门", "对调解组织开展知识产权纠纷调解提供必要的支持和指导", false⟩
theorem rule_e35dfb48d30c_32 (xs : List Entry) :
    review check_e35dfb48d30c_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e35dfb48d30c_32 x :=
  witness _ _
example : tests check_e35dfb48d30c_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第二十四条（节选）　任何单位和个人不得擅自进入他人依法设立的矿区范围内采矿。
普遍禁止
-/
def check_f909db27834b_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自进入他人依法设立的矿区范围内采矿", true⟩
theorem rule_f909db27834b_24 (xs : List Entry) :
    review check_f909db27834b_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f909db27834b_24 x :=
  witness _ _
example : tests check_f909db27834b_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第八条（节选）　村（居）民委员会应当定期公示新增领取社会保险待遇的人员名单。
村居委员会职责
-/
def check_6201debd981a_8 : Rule := ⟨.committees, "村（居）民委员会", "定期公示新增领取社会保险待遇的人员名单", false⟩
theorem rule_6201debd981a_8 (xs : List Entry) :
    review check_6201debd981a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6201debd981a_8 x :=
  witness _ _
example : tests check_6201debd981a_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第三十条（节选）　县级以上人民政府社会保险行政等部门应当建立健全社会保险基金监督举报和奖励制度，畅通社会监督渠道，公布举报方式，并为举报人保密。
县级以上职责
-/
def check_6201debd981a_30 : Rule := ⟨.countyUp, "县级以上人民政府社会保险行政等部门", "建立健全社会保险基金监督举报和奖励制度，畅通社会监督渠道，公布举报方式，并为举报人保密", false⟩
theorem rule_6201debd981a_30 (xs : List Entry) :
    review check_6201debd981a_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6201debd981a_30 x :=
  witness _ _
example : tests check_6201debd981a_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当加强教育科研、医疗卫生、社会保障、知识产权、生态环境、自然资源等领域社会诚信建设，促进社会文明进步，维护社会和谐稳定。
县级以上职责
-/
def check_891491d45673_9 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加强教育科研、医疗卫生、社会保障、知识产权、生态环境、自然资源等领域社会诚信建设，促进社会文明进步，维护社会和谐稳定", false⟩
theorem rule_891491d45673_9 (xs : List Entry) :
    review check_891491d45673_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_891491d45673_9 x :=
  witness _ _
example : tests check_891491d45673_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第七条（节选）　县级以上人民政府应当采取资金资助、政策扶持等措施,鼓励社会科学类社会组织、学校、研究机构、企业事业单位和其他组织结合各自特点,创建社会科学普及基地,开展社会科学普及活动。
县级以上职责
-/
def check_2944a0f4e6bb_7 : Rule := ⟨.countyUp, "县级以上人民政府", "采取资金资助、政策扶持等措施,鼓励社会科学类社会组织、学校、研究机构、企业事业单位和其他组织结合各自特点,创建社会科学普及基地,开展社会科学普及活动", false⟩
theorem rule_2944a0f4e6bb_7 (xs : List Entry) :
    review check_2944a0f4e6bb_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2944a0f4e6bb_7 x :=
  witness _ _
example : tests check_2944a0f4e6bb_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文节选
第二条（节选）　县级以上人民政府应当将社区治理纳入本行政区域国民经济和社会发展规划，制定并完善社区治理政策，定期研究社区治理工作，加强社区治理能力建设。
县级以上职责
-/
def check_e4aae208fec7_2 : Rule := ⟨.countyUp, "县级以上人民政府", "将社区治理纳入本行政区域国民经济和社会发展规划，制定并完善社区治理政策，定期研究社区治理工作，加强社区治理能力建设", false⟩
theorem rule_e4aae208fec7_2 (xs : List Entry) :
    review check_e4aae208fec7_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4aae208fec7_2 x :=
  witness _ _
example : tests check_e4aae208fec7_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文节选
第十六条（节选）　各级人民政府应当统筹各类公益慈善和志愿服务资源，加强志愿服务平台和队伍建设，引导社区志愿者、社会慈善资源和新就业群体等参与社区治理。
各级职责
-/
def check_e4aae208fec7_16 : Rule := ⟨.localLevels, "各级人民政府", "统筹各类公益慈善和志愿服务资源，加强志愿服务平台和队伍建设，引导社区志愿者、社会慈善资源和新就业群体等参与社区治理", false⟩
theorem rule_e4aae208fec7_16 (xs : List Entry) :
    review check_e4aae208fec7_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4aae208fec7_16 x :=
  witness _ _
example : tests check_e4aae208fec7_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第十一条（节选）　县级以上人民政府文化和旅游、新闻出版、广播电视行政部门应当根据本行政区域内科普工作的规划和计划，利用宣传媒介，多形式、多层次、多渠道地开展科普宣传教育。
县级以上职责
-/
def check_b78ca03ad620_11 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游、新闻出版、广播电视行政部门", "根据本行政区域内科普工作的规划和计划，利用宣传媒介，多形式、多层次、多渠道地开展科普宣传教育", false⟩
theorem rule_b78ca03ad620_11 (xs : List Entry) :
    review check_b78ca03ad620_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b78ca03ad620_11 x :=
  witness _ _
example : tests check_b78ca03ad620_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第十二条（节选）　县级以上人民政府卫生健康、民政行政部门应当结合爱国卫生、预防保健、健康教育、常见病与多发病防治、计划生育、优生优育和殡葬改革等工作，加强科学技术知识的宣传和普及。
县级以上职责
-/
def check_b78ca03ad620_12 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政行政部门", "结合爱国卫生、预防保健、健康教育、常见病与多发病防治、计划生育、优生优育和殡葬改革等工作，加强科学技术知识的宣传和普及", false⟩
theorem rule_b78ca03ad620_12 (xs : List Entry) :
    review check_b78ca03ad620_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b78ca03ad620_12 x :=
  witness _ _
example : tests check_b78ca03ad620_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第十三条（节选）　县级以上人民政府工业和信息化、生态环境、市场监督管理和其他有关行政部门应当结合各自职责，做好科普工作。
县级以上职责
-/
def check_b78ca03ad620_13 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、生态环境、市场监督管理和其他有关行政部门", "结合各自职责，做好科普工作", false⟩
theorem rule_b78ca03ad620_13 (xs : List Entry) :
    review check_b78ca03ad620_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b78ca03ad620_13 x :=
  witness _ _
example : tests check_b78ca03ad620_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第二十条（节选）　各级人民政府应当将科普工作经费纳入财政预算，及时划拨，并随着经济的发展，按照国家有关规定确保增长。
各级职责
-/
def check_b78ca03ad620_20 : Rule := ⟨.localLevels, "各级人民政府", "将科普工作经费纳入财政预算，及时划拨，并随着经济的发展，按照国家有关规定确保增长", false⟩
theorem rule_b78ca03ad620_20 (xs : List Entry) :
    review check_b78ca03ad620_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b78ca03ad620_20 x :=
  witness _ _
example : tests check_b78ca03ad620_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第十九条（节选）　任何单位和个人不得擅自设置、移动、涂污、损毁保护标志。
普遍禁止
-/
def check_01b09441d620_19 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂污、损毁保护标志", true⟩
theorem rule_01b09441d620_19 (xs : List Entry) :
    review check_01b09441d620_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01b09441d620_19 x :=
  witness _ _
example : tests check_01b09441d620_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第六条（节选）　县级以上人民政府以及湘江新区、中国（湖南）自由贸易试验区、有关开发区的管理机构应当统筹整合资源，完善政产学研医协同创新体系，鼓励社会力量投入细胞和基因领域的创新和产业发展，促进产业集聚，推动产业链上下游协同发展。
县级以上职责
-/
def check_872ae7fb70a9_6 : Rule := ⟨.countyUp, "县级以上人民政府以及湘江新区、中国（湖南）自由贸易试验区、有关开发区的管理机构", "统筹整合资源，完善政产学研医协同创新体系，鼓励社会力量投入细胞和基因领域的创新和产业发展，促进产业集聚，推动产业链上下游协同发展", false⟩
theorem rule_872ae7fb70a9_6 (xs : List Entry) :
    review check_872ae7fb70a9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_872ae7fb70a9_6 x :=
  witness _ _
example : tests check_872ae7fb70a9_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第五条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当加强统计法律法规宣传教育工作，普及统计知识，增强全社会支持、配合统计工作的意识。
县级以上职责
-/
def check_e7735d7e2f8d_5 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "加强统计法律法规宣传教育工作，普及统计知识，增强全社会支持、配合统计工作的意识", false⟩
theorem rule_e7735d7e2f8d_5 (xs : List Entry) :
    review check_e7735d7e2f8d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7735d7e2f8d_5 x :=
  witness _ _
example : tests check_e7735d7e2f8d_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当配备专职或者兼职统计人员，履行统计职责，在统计业务上受上级人民政府统计机构的领导。
乡镇和街道职责
-/
def check_e7735d7e2f8d_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配备专职或者兼职统计人员，履行统计职责，在统计业务上受上级人民政府统计机构的领导", false⟩
theorem rule_e7735d7e2f8d_6 (xs : List Entry) :
    review check_e7735d7e2f8d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7735d7e2f8d_6 x :=
  witness _ _
example : tests check_e7735d7e2f8d_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第九条（节选）　县级以上人民政府统计机构和有关部门应当加强对统计调查对象统计基础工作的指导和服务。
县级以上职责
-/
def check_e7735d7e2f8d_9 : Rule := ⟨.countyUp, "县级以上人民政府统计机构和有关部门", "加强对统计调查对象统计基础工作的指导和服务", false⟩
theorem rule_e7735d7e2f8d_9 (xs : List Entry) :
    review check_e7735d7e2f8d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7735d7e2f8d_9 x :=
  witness _ _
example : tests check_e7735d7e2f8d_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第十四条（节选）　县级以上人民政府统计机构应当以统计基本单位名录库作为政府统计调查的基础，利用有关部门提供的信息动态及时更新本行政区域内统计基本单位名录库。
县级以上职责
-/
def check_e7735d7e2f8d_14 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "以统计基本单位名录库作为政府统计调查的基础，利用有关部门提供的信息动态及时更新本行政区域内统计基本单位名录库", false⟩
theorem rule_e7735d7e2f8d_14 (xs : List Entry) :
    review check_e7735d7e2f8d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7735d7e2f8d_14 x :=
  witness _ _
example : tests check_e7735d7e2f8d_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第十五条（节选）　县级以上人民政府统计机构和有关部门应当加强对采取政府购买服务方式委托开展的统计活动的监督管理。
县级以上职责
-/
def check_e7735d7e2f8d_15 : Rule := ⟨.countyUp, "县级以上人民政府统计机构和有关部门", "加强对采取政府购买服务方式委托开展的统计活动的监督管理", false⟩
theorem rule_e7735d7e2f8d_15 (xs : List Entry) :
    review check_e7735d7e2f8d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7735d7e2f8d_15 x :=
  witness _ _
example : tests check_e7735d7e2f8d_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019adcd4fef018e9
原文节选
第十八条（节选）　县级以上人民政府统计机构和有关部门应当根据工作实际和需要，有计划地对统计从业人员进行培训，提高统计从业人员的业务素质、法律素养和职业道德水平。
县级以上职责
-/
def check_e7735d7e2f8d_18 : Rule := ⟨.countyUp, "县级以上人民政府统计机构和有关部门", "根据工作实际和需要，有计划地对统计从业人员进行培训，提高统计从业人员的业务素质、法律素养和职业道德水平", false⟩
theorem rule_e7735d7e2f8d_18 (xs : List Entry) :
    review check_e7735d7e2f8d_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7735d7e2f8d_18 x :=
  witness _ _
example : tests check_e7735d7e2f8d_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第三十三条（节选）　县级以上人民政府科技主管部门应当将绿色建筑关键技术列入科技研发的重点领域，支持绿色建筑公共技术服务平台和研发机构建设。
县级以上职责
-/
def check_373c4c22b665_33 : Rule := ⟨.countyUp, "县级以上人民政府科技主管部门", "将绿色建筑关键技术列入科技研发的重点领域，支持绿色建筑公共技术服务平台和研发机构建设", false⟩
theorem rule_373c4c22b665_33 (xs : List Entry) :
    review check_373c4c22b665_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_373c4c22b665_33 x :=
  witness _ _
example : tests check_373c4c22b665_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第四十八条（节选）　县级以上人民政府及其农业农村、工业和信息化、商务等部门应当推动新一代信息技术与种植业、林业、畜牧业和渔业等深度融合，加强数字乡村建设，推动农村仓储、物流、冷链设施的数字化建设，促进大数据、物联网、人工智能、区块链在农业生产、加工、经营中的运用。
县级以上职责
-/
def check_b68416f482f4_48 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、工业和信息化、商务等部门", "推动新一代信息技术与种植业、林业、畜牧业和渔业等深度融合，加强数字乡村建设，推动农村仓储、物流、冷链设施的数字化建设，促进大数据、物联网、人工智能、区块链在农业生产、加工、经营中的运用", false⟩
theorem rule_b68416f482f4_48 (xs : List Entry) :
    review check_b68416f482f4_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b68416f482f4_48 x :=
  witness _ _
example : tests check_b68416f482f4_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第四十九条（节选）　县级以上人民政府及其文化和旅游、市场监督管理等部门应当推进文化、旅游、餐饮、娱乐、家政等生活性服务业和数字技术深度融合，整合利用线上线下资源，发展体验式消费、个性需求定制服务等新业态。
县级以上职责
-/
def check_b68416f482f4_49 : Rule := ⟨.countyUp, "县级以上人民政府及其文化和旅游、市场监督管理等部门", "推进文化、旅游、餐饮、娱乐、家政等生活性服务业和数字技术深度融合，整合利用线上线下资源，发展体验式消费、个性需求定制服务等新业态", false⟩
theorem rule_b68416f482f4_49 (xs : List Entry) :
    review check_b68416f482f4_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b68416f482f4_49 x :=
  witness _ _
example : tests check_b68416f482f4_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第五十条（节选）　县级以上人民政府及其商务、工业和信息化、农业农村等部门应当引导和支持电子商务平台、电子商务服务体系发展，推动工业电子商务普及应用，发展农业电子商务，培育社交电子商务、直播电子商务等新业态新模式。
县级以上职责
-/
def check_b68416f482f4_50 : Rule := ⟨.countyUp, "县级以上人民政府及其商务、工业和信息化、农业农村等部门", "引导和支持电子商务平台、电子商务服务体系发展，推动工业电子商务普及应用，发展农业电子商务，培育社交电子商务、直播电子商务等新业态新模式", false⟩
theorem rule_b68416f482f4_50 (xs : List Entry) :
    review check_b68416f482f4_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b68416f482f4_50 x :=
  witness _ _
example : tests check_b68416f482f4_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第三十条（节选）　村（居）民委员会应当督促承包人履行耕地质量保护责任，组织、引导承包人改良土壤、培肥地力。
村居委员会职责
-/
def check_76716ab7445e_30 : Rule := ⟨.committees, "村（居）民委员会", "督促承包人履行耕地质量保护责任，组织、引导承包人改良土壤、培肥地力", false⟩
theorem rule_76716ab7445e_30 (xs : List Entry) :
    review check_76716ab7445e_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76716ab7445e_30 x :=
  witness _ _
example : tests check_76716ab7445e_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第四条（节选）　县级以上人民政府应当建立健全符合中等职业学校多元化发展要求的成本分担机制。
县级以上职责
-/
def check_387dd6040a52_4 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全符合中等职业学校多元化发展要求的成本分担机制", false⟩
theorem rule_387dd6040a52_4 (xs : List Entry) :
    review check_387dd6040a52_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_387dd6040a52_4 x :=
  witness _ _
example : tests check_387dd6040a52_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第二十四条（节选）　各级人民政府应当将高技能人才工作纳入本地区经济社会发展、人才队伍建设总体部署，畅通技术技能人才职业发展通道，加大技术技能人才薪酬激励力度。
各级职责
-/
def check_387dd6040a52_24 : Rule := ⟨.localLevels, "各级人民政府", "将高技能人才工作纳入本地区经济社会发展、人才队伍建设总体部署，畅通技术技能人才职业发展通道，加大技术技能人才薪酬激励力度", false⟩
theorem rule_387dd6040a52_24 (xs : List Entry) :
    review check_387dd6040a52_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_387dd6040a52_24 x :=
  witness _ _
example : tests check_387dd6040a52_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第二条（节选）　县级以上人民政府卫生健康行政部门和其他负有职业病监督管理职责的部门应当明确机构和人员负责职业病防治监督管理工作，加强执法人员的业务培训，保障执法人员具备职业病防治监督管理工作相应的法律知识、专业知识和执法能力。
县级以上职责
-/
def check_2d702b0d0b3c_2 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康行政部门和其他负有职业病监督管理职责的部门", "明确机构和人员负责职业病防治监督管理工作，加强执法人员的业务培训，保障执法人员具备职业病防治监督管理工作相应的法律知识、专业知识和执法能力", false⟩
theorem rule_2d702b0d0b3c_2 (xs : List Entry) :
    review check_2d702b0d0b3c_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d702b0d0b3c_2 x :=
  witness _ _
example : tests check_2d702b0d0b3c_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省茶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018413719d87237a
原文节选
第二条（节选）　县级以上人民政府农业农村、林业等主管部门应当加强茶树种质资源的保护和利用，支持将本省珍稀茶树种质资源纳入国家和省重点保护天然种质资源目录。
县级以上职责
-/
def check_acd13ab3f000_2 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业等主管部门", "加强茶树种质资源的保护和利用，支持将本省珍稀茶树种质资源纳入国家和省重点保护天然种质资源目录", false⟩
theorem rule_acd13ab3f000_2 (xs : List Entry) :
    review check_acd13ab3f000_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_acd13ab3f000_2 x :=
  witness _ _
example : tests check_acd13ab3f000_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省茶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018413719d87237a
原文节选
第四条（节选）　县级以上人民政府应当支持茶叶生产经营主体开展茶叶加工技术创新，提升茶叶加工机械化、标准化、清洁化、智能化水平。
县级以上职责
-/
def check_acd13ab3f000_4 : Rule := ⟨.countyUp, "县级以上人民政府", "支持茶叶生产经营主体开展茶叶加工技术创新，提升茶叶加工机械化、标准化、清洁化、智能化水平", false⟩
theorem rule_acd13ab3f000_4 (xs : List Entry) :
    review check_acd13ab3f000_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_acd13ab3f000_4 x :=
  witness _ _
example : tests check_acd13ab3f000_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第十一条（节选）　县级以上人民政府建设、卫生、农村能源主管部门应当加强指导和监督。
县级以上职责
-/
def check_1d70a33be870_11 : Rule := ⟨.countyUp, "县级以上人民政府建设、卫生、农村能源主管部门", "加强指导和监督", false⟩
theorem rule_1d70a33be870_11 (xs : List Entry) :
    review check_1d70a33be870_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d70a33be870_11 x :=
  witness _ _
example : tests check_1d70a33be870_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第二十一条（节选）　任何组织和个人不得非法制造、贩卖、使用警务辅助人员制式服装和标识。
普遍禁止
-/
def check_59148009aa74_21 : Rule := ⟨.publicActors, "任何组织和个人", "非法制造、贩卖、使用警务辅助人员制式服装和标识", true⟩
theorem rule_59148009aa74_21 (xs : List Entry) :
    review check_59148009aa74_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59148009aa74_21 x :=
  witness _ _
example : tests check_59148009aa74_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第三十一条（节选）　县级以上人民政府通用航空工作部门以及公安、工业和信息化、应急管理、气象等部门应当与军航空管部门、民航主管部门建立跨部门、跨领域的通用航空联合监管机制，协同查处通用航空违法行为。
县级以上职责
-/
def check_32d2c9be3bea_31 : Rule := ⟨.countyUp, "县级以上人民政府通用航空工作部门以及公安、工业和信息化、应急管理、气象等部门", "与军航空管部门、民航主管部门建立跨部门、跨领域的通用航空联合监管机制，协同查处通用航空违法行为", false⟩
theorem rule_32d2c9be3bea_31 (xs : List Entry) :
    review check_32d2c9be3bea_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32d2c9be3bea_31 x :=
  witness _ _
example : tests check_32d2c9be3bea_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第三十二条（节选）　县级以上人民政府公安、市场监督管理、体育等部门应当按照各自职责加强民用无人驾驶航空器、滑翔机、动力伞、飞艇、热气球、航空模型等低空慢速小型航空器飞行活动的监督检查，及时制止违法违规行为。
县级以上职责
-/
def check_32d2c9be3bea_32 : Rule := ⟨.countyUp, "县级以上人民政府公安、市场监督管理、体育等部门", "按照各自职责加强民用无人驾驶航空器、滑翔机、动力伞、飞艇、热气球、航空模型等低空慢速小型航空器飞行活动的监督检查，及时制止违法违规行为", false⟩
theorem rule_32d2c9be3bea_32 (xs : List Entry) :
    review check_32d2c9be3bea_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32d2c9be3bea_32 x :=
  witness _ _
example : tests check_32d2c9be3bea_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第四十条（节选）　县级以上人民政府教育、人力资源和社会保障等部门应当支持中等职业学校、高等学校开设通用航空类专业，培养飞行、适航、航空器和发动机制造维修等专业技术和管理人才。
县级以上职责
-/
def check_32d2c9be3bea_40 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源和社会保障等部门", "支持中等职业学校、高等学校开设通用航空类专业，培养飞行、适航、航空器和发动机制造维修等专业技术和管理人才", false⟩
theorem rule_32d2c9be3bea_40 (xs : List Entry) :
    review check_32d2c9be3bea_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32d2c9be3bea_40 x :=
  witness _ _
example : tests check_32d2c9be3bea_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第四十一条（节选）　县级以上人民政府交通运输、商务等部门应当统筹交通物流发展，支持通用航空在综合交通物流服务中的应用，支持发展通用航空短途运输、包机飞行、货运等通用航空业务。
县级以上职责
-/
def check_32d2c9be3bea_41 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、商务等部门", "统筹交通物流发展，支持通用航空在综合交通物流服务中的应用，支持发展通用航空短途运输、包机飞行、货运等通用航空业务", false⟩
theorem rule_32d2c9be3bea_41 (xs : List Entry) :
    review check_32d2c9be3bea_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32d2c9be3bea_41 x :=
  witness _ _
example : tests check_32d2c9be3bea_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第四十二条（节选）　县级以上人民政府工业和信息化、自然资源、生态环境、农业农村、林业、气象等相关部门应当推广通用航空在工业、国土以及地质资源勘查、森林草原湿地资源调查监测、环境监测、农林作物播种、杀虫、森林巡查灭火、人工影响天气等方面的应用。
县级以上职责
-/
def check_32d2c9be3bea_42 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、自然资源、生态环境、农业农村、林业、气象等相关部门", "推广通用航空在工业、国土以及地质资源勘查、森林草原湿地资源调查监测、环境监测、农林作物播种、杀虫、森林巡查灭火、人工影响天气等方面的应用", false⟩
theorem rule_32d2c9be3bea_42 (xs : List Entry) :
    review check_32d2c9be3bea_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32d2c9be3bea_42 x :=
  witness _ _
example : tests check_32d2c9be3bea_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省重污染天气防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391f58935b58
原文节选
第四条（节选）　县级以上人民政府应当加强大气污染监测、预报能力建设，协调有关部门做好监测站点选址工作。
县级以上职责
-/
def check_e31c24a35baf_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强大气污染监测、预报能力建设，协调有关部门做好监测站点选址工作", false⟩
theorem rule_e31c24a35baf_4 (xs : List Entry) :
    review check_e31c24a35baf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e31c24a35baf_4 x :=
  witness _ _
example : tests check_e31c24a35baf_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第十四条（节选）　县级以上人民政府、铁路监督管理机构应当依照国务院《铁路安全管理条例》等规定，组织划定铁路线路安全保护区并向社会公告。
县级以上职责
-/
def check_ae299a7a036a_14 : Rule := ⟨.countyUp, "县级以上人民政府、铁路监督管理机构", "依照国务院《铁路安全管理条例》等规定，组织划定铁路线路安全保护区并向社会公告", false⟩
theorem rule_ae299a7a036a_14 (xs : List Entry) :
    review check_ae299a7a036a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ae299a7a036a_14 x :=
  witness _ _
example : tests check_ae299a7a036a_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第十八条（节选）　县级以上人民政府有关部门应当广泛开展生态文明宣传教育，利用网络、广播、电视、报刊等媒体，宣传绿心保护的重要性和价值功能，提高保护绿心的知晓率、支持率和参与度。
县级以上职责
-/
def check_a82c2c0dc2e1_18 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "广泛开展生态文明宣传教育，利用网络、广播、电视、报刊等媒体，宣传绿心保护的重要性和价值功能，提高保护绿心的知晓率、支持率和参与度", false⟩
theorem rule_a82c2c0dc2e1_18 (xs : List Entry) :
    review check_a82c2c0dc2e1_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a82c2c0dc2e1_18 x :=
  witness _ _
example : tests check_a82c2c0dc2e1_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第二十二条（节选）　县级以上人民政府应当将本级非税收入按照收支两条线原则纳入预算统筹安排。
县级以上职责
-/
def check_a3755dbfc8d0_22 : Rule := ⟨.countyUp, "县级以上人民政府", "将本级非税收入按照收支两条线原则纳入预算统筹安排", false⟩
theorem rule_a3755dbfc8d0_22 (xs : List Entry) :
    review check_a3755dbfc8d0_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3755dbfc8d0_22 x :=
  witness _ _
example : tests check_a3755dbfc8d0_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第二十四条（节选）　县级以上人民政府财政部门应当全面应用非税收入电子票据，纸质票据作为应急补充。
县级以上职责
-/
def check_a3755dbfc8d0_24 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "全面应用非税收入电子票据，纸质票据作为应急补充", false⟩
theorem rule_a3755dbfc8d0_24 (xs : List Entry) :
    review check_a3755dbfc8d0_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3755dbfc8d0_24 x :=
  witness _ _
example : tests check_a3755dbfc8d0_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第三十一条（节选）　县级以上人民政府发展和改革、市场监督管理等部门应当按照职责对违法违规设定收费项目、擅自调整收费标准等行为加强监督管理。
县级以上职责
-/
def check_a3755dbfc8d0_31 : Rule := ⟨.countyUp, "县级以上人民政府发展和改革、市场监督管理等部门", "按照职责对违法违规设定收费项目、擅自调整收费标准等行为加强监督管理", false⟩
theorem rule_a3755dbfc8d0_31 (xs : List Entry) :
    review check_a3755dbfc8d0_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3755dbfc8d0_31 x :=
  witness _ _
example : tests check_a3755dbfc8d0_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第三十四条（节选）　县级以上人民政府财政、发展和改革、市场监督管理、审计等部门和中国人民银行分支机构应当按照各自职责，依法受理、调查、处理投诉、举报事项，将处理结果及时向投诉人、举报人反馈，并为投诉人、举报人保密。
县级以上职责
-/
def check_a3755dbfc8d0_34 : Rule := ⟨.countyUp, "县级以上人民政府财政、发展和改革、市场监督管理、审计等部门和中国人民银行分支机构", "按照各自职责，依法受理、调查、处理投诉、举报事项，将处理结果及时向投诉人、举报人反馈，并为投诉人、举报人保密", false⟩
theorem rule_a3755dbfc8d0_34 (xs : List Entry) :
    review check_a3755dbfc8d0_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3755dbfc8d0_34 x :=
  witness _ _
example : tests check_a3755dbfc8d0_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a7ece8776c8
原文节选
第七条（节选）　县级以上人民政府民政部门应当健全农村留守儿童和困境儿童救助保护机制，督促乡镇人民政府、街道办事处和村（居）民委员会做好对农村留守儿童和困境儿童的暑假期间家庭探访和预防溺水安全教育工作。
县级以上职责
-/
def check_e4035c4df3bb_7 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "健全农村留守儿童和困境儿童救助保护机制，督促乡镇人民政府、街道办事处和村（居）民委员会做好对农村留守儿童和困境儿童的暑假期间家庭探访和预防溺水安全教育工作", false⟩
theorem rule_e4035c4df3bb_7 (xs : List Entry) :
    review check_e4035c4df3bb_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4035c4df3bb_7 x :=
  witness _ _
example : tests check_e4035c4df3bb_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第三条（节选）　县级以上人民政府应当将饮用水水源保护纳入本行政区域国民经济与社会发展规划、水资源保护规划、水污染防治规划、矿产资源规划和生态保护红线范围等，加大对饮用水水源保护的投入和监督检查力度，确保饮用水安全。
县级以上职责
-/
def check_f37370784f9c_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将饮用水水源保护纳入本行政区域国民经济与社会发展规划、水资源保护规划、水污染防治规划、矿产资源规划和生态保护红线范围等，加大对饮用水水源保护的投入和监督检查力度，确保饮用水安全", false⟩
theorem rule_f37370784f9c_3 (xs : List Entry) :
    review check_f37370784f9c_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f37370784f9c_3 x :=
  witness _ _
example : tests check_f37370784f9c_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第十七条（节选）　任何单位和个人不得损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施。
普遍禁止
-/
def check_f37370784f9c_17 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施", true⟩
theorem rule_f37370784f9c_17 (xs : List Entry) :
    review check_f37370784f9c_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f37370784f9c_17 x :=
  witness _ _
example : tests check_f37370784f9c_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第十三条（节选）　县级以上人民政府科学技术、财政、发展和改革、经济、国土资源、建设等有关部门应当在立项、用地、技术改造等方面制定优惠政策，支持企业开展高新技术自主创新、集成创新和引进消化吸收再创新，运用高新技术改造提升传统产业，研究、推广应用节能降耗、环境保护和可再生资源利用技术。
县级以上职责
-/
def check_416b856e0530_13 : Rule := ⟨.countyUp, "县级以上人民政府科学技术、财政、发展和改革、经济、国土资源、建设等有关部门", "在立项、用地、技术改造等方面制定优惠政策，支持企业开展高新技术自主创新、集成创新和引进消化吸收再创新，运用高新技术改造提升传统产业，研究、推广应用节能降耗、环境保护和可再生资源利用技术", false⟩
theorem rule_416b856e0530_13 (xs : List Entry) :
    review check_416b856e0530_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_416b856e0530_13 x :=
  witness _ _
example : tests check_416b856e0530_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第十四条（节选）　县级以上人民政府国土资源、财政、税务等有关部门应当在政策上支持创办为高新技术研究开发、成果转化及产业化服务的创业服务中心、生产力促进中心、大学科技园、留学人员创业园、软件园等科技服务机构。
县级以上职责
-/
def check_416b856e0530_14 : Rule := ⟨.countyUp, "县级以上人民政府国土资源、财政、税务等有关部门", "在政策上支持创办为高新技术研究开发、成果转化及产业化服务的创业服务中心、生产力促进中心、大学科技园、留学人员创业园、软件园等科技服务机构", false⟩
theorem rule_416b856e0530_14 (xs : List Entry) :
    review check_416b856e0530_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_416b856e0530_14 x :=
  witness _ _
example : tests check_416b856e0530_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第十八条（节选）　县级以上人民政府有关部门应当依法追回该企业已经享受的各种优惠。
县级以上职责
-/
def check_416b856e0530_18 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "依法追回该企业已经享受的各种优惠", false⟩
theorem rule_416b856e0530_18 (xs : List Entry) :
    review check_416b856e0530_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_416b856e0530_18 x :=
  witness _ _
example : tests check_416b856e0530_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第十五条（节选）　任何单位和个人不得截留、挪用征地拆迁补偿安置费用。
普遍禁止
-/
def check_d85874de50f2_15 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用征地拆迁补偿安置费用", true⟩
theorem rule_d85874de50f2_15 (xs : List Entry) :
    review check_d85874de50f2_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d85874de50f2_15 x :=
  witness _ _
example : tests check_d85874de50f2_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

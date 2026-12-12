import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第十三条（节选）　市人民政府应当依据历史文化名城保护规划，组织编制历史文化街区保护规划，
依明示要求办理
-/
def check_f0485f73fb01_13 : Rule := ⟨"市人民政府", .instruction, "依据历史文化名城保护规划", "组织编制历史文化街区保护规划"⟩
theorem rule_f0485f73fb01_13 (e : Evidence) :
    review check_f0485f73fb01_13 e = .missing ↔ gap check_f0485f73fb01_13 e :=
  gap_iff check_f0485f73fb01_13 e
example : tests check_f0485f73fb01_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第二十二条（节选）　特殊教育学校和专门学校应当根据在校学生的心理发展需要，安排符合其特点的心理健康教育课程。
根据实际情况办理
-/
def check_fc0418839e1d_22 : Rule := ⟨"特殊教育学校和专门学校", .circumstance, "根据在校学生的心理发展需要", "安排符合其特点的心理健康教育课程"⟩
theorem rule_fc0418839e1d_22 (e : Evidence) :
    review check_fc0418839e1d_22 e = .missing ↔ gap check_fc0418839e1d_22 e :=
  gap_iff check_fc0418839e1d_22 e
example : tests check_fc0418839e1d_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第九条（节选）　市、县级市（区）人民政府及其有关部门应当按照长三角一体化发展、长江经济带发展等国家战略要求，推动人工智能协同融合发展，
依明示要求办理
-/
def check_0bcad175eeac_9 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .instruction, "按照长三角一体化发展、长江经济带发展等国家战略要求", "推动人工智能协同融合发展"⟩
theorem rule_0bcad175eeac_9 (e : Evidence) :
    review check_0bcad175eeac_9 e = .missing ↔ gap check_0bcad175eeac_9 e :=
  gap_iff check_0bcad175eeac_9 e
example : tests check_0bcad175eeac_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第九条（节选）　市、县级市（区）人民政府及其有关部门应当按照长三角区域一体化发展、长江经济带发展等国家战略要求，推进低空经济产业协同发展、低空基础设施建设、应用场景开放等方面的沟通协作。
依明示要求办理
-/
def check_5960372a926a_9 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .instruction, "按照长三角区域一体化发展、长江经济带发展等国家战略要求", "推进低空经济产业协同发展、低空基础设施建设、应用场景开放等方面的沟通协作"⟩
theorem rule_5960372a926a_9 (e : Evidence) :
    review check_5960372a926a_9 e = .missing ↔ gap check_5960372a926a_9 e :=
  gap_iff check_5960372a926a_9 e
example : tests check_5960372a926a_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第十二条（节选）　县级市（区）人民政府应当结合区域资源禀赋和产业发展需求，加强低空经济产业园区的配套设施和综合服务建设，
结合特定情况办理
-/
def check_5960372a926a_12 : Rule := ⟨"县级市（区）人民政府", .consider, "结合区域资源禀赋和产业发展需求", "加强低空经济产业园区的配套设施和综合服务建设"⟩
theorem rule_5960372a926a_12 (e : Evidence) :
    review check_5960372a926a_12 e = .missing ↔ gap check_5960372a926a_12 e :=
  gap_iff check_5960372a926a_12 e
example : tests check_5960372a926a_12 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第二十七条（节选）　低空基础设施建设、运营单位应当按照有关规范和标准，定期开展维护保养和升级改造工作，
依明示要求办理
-/
def check_5960372a926a_27 : Rule := ⟨"低空基础设施建设、运营单位", .instruction, "按照有关规范和标准", "定期开展维护保养和升级改造工作"⟩
theorem rule_5960372a926a_27 (e : Evidence) :
    review check_5960372a926a_27 e = .missing ↔ gap check_5960372a926a_27 e :=
  gap_iff check_5960372a926a_27 e
example : tests check_5960372a926a_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第七十一条（节选）　市、县级市（区）物业管理行政主管部门应当按照业主优先、公平合理、便于管理的原则，加强对住宅区停车位管理的指导。
依明示要求办理
-/
def check_fe2ad679a073_71 : Rule := ⟨"市、县级市（区）物业管理行政主管部门", .instruction, "按照业主优先、公平合理、便于管理的原则", "加强对住宅区停车位管理的指导"⟩
theorem rule_fe2ad679a073_71 (e : Evidence) :
    review check_fe2ad679a073_71 e = .missing ↔ gap check_fe2ad679a073_71 e :=
  gap_iff check_fe2ad679a073_71 e
example : tests check_fe2ad679a073_71 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第十三条（节选）　无法同步交付使用的，建设单位应当根据实际情况，设置过渡性公共汽车客运服务设施，
根据实际情况办理
-/
def check_b348a4d7de94_13 : Rule := ⟨"无法同步交付使用的，建设单位", .circumstance, "根据实际情况", "设置过渡性公共汽车客运服务设施"⟩
theorem rule_b348a4d7de94_13 (e : Evidence) :
    review check_b348a4d7de94_13 e = .missing ↔ gap check_b348a4d7de94_13 e :=
  gap_iff check_b348a4d7de94_13 e
example : tests check_b348a4d7de94_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第二十一条（节选）　本市各级人民政府应当按照不影响市容环卫、安全、道路通行和方便居民生活的原则，设置合理数量的餐饮、集市以及修车、缝补、配锁等摊点疏导点，
依明示要求办理
-/
def check_de15729894bf_21 : Rule := ⟨"本市各级人民政府", .instruction, "按照不影响市容环卫、安全、道路通行和方便居民生活的原则", "设置合理数量的餐饮、集市以及修车、缝补、配锁等摊点疏导点"⟩
theorem rule_de15729894bf_21 (e : Evidence) :
    review check_de15729894bf_21 e = .missing ↔ gap check_de15729894bf_21 e :=
  gap_iff check_de15729894bf_21 e
example : tests check_de15729894bf_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第十条（节选）　市、县级市人民政府应当根据国土空间总体规划，组织城市绿化、自然资源和规划等部门编制市、县级市城市绿化规划。
依明示要求办理
-/
def check_9df9532956e3_10 : Rule := ⟨"市、县级市人民政府", .instruction, "根据国土空间总体规划", "组织城市绿化、自然资源和规划等部门编制市、县级市城市绿化规划"⟩
theorem rule_9df9532956e3_10 (e : Evidence) :
    review check_9df9532956e3_10 e = .missing ↔ gap check_9df9532956e3_10 e :=
  gap_iff check_9df9532956e3_10 e
example : tests check_9df9532956e3_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第十一条（节选）　编制市城市绿化规划，应当按照国家和省有关规定，明确城市绿化目标、规划布局、各类绿地的面积和控制原则等内容。
依明示要求办理
-/
def check_9df9532956e3_11 : Rule := ⟨"编制市城市绿化规划，", .instruction, "按照国家和省有关规定", "明确城市绿化目标、规划布局、各类绿地的面积和控制原则等内容"⟩
theorem rule_9df9532956e3_11 (e : Evidence) :
    review check_9df9532956e3_11 e = .missing ↔ gap check_9df9532956e3_11 e :=
  gap_iff check_9df9532956e3_11 e
example : tests check_9df9532956e3_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第十八条（节选）　市、区人民政府及其有关部门应当按照有关规定，做好大运河文化遗产档案的整理、归档和保管工作。
依明示要求办理
-/
def check_f080900bd144_18 : Rule := ⟨"市、区人民政府及其有关部门", .instruction, "按照有关规定", "做好大运河文化遗产档案的整理、归档和保管工作"⟩
theorem rule_f080900bd144_18 (e : Evidence) :
    review check_f080900bd144_18 e = .missing ↔ gap check_f080900bd144_18 e :=
  gap_iff check_f080900bd144_18 e
example : tests check_f080900bd144_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第二十一条（节选）　市、区人民政府及其有关部门应当按照国家和省有关规定，规范设置大运河文化遗产保护标识和界桩。
依明示要求办理
-/
def check_f080900bd144_21 : Rule := ⟨"市、区人民政府及其有关部门", .instruction, "按照国家和省有关规定", "规范设置大运河文化遗产保护标识和界桩"⟩
theorem rule_f080900bd144_21 (e : Evidence) :
    review check_f080900bd144_21 e = .missing ↔ gap check_f080900bd144_21 e :=
  gap_iff check_f080900bd144_21 e
example : tests check_f080900bd144_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第四条（节选）　发展改革、教育、公安、民政、司法行政、财政、人力资源和社会保障、自然资源和规划、农业农村、文化广电和旅游、卫生健康、统计、住房城乡建设等部门应当按照各自职责，做好妇女权益保障工作。
依明示要求办理
-/
def check_d1d6580b7926_4 : Rule := ⟨"发展改革、教育、公安、民政、司法行政、财政、人力资源和社会保障、自然资源和规划、农业农村、文化广电和旅游、卫生健康、统计、住房城乡建设等部门", .instruction, "按照各自职责", "做好妇女权益保障工作"⟩
theorem rule_d1d6580b7926_4 (e : Evidence) :
    review check_d1d6580b7926_4 e = .missing ↔ gap check_d1d6580b7926_4 e :=
  gap_iff check_d1d6580b7926_4 e
example : tests check_d1d6580b7926_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第二十一条（节选）　人力资源和社会保障、教育、农业农村等部门和妇女联合会应当根据城乡妇女的需要，开展适合妇女的职业教育、创业就业和实用技能培训。
根据实际情况办理
-/
def check_d1d6580b7926_21 : Rule := ⟨"人力资源和社会保障、教育、农业农村等部门和妇女联合会", .circumstance, "根据城乡妇女的需要", "开展适合妇女的职业教育、创业就业和实用技能培训"⟩
theorem rule_d1d6580b7926_21 (e : Evidence) :
    review check_d1d6580b7926_21 e = .missing ↔ gap check_d1d6580b7926_21 e :=
  gap_iff check_d1d6580b7926_21 e
example : tests check_d1d6580b7926_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第二十四条（节选）　教育部门和家庭、学校、幼儿园应当根据学生、幼儿生理发展阶段的特点，开展防范家庭暴力、性骚扰、性侵害教育，
根据实际情况办理
-/
def check_d1d6580b7926_24 : Rule := ⟨"教育部门和家庭、学校、幼儿园", .circumstance, "根据学生、幼儿生理发展阶段的特点", "开展防范家庭暴力、性骚扰、性侵害教育"⟩
theorem rule_d1d6580b7926_24 (e : Evidence) :
    review check_d1d6580b7926_24 e = .missing ↔ gap check_d1d6580b7926_24 e :=
  gap_iff check_d1d6580b7926_24 e
example : tests check_d1d6580b7926_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第七条（节选）　市、县级市（区）人民政府应当根据本地实际，明确对有关行业、领域的安全生产工作实施监督管理的部门，
根据实际情况办理
-/
def check_a9176b608e05_7 : Rule := ⟨"市、县级市（区）人民政府", .circumstance, "根据本地实际", "明确对有关行业、领域的安全生产工作实施监督管理的部门"⟩
theorem rule_a9176b608e05_7 (e : Evidence) :
    review check_a9176b608e05_7 e = .missing ↔ gap check_a9176b608e05_7 e :=
  gap_iff check_a9176b608e05_7 e
example : tests check_a9176b608e05_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第九条（节选）　镇人民政府、街道办事处应当按照市和县级市（区）人民政府要求，建设居家养老服务设施，
依明示要求办理
-/
def check_1eea07e43284_9 : Rule := ⟨"镇人民政府、街道办事处", .instruction, "按照市和县级市（区）人民政府要求", "建设居家养老服务设施"⟩
theorem rule_1eea07e43284_9 (e : Evidence) :
    review check_1eea07e43284_9 e = .missing ↔ gap check_1eea07e43284_9 e :=
  gap_iff check_1eea07e43284_9 e
example : tests check_1eea07e43284_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第十条（节选）　平安建设组织协调机构应当根据工作需要，制定平安建设中长期和年度工作目标。
根据实际情况办理
-/
def check_9dab65973c46_10 : Rule := ⟨"平安建设组织协调机构", .circumstance, "根据工作需要", "制定平安建设中长期和年度工作目标"⟩
theorem rule_9dab65973c46_10 (e : Evidence) :
    review check_9dab65973c46_10 e = .missing ↔ gap check_9dab65973c46_10 e :=
  gap_iff check_9dab65973c46_10 e
example : tests check_9dab65973c46_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第九条（节选）　县级市（区）旅游行政主管部门应当根据旅游发展规划，组织编制旅游度假区、重点景区、特色旅游街区、特色旅游镇村等区域的重点旅游资源开发利用专项规划，
依明示要求办理
-/
def check_9154d71e5356_9 : Rule := ⟨"县级市（区）旅游行政主管部门", .instruction, "根据旅游发展规划", "组织编制旅游度假区、重点景区、特色旅游街区、特色旅游镇村等区域的重点旅游资源开发利用专项规划"⟩
theorem rule_9154d71e5356_9 (e : Evidence) :
    review check_9154d71e5356_9 e = .missing ↔ gap check_9154d71e5356_9 e :=
  gap_iff check_9154d71e5356_9 e
example : tests check_9154d71e5356_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第十一条（节选）　市、县级市（区）人民政府应当根据旅游发展规划，制定旅游国际化行动计划，
依明示要求办理
-/
def check_9154d71e5356_11 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "根据旅游发展规划", "制定旅游国际化行动计划"⟩
theorem rule_9154d71e5356_11 (e : Evidence) :
    review check_9154d71e5356_11 e = .missing ↔ gap check_9154d71e5356_11 e :=
  gap_iff check_9154d71e5356_11 e
example : tests check_9154d71e5356_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第三十二条（节选）　举办旅游节庆活动，举办方应当按照主办者负责的原则，制定安全保卫方案和应急预案，
依明示要求办理
-/
def check_9154d71e5356_32 : Rule := ⟨"举办旅游节庆活动，举办方", .instruction, "按照主办者负责的原则", "制定安全保卫方案和应急预案"⟩
theorem rule_9154d71e5356_32 (e : Evidence) :
    review check_9154d71e5356_32 e = .missing ↔ gap check_9154d71e5356_32 e :=
  gap_iff check_9154d71e5356_32 e
example : tests check_9154d71e5356_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第九条（节选）　市、县级市（区）人民政府及其有关部门应当按照长三角区域一体化发展、长江经济带发展等国家战略要求，推动建立健全区域协同发展机制，
依明示要求办理
-/
def check_e722230d3549_9 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .instruction, "按照长三角区域一体化发展、长江经济带发展等国家战略要求", "推动建立健全区域协同发展机制"⟩
theorem rule_e722230d3549_9 (e : Evidence) :
    review check_e722230d3549_9 e = .missing ↔ gap check_e722230d3549_9 e :=
  gap_iff check_e722230d3549_9 e
example : tests check_e722230d3549_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第二十八条（节选）　车联网基础设施产权单位、管理单位应当按照有关技术规范和标准，制定车联网基础设施维护保养、升级改造计划，
依明示要求办理
-/
def check_e722230d3549_28 : Rule := ⟨"车联网基础设施产权单位、管理单位", .instruction, "按照有关技术规范和标准", "制定车联网基础设施维护保养、升级改造计划"⟩
theorem rule_e722230d3549_28 (e : Evidence) :
    review check_e722230d3549_28 e = .missing ↔ gap check_e722230d3549_28 e :=
  gap_iff check_e722230d3549_28 e
example : tests check_e722230d3549_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第十六条（节选）　施工单位应当按照建设工程施工现场消防安全技术规范的要求，明确施工现场消防安全责任人和消防安全管理人员，
依明示要求办理
-/
def check_cc9c866624d6_16 : Rule := ⟨"施工单位", .instruction, "按照建设工程施工现场消防安全技术规范的要求", "明确施工现场消防安全责任人和消防安全管理人员"⟩
theorem rule_cc9c866624d6_16 (e : Evidence) :
    review check_cc9c866624d6_16 e = .missing ↔ gap check_cc9c866624d6_16 e :=
  gap_iff check_cc9c866624d6_16 e
example : tests check_cc9c866624d6_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第二十一条（节选）　市、县级市（区）人民政府应当按照国家和省有关规定、技术规范和湿地面积总量管控目标要求，加强对其他一般湿地的管理和保护，
依明示要求办理
-/
def check_e1a12cb1528a_21 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "按照国家和省有关规定、技术规范和湿地面积总量管控目标要求", "加强对其他一般湿地的管理和保护"⟩
theorem rule_e1a12cb1528a_21 (e : Evidence) :
    review check_e1a12cb1528a_21 e = .missing ↔ gap check_e1a12cb1528a_21 e :=
  gap_iff check_e1a12cb1528a_21 e
example : tests check_e1a12cb1528a_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第九条（节选）　市、县级市（区）人民政府应当根据新兴产业发展和传统产业转型需求，加强关键核心技术攻关组织领导，
根据实际情况办理
-/
def check_89dce6e46fe9_9 : Rule := ⟨"市、县级市（区）人民政府", .circumstance, "根据新兴产业发展和传统产业转型需求", "加强关键核心技术攻关组织领导"⟩
theorem rule_89dce6e46fe9_9 (e : Evidence) :
    review check_89dce6e46fe9_9 e = .missing ↔ gap check_89dce6e46fe9_9 e :=
  gap_iff check_89dce6e46fe9_9 e
example : tests check_89dce6e46fe9_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第八条（节选）　发展和改革、财政、司法行政、人力资源和社会保障、医疗保障、交通运输、文化广电和旅游、退役军人事务、应急管理、行政审批、市场监管、体育、信访等部门应当按照各自职责，做好精神卫生相关工作。
依明示要求办理
-/
def check_d5bf01dbb330_8 : Rule := ⟨"发展和改革、财政、司法行政、人力资源和社会保障、医疗保障、交通运输、文化广电和旅游、退役军人事务、应急管理、行政审批、市场监管、体育、信访等部门", .instruction, "按照各自职责", "做好精神卫生相关工作"⟩
theorem rule_d5bf01dbb330_8 (e : Evidence) :
    review check_d5bf01dbb330_8 e = .missing ↔ gap check_d5bf01dbb330_8 e :=
  gap_iff check_d5bf01dbb330_8 e
example : tests check_d5bf01dbb330_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第二十七条（节选）　相关政府和相关镇人民政府、街道办事处应当按照阳澄湖保护区控制性规划的要求，完善工业废水、生活污水、生活垃圾集中处理设施，
依明示要求办理
-/
def check_82c769c05924_27 : Rule := ⟨"相关政府和相关镇人民政府、街道办事处", .instruction, "按照阳澄湖保护区控制性规划的要求", "完善工业废水、生活污水、生活垃圾集中处理设施"⟩
theorem rule_82c769c05924_27 (e : Evidence) :
    review check_82c769c05924_27 e = .missing ↔ gap check_82c769c05924_27 e :=
  gap_iff check_82c769c05924_27 e
example : tests check_82c769c05924_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

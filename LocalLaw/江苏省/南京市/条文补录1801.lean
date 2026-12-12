import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四十一条（节选）　市、区人民政府和江北新区管理机构应当根据南京历史文化名城保护规划等相关规划，确定年度历史文化传承利用项目，
依明示要求办理
-/
def check_9c6f3c48c5e0_41 : Rule := ⟨"市、区人民政府和江北新区管理机构", .instruction, "根据南京历史文化名城保护规划等相关规划", "确定年度历史文化传承利用项目"⟩
theorem rule_9c6f3c48c5e0_41 (e : Evidence) :
    review check_9c6f3c48c5e0_41 e = .missing ↔ gap check_9c6f3c48c5e0_41 e :=
  gap_iff check_9c6f3c48c5e0_41 e
example : tests check_9c6f3c48c5e0_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第二十条（节选）　市、区人民政府应当按照保存世界文化遗产整体性、真实性的要求，实施城墙周边环境整治，
依明示要求办理
-/
def check_36ace71d0dac_20 : Rule := ⟨"市、区人民政府", .instruction, "按照保存世界文化遗产整体性、真实性的要求", "实施城墙周边环境整治"⟩
theorem rule_36ace71d0dac_20 (e : Evidence) :
    review check_36ace71d0dac_20 e = .missing ↔ gap check_36ace71d0dac_20 e :=
  gap_iff check_36ace71d0dac_20 e
example : tests check_36ace71d0dac_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第六条（节选）　市人民政府有关部门和组织应当按照各自职责，协同管理中心做好住房公积金管理工作。
依明示要求办理
-/
def check_3bb4f3e4859a_6 : Rule := ⟨"市人民政府有关部门和组织", .instruction, "按照各自职责", "协同管理中心做好住房公积金管理工作"⟩
theorem rule_3bb4f3e4859a_6 (e : Evidence) :
    review check_3bb4f3e4859a_6 e = .missing ↔ gap check_3bb4f3e4859a_6 e :=
  gap_iff check_3bb4f3e4859a_6 e
example : tests check_3bb4f3e4859a_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第十条（节选）　供节水行政主管部门应当根据上一级人民政府节约用水规划以及本地区经济社会发展需求、水资源状况和水资源综合规划，编制本行政区域节约用水规划，
依明示要求办理
-/
def check_489c86034bc0_10 : Rule := ⟨"供节水行政主管部门", .instruction, "根据上一级人民政府节约用水规划以及本地区经济社会发展需求、水资源状况和水资源综合规划", "编制本行政区域节约用水规划"⟩
theorem rule_489c86034bc0_10 (e : Evidence) :
    review check_489c86034bc0_10 e = .missing ↔ gap check_489c86034bc0_10 e :=
  gap_iff check_489c86034bc0_10 e
example : tests check_489c86034bc0_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第十二条（节选）　市、区人民政府和江北新区管理机构应当根据省城乡供水一体化的要求，制定镇（街道）、村（社区）水厂处置计划并组织实施，
依明示要求办理
-/
def check_489c86034bc0_12 : Rule := ⟨"市、区人民政府和江北新区管理机构", .instruction, "根据省城乡供水一体化的要求", "制定镇（街道）、村（社区）水厂处置计划并组织实施"⟩
theorem rule_489c86034bc0_12 (e : Evidence) :
    review check_489c86034bc0_12 e = .missing ↔ gap check_489c86034bc0_12 e :=
  gap_iff check_489c86034bc0_12 e
example : tests check_489c86034bc0_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第十七条（节选）　市、区人民政府和江北新区管理机构应当按照国家、省和市饮用水源地保护的规定，保障原水水质符合生活饮用水水源水质标准。
依明示要求办理
-/
def check_489c86034bc0_17 : Rule := ⟨"市、区人民政府和江北新区管理机构", .instruction, "按照国家、省和市饮用水源地保护的规定", "保障原水水质符合生活饮用水水源水质标准"⟩
theorem rule_489c86034bc0_17 (e : Evidence) :
    review check_489c86034bc0_17 e = .missing ↔ gap check_489c86034bc0_17 e :=
  gap_iff check_489c86034bc0_17 e
example : tests check_489c86034bc0_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第八条（节选）　市、区人民政府和江北新区管理机构应当按照资源互补、信息互通、市场共享、协调发展的原则，开展长三角和南京都市圈区域养老协同合作，
依明示要求办理
-/
def check_bec7f38206cb_8 : Rule := ⟨"市、区人民政府和江北新区管理机构", .instruction, "按照资源互补、信息互通、市场共享、协调发展的原则", "开展长三角和南京都市圈区域养老协同合作"⟩
theorem rule_bec7f38206cb_8 (e : Evidence) :
    review check_bec7f38206cb_8 e = .missing ↔ gap check_bec7f38206cb_8 e :=
  gap_iff check_bec7f38206cb_8 e
example : tests check_bec7f38206cb_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第二十条（节选）　镇人民政府、街道办事处应当根据需要，建设具备全托、日托、上门服务、对下指导等综合功能的养老服务机构，
根据实际情况办理
-/
def check_bec7f38206cb_20 : Rule := ⟨"镇人民政府、街道办事处", .circumstance, "根据需要", "建设具备全托、日托、上门服务、对下指导等综合功能的养老服务机构"⟩
theorem rule_bec7f38206cb_20 (e : Evidence) :
    review check_bec7f38206cb_20 e = .missing ↔ gap check_bec7f38206cb_20 e :=
  gap_iff check_bec7f38206cb_20 e
example : tests check_bec7f38206cb_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第二十一条（节选）　县（区）公路管理机构、镇人民政府（街道办事处）应当按照农村公路绿化规划，组织实施公路绿化，
依明示要求办理
-/
def check_a7603b28a18e_21 : Rule := ⟨"县（区）公路管理机构、镇人民政府（街道办事处）", .instruction, "按照农村公路绿化规划", "组织实施公路绿化"⟩
theorem rule_a7603b28a18e_21 (e : Evidence) :
    review check_a7603b28a18e_21 e = .missing ↔ gap check_a7603b28a18e_21 e :=
  gap_iff check_a7603b28a18e_21 e
example : tests check_a7603b28a18e_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第八条（节选）　保护南朝陵墓石刻，应当按照不改变文物原状和最小干预的原则，统筹做好抢救性保护和预防性保护、本体保护和周边保护、单点保护和集群保护，
依明示要求办理
-/
def check_d871679cdd1c_8 : Rule := ⟨"保护南朝陵墓石刻，", .instruction, "按照不改变文物原状和最小干预的原则", "统筹做好抢救性保护和预防性保护、本体保护和周边保护、单点保护和集群保护"⟩
theorem rule_d871679cdd1c_8 (e : Evidence) :
    review check_d871679cdd1c_8 e = .missing ↔ gap check_d871679cdd1c_8 e :=
  gap_iff check_d871679cdd1c_8 e
example : tests check_d871679cdd1c_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第十二条（节选）　开办市场的申请人（以下称市场开办者），应当按照法律、法规的规定，办理投资项目、规划审批、土地性质与用途以及环境影响评价等相关手续。
依明示要求办理
-/
def check_6b0c94a089c5_12 : Rule := ⟨"开办市场的申请人（以下称市场开办者），", .instruction, "按照法律、法规的规定", "办理投资项目、规划审批、土地性质与用途以及环境影响评价等相关手续"⟩
theorem rule_6b0c94a089c5_12 (e : Evidence) :
    review check_6b0c94a089c5_12 e = .missing ↔ gap check_6b0c94a089c5_12 e :=
  gap_iff check_6b0c94a089c5_12 e
example : tests check_6b0c94a089c5_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第二十六条（节选）　场内经营者经营涉及人体健康、生命安全的商品，应当按照有关法律、法规的规定，保存能够证明进货来源的发票、凭证；
依明示要求办理
-/
def check_6b0c94a089c5_26 : Rule := ⟨"场内经营者经营涉及人体健康、生命安全的商品，", .instruction, "按照有关法律、法规的规定", "保存能够证明进货来源的发票、凭证"⟩
theorem rule_6b0c94a089c5_26 (e : Evidence) :
    review check_6b0c94a089c5_26 e = .missing ↔ gap check_6b0c94a089c5_26 e :=
  gap_iff check_6b0c94a089c5_26 e
example : tests check_6b0c94a089c5_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第二十九条（节选）　畜禽规模养殖场应当根据养殖规模和污染防治需要，建设相应的贮存、综合利用和无害化处理设施，
根据实际情况办理
-/
def check_121b064c85d5_29 : Rule := ⟨"畜禽规模养殖场", .circumstance, "根据养殖规模和污染防治需要", "建设相应的贮存、综合利用和无害化处理设施"⟩
theorem rule_121b064c85d5_29 (e : Evidence) :
    review check_121b064c85d5_29 e = .missing ↔ gap check_121b064c85d5_29 e :=
  gap_iff check_121b064c85d5_29 e
example : tests check_121b064c85d5_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第十九条（节选）　在城镇开发边界内成片开发建设需要使用集体土地的，市、区人民政府和江北新区管理机构应当依据国民经济和社会发展规划、国土空间规划、近期实施规划，组织编制成片开发方案，
依明示要求办理
-/
def check_569a40208a01_19 : Rule := ⟨"在城镇开发边界内成片开发建设需要使用集体土地的，市、区人民政府和江北新区管理机构", .instruction, "依据国民经济和社会发展规划、国土空间规划、近期实施规划", "组织编制成片开发方案"⟩
theorem rule_569a40208a01_19 (e : Evidence) :
    review check_569a40208a01_19 e = .missing ↔ gap check_569a40208a01_19 e :=
  gap_iff check_569a40208a01_19 e
example : tests check_569a40208a01_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第六条（节选）　发展和改革、城乡建设、教育、公安、安全、财政、环境保护、市场监督、规划、城市管理、旅游、文化广电新闻出版、人防、外事等有关行政主管部门应当按照各自职责，做好国家公祭保障相关工作。
依明示要求办理
-/
def check_b818cb4a569f_6 : Rule := ⟨"发展和改革、城乡建设、教育、公安、安全、财政、环境保护、市场监督、规划、城市管理、旅游、文化广电新闻出版、人防、外事等有关行政主管部门", .instruction, "按照各自职责", "做好国家公祭保障相关工作"⟩
theorem rule_b818cb4a569f_6 (e : Evidence) :
    review check_b818cb4a569f_6 e = .missing ↔ gap check_b818cb4a569f_6 e :=
  gap_iff check_b818cb4a569f_6 e
example : tests check_b818cb4a569f_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第十条（节选）　市、区人民政府和江北新区管理机构应当根据国家和省有关要求，制定工作方案，
依明示要求办理
-/
def check_b818cb4a569f_10 : Rule := ⟨"市、区人民政府和江北新区管理机构", .instruction, "根据国家和省有关要求", "制定工作方案"⟩
theorem rule_b818cb4a569f_10 (e : Evidence) :
    review check_b818cb4a569f_10 e = .missing ↔ gap check_b818cb4a569f_10 e :=
  gap_iff check_b818cb4a569f_10 e
example : tests check_b818cb4a569f_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第四条（节选）　发展和改革、城乡建设、教育、公安、财政、国土资源、环境保护、价格、市场监督、规划、城市管理、绿化园林、交通运输、水务、人防等有关部门应当按照各自职责，共同做好地下文物保护和管理工作。
依明示要求办理
-/
def check_e5fb432bb24b_4 : Rule := ⟨"发展和改革、城乡建设、教育、公安、财政、国土资源、环境保护、价格、市场监督、规划、城市管理、绿化园林、交通运输、水务、人防等有关部门", .instruction, "按照各自职责", "共同做好地下文物保护和管理工作"⟩
theorem rule_e5fb432bb24b_4 (e : Evidence) :
    review check_e5fb432bb24b_4 e = .missing ↔ gap check_e5fb432bb24b_4 e :=
  gap_iff check_e5fb432bb24b_4 e
example : tests check_e5fb432bb24b_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第十八条（节选）　考古发掘单位应当根据地下文物埋藏特点，制定发掘方案，
根据实际情况办理
-/
def check_e5fb432bb24b_18 : Rule := ⟨"考古发掘单位", .circumstance, "根据地下文物埋藏特点", "制定发掘方案"⟩
theorem rule_e5fb432bb24b_18 (e : Evidence) :
    review check_e5fb432bb24b_18 e = .missing ↔ gap check_e5fb432bb24b_18 e :=
  gap_iff check_e5fb432bb24b_18 e
example : tests check_e5fb432bb24b_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第六条（节选）　城市管理、规划、住房和城乡建设、国土资源、环境保护、公安、交通运输、园林、工商等行政主管部门（以下称城市管理相关部门）应当按照各自职责，做好城市治理工作，
依明示要求办理
-/
def check_d8a6dd6de064_6 : Rule := ⟨"城市管理、规划、住房和城乡建设、国土资源、环境保护、公安、交通运输、园林、工商等行政主管部门（以下称城市管理相关部门）", .instruction, "按照各自职责", "做好城市治理工作"⟩
theorem rule_d8a6dd6de064_6 (e : Evidence) :
    review check_d8a6dd6de064_6 e = .missing ↔ gap check_d8a6dd6de064_6 e :=
  gap_iff check_d8a6dd6de064_6 e
example : tests check_d8a6dd6de064_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第三十六条（节选）　区、县人民政府和市有关部门应当根据城市环卫设施布局规划和年度建设实施计划，建设生活垃圾卫生填埋场、转运站、公共厕所等环卫设施，
依明示要求办理
-/
def check_d8a6dd6de064_36 : Rule := ⟨"区、县人民政府和市有关部门", .instruction, "根据城市环卫设施布局规划和年度建设实施计划", "建设生活垃圾卫生填埋场、转运站、公共厕所等环卫设施"⟩
theorem rule_d8a6dd6de064_36 (e : Evidence) :
    review check_d8a6dd6de064_36 e = .missing ↔ gap check_d8a6dd6de064_36 e :=
  gap_iff check_d8a6dd6de064_36 e
example : tests check_d8a6dd6de064_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第六十四条（节选）　市人民政府应当按照精简、高效、便民的原则，调整与城市管理事项相关的部门职能和执法管理机构。
依明示要求办理
-/
def check_d8a6dd6de064_64 : Rule := ⟨"市人民政府", .instruction, "按照精简、高效、便民的原则", "调整与城市管理事项相关的部门职能和执法管理机构"⟩
theorem rule_d8a6dd6de064_64 (e : Evidence) :
    review check_d8a6dd6de064_64 e = .missing ↔ gap check_d8a6dd6de064_64 e :=
  gap_iff check_d8a6dd6de064_64 e
example : tests check_d8a6dd6de064_64 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第四十四条（节选）　在风景名胜区内举办灯会、庙会等大型群众性活动，秦淮区人民政府应当根据风景名胜区游览接待容量和安全保障需要，实行控制游客数量等管理措施，
根据实际情况办理
-/
def check_76c6519fcf02_44 : Rule := ⟨"在风景名胜区内举办灯会、庙会等大型群众性活动，秦淮区人民政府", .circumstance, "根据风景名胜区游览接待容量和安全保障需要", "实行控制游客数量等管理措施"⟩
theorem rule_76c6519fcf02_44 (e : Evidence) :
    review check_76c6519fcf02_44 e = .missing ↔ gap check_76c6519fcf02_44 e :=
  gap_iff check_76c6519fcf02_44 e
example : tests check_76c6519fcf02_44 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第六条（节选）　教育、民政、财政、人力资源和社会保障、城乡建设、住房保障和房产、文化广电新闻出版、卫生和计划生育、工商行政管理、旅游、交通运输、司法行政、工会等应当按照职责分工，配合做好见义勇为人员的奖励、保护和优抚等工作。
依明示要求办理
-/
def check_7f7dfbdd987e_6 : Rule := ⟨"教育、民政、财政、人力资源和社会保障、城乡建设、住房保障和房产、文化广电新闻出版、卫生和计划生育、工商行政管理、旅游、交通运输、司法行政、工会等", .instruction, "按照职责分工", "配合做好见义勇为人员的奖励、保护和优抚等工作"⟩
theorem rule_7f7dfbdd987e_6 (e : Evidence) :
    review check_7f7dfbdd987e_6 e = .missing ↔ gap check_7f7dfbdd987e_6 e :=
  gap_iff check_7f7dfbdd987e_6 e
example : tests check_7f7dfbdd987e_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十八条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当按照属地管理、分级负责的原则，建立安全生产行政责任制。
依明示要求办理
-/
def check_6ccc1caf355f_38 : Rule := ⟨"市、区人民政府和江北新区管理机构及其有关部门", .instruction, "按照属地管理、分级负责的原则", "建立安全生产行政责任制"⟩
theorem rule_6ccc1caf355f_38 (e : Evidence) :
    review check_6ccc1caf355f_38 e = .missing ↔ gap check_6ccc1caf355f_38 e :=
  gap_iff check_6ccc1caf355f_38 e
example : tests check_6ccc1caf355f_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第二十八条（节选）　财政、税务主管部门应当按照各自职责，做好面向家政服务业的相关税费政策宣传培训，
依明示要求办理
-/
def check_592ed8f3fb06_28 : Rule := ⟨"财政、税务主管部门", .instruction, "按照各自职责", "做好面向家政服务业的相关税费政策宣传培训"⟩
theorem rule_592ed8f3fb06_28 (e : Evidence) :
    review check_592ed8f3fb06_28 e = .missing ↔ gap check_592ed8f3fb06_28 e :=
  gap_iff check_592ed8f3fb06_28 e
example : tests check_592ed8f3fb06_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第五条（节选）　开发区（园区）管理机构应当按照市、区人民政府规定的职责，做好区域内房屋使用安全管理工作。
依明示要求办理
-/
def check_6d2f56e34b06_5 : Rule := ⟨"开发区（园区）管理机构", .instruction, "按照市、区人民政府规定的职责", "做好区域内房屋使用安全管理工作"⟩
theorem rule_6d2f56e34b06_5 (e : Evidence) :
    review check_6d2f56e34b06_5 e = .missing ↔ gap check_6d2f56e34b06_5 e :=
  gap_iff check_6d2f56e34b06_5 e
example : tests check_6d2f56e34b06_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第六条（节选）　工商、财政、税务、物价、质量技术监督、知识产权等部门应当按照各自职责，做好与技术市场相关的管理和服务工作，
依明示要求办理
-/
def check_6746d94ace10_6 : Rule := ⟨"工商、财政、税务、物价、质量技术监督、知识产权等部门", .instruction, "按照各自职责", "做好与技术市场相关的管理和服务工作"⟩
theorem rule_6746d94ace10_6 (e : Evidence) :
    review check_6746d94ace10_6 e = .missing ↔ gap check_6746d94ace10_6 e :=
  gap_iff check_6746d94ace10_6 e
example : tests check_6746d94ace10_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第二十七条（节选）　教育督导机构应当根据教育发展现状和实际需要，开展相关教育质量评估和监测活动，
根据实际情况办理
-/
def check_b2eec7f81bf0_27 : Rule := ⟨"教育督导机构", .circumstance, "根据教育发展现状和实际需要", "开展相关教育质量评估和监测活动"⟩
theorem rule_b2eec7f81bf0_27 (e : Evidence) :
    review check_b2eec7f81bf0_27 e = .missing ↔ gap check_b2eec7f81bf0_27 e :=
  gap_iff check_b2eec7f81bf0_27 e
example : tests check_b2eec7f81bf0_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第二十八条（节选）　市、区人民政府和江北新区管理机构及其有关部门，应当按照重点治理工作方案要求，建立健全执法协作和联动机制，
依明示要求办理
-/
def check_df0d94c62513_28 : Rule := ⟨"市、区人民政府和江北新区管理机构及其有关部门，", .instruction, "按照重点治理工作方案要求", "建立健全执法协作和联动机制"⟩
theorem rule_df0d94c62513_28 (e : Evidence) :
    review check_df0d94c62513_28 e = .missing ↔ gap check_df0d94c62513_28 e :=
  gap_iff check_df0d94c62513_28 e
example : tests check_df0d94c62513_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第十七条（节选）　编办以及教育、人力资源和社会保障、财政等行政主管部门应当结合本市实际，落实国家和省特殊教育教职工配置要求，
结合特定情况办理
-/
def check_b6dd69a2af10_17 : Rule := ⟨"编办以及教育、人力资源和社会保障、财政等行政主管部门", .consider, "结合本市实际", "落实国家和省特殊教育教职工配置要求"⟩
theorem rule_b6dd69a2af10_17 (e : Evidence) :
    review check_b6dd69a2af10_17 e = .missing ↔ gap check_b6dd69a2af10_17 e :=
  gap_iff check_b6dd69a2af10_17 e
example : tests check_b6dd69a2af10_17 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第十四条（节选）　区人民政府和江北新区管理机构，镇人民政府、街道办事处应当按照属地管理原则和管辖权限，确定有关负责人为水库安全责任人并向社会公布。
依明示要求办理
-/
def check_92795730f937_14 : Rule := ⟨"区人民政府和江北新区管理机构，镇人民政府、街道办事处", .instruction, "按照属地管理原则和管辖权限", "确定有关负责人为水库安全责任人并向社会公布"⟩
theorem rule_92795730f937_14 (e : Evidence) :
    review check_92795730f937_14 e = .missing ↔ gap check_92795730f937_14 e :=
  gap_iff check_92795730f937_14 e
example : tests check_92795730f937_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第六条（节选）　市、区有关行政主管部门应当按照职责，做好汤山旅游资源保护和管理工作。
依明示要求办理
-/
def check_4e05b612cca1_6 : Rule := ⟨"市、区有关行政主管部门", .instruction, "按照职责", "做好汤山旅游资源保护和管理工作"⟩
theorem rule_4e05b612cca1_6 (e : Evidence) :
    review check_4e05b612cca1_6 e = .missing ↔ gap check_4e05b612cca1_6 e :=
  gap_iff check_4e05b612cca1_6 e
example : tests check_4e05b612cca1_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第十五条（节选）　机关、团体、企业、事业等单位应当按照有关消防法律、法规的规定，建立健全消防安全责任制，
依明示要求办理
-/
def check_46663b52e1c9_15 : Rule := ⟨"机关、团体、企业、事业等单位", .instruction, "按照有关消防法律、法规的规定", "建立健全消防安全责任制"⟩
theorem rule_46663b52e1c9_15 (e : Evidence) :
    review check_46663b52e1c9_15 e = .missing ↔ gap check_46663b52e1c9_15 e :=
  gap_iff check_46663b52e1c9_15 e
example : tests check_46663b52e1c9_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二十四条（节选）　市、区人民政府和江北新区管理机构以及有关部门应当按照国家和省、市有关规定，制定并落实国家综合性消防救援队伍人员、政府专职消防员在交通出行、教育培训、看病就医、参观游览、家属随调、子女教育等方面的优待保障政策。
依明示要求办理
-/
def check_46663b52e1c9_24 : Rule := ⟨"市、区人民政府和江北新区管理机构以及有关部门", .instruction, "按照国家和省、市有关规定", "制定并落实国家综合性消防救援队伍人员、政府专职消防员在交通出行、教育培训、看病就医、参观游览、家属随调、子女教育等方面的优待保障政策"⟩
theorem rule_46663b52e1c9_24 (e : Evidence) :
    review check_46663b52e1c9_24 e = .missing ↔ gap check_46663b52e1c9_24 e :=
  gap_iff check_46663b52e1c9_24 e
example : tests check_46663b52e1c9_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十三条（节选）　密室逃脱、剧本杀等新业态场所应当按照国家和省、市关于公共娱乐场所的消防安全管理要求，开展火灾风险自查整改，
依明示要求办理
-/
def check_46663b52e1c9_43 : Rule := ⟨"密室逃脱、剧本杀等新业态场所", .instruction, "按照国家和省、市关于公共娱乐场所的消防安全管理要求", "开展火灾风险自查整改"⟩
theorem rule_46663b52e1c9_43 (e : Evidence) :
    review check_46663b52e1c9_43 e = .missing ↔ gap check_46663b52e1c9_43 e :=
  gap_iff check_46663b52e1c9_43 e
example : tests check_46663b52e1c9_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十八条（节选）　市、区人民政府和江北新区管理机构应当依据长江保护等法律法规的规定，统筹开展长江流域南京段范围内的湿地水土保持、水污染防治、长江岸线修复等生态修复工作。
依明示要求办理
-/
def check_917950f65257_38 : Rule := ⟨"市、区人民政府和江北新区管理机构", .instruction, "依据长江保护等法律法规的规定", "统筹开展长江流域南京段范围内的湿地水土保持、水污染防治、长江岸线修复等生态修复工作"⟩
theorem rule_917950f65257_38 (e : Evidence) :
    review check_917950f65257_38 e = .missing ↔ gap check_917950f65257_38 e :=
  gap_iff check_917950f65257_38 e
example : tests check_917950f65257_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三十四条（节选）　从事生活垃圾收集、运输、处置的企业事业单位应当按照作业标准以及相关规定，提供安全并符合环境保护要求的服务。
依明示要求办理
-/
def check_ed9d801dc2e4_34 : Rule := ⟨"从事生活垃圾收集、运输、处置的企业事业单位", .instruction, "按照作业标准以及相关规定", "提供安全并符合环境保护要求的服务"⟩
theorem rule_ed9d801dc2e4_34 (e : Evidence) :
    review check_ed9d801dc2e4_34 e = .missing ↔ gap check_ed9d801dc2e4_34 e :=
  gap_iff check_ed9d801dc2e4_34 e
example : tests check_ed9d801dc2e4_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三十六条（节选）　直接使用公共财政资金进行城市公共区域生活垃圾收集、运输和处置的，相关行政主管部门以及镇人民政府、街道办事处应当按照政府采购等相关法律法规规定，确定生活垃圾收集、运输、处置单位，
依明示要求办理
-/
def check_ed9d801dc2e4_36 : Rule := ⟨"直接使用公共财政资金进行城市公共区域生活垃圾收集、运输和处置的，相关行政主管部门以及镇人民政府、街道办事处", .instruction, "按照政府采购等相关法律法规规定", "确定生活垃圾收集、运输、处置单位"⟩
theorem rule_ed9d801dc2e4_36 (e : Evidence) :
    review check_ed9d801dc2e4_36 e = .missing ↔ gap check_ed9d801dc2e4_36 e :=
  gap_iff check_ed9d801dc2e4_36 e
example : tests check_ed9d801dc2e4_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第二十七条（节选）　市、区人民政府和江北新区管理机构应当按照国家有关规定，建设公共安全视频监控联网应用系统，
依明示要求办理
-/
def check_5567adcc145b_27 : Rule := ⟨"市、区人民政府和江北新区管理机构", .instruction, "按照国家有关规定", "建设公共安全视频监控联网应用系统"⟩
theorem rule_5567adcc145b_27 (e : Evidence) :
    review check_5567adcc145b_27 e = .missing ↔ gap check_5567adcc145b_27 e :=
  gap_iff check_5567adcc145b_27 e
example : tests check_5567adcc145b_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第二十四条（节选）　公园、广场、商场、车站、地铁、机场、旅游景点等公共场所的经营管理者，以及医疗机构、体育场馆、影剧院等单位，应当根据自身特点，开展面向公众的科普宣传。
根据实际情况办理
-/
def check_f49981c16bb1_24 : Rule := ⟨"公园、广场、商场、车站、地铁、机场、旅游景点等公共场所的经营管理者，以及医疗机构、体育场馆、影剧院等单位，", .circumstance, "根据自身特点", "开展面向公众的科普宣传"⟩
theorem rule_f49981c16bb1_24 (e : Evidence) :
    review check_f49981c16bb1_24 e = .missing ↔ gap check_f49981c16bb1_24 e :=
  gap_iff check_f49981c16bb1_24 e
example : tests check_f49981c16bb1_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第四十三条（节选）　发展和改革、城乡建设、规划、城市管理、水务、交通运输、公安、市场监管等行政主管部门应当按照法律法规规定，加强管线安全的日常督查工作，
依明示要求办理
-/
def check_6713cf1183f8_43 : Rule := ⟨"发展和改革、城乡建设、规划、城市管理、水务、交通运输、公安、市场监管等行政主管部门", .instruction, "按照法律法规规定", "加强管线安全的日常督查工作"⟩
theorem rule_6713cf1183f8_43 (e : Evidence) :
    review check_6713cf1183f8_43 e = .missing ↔ gap check_6713cf1183f8_43 e :=
  gap_iff check_6713cf1183f8_43 e
example : tests check_6713cf1183f8_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第五条（节选）　市、区有关行政主管部门以及与景区毗邻的镇人民政府（街道办事处）应当按照职责，做好景区的保护和管理工作。
依明示要求办理
-/
def check_f727755933b9_5 : Rule := ⟨"市、区有关行政主管部门以及与景区毗邻的镇人民政府（街道办事处）", .instruction, "按照职责", "做好景区的保护和管理工作"⟩
theorem rule_f727755933b9_5 (e : Evidence) :
    review check_f727755933b9_5 e = .missing ↔ gap check_f727755933b9_5 e :=
  gap_iff check_f727755933b9_5 e
example : tests check_f727755933b9_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第二十七条（节选）　景区管理机构应当根据景区的生态承载能力，改善交通、服务设施和游览条件，
根据实际情况办理
-/
def check_f727755933b9_27 : Rule := ⟨"景区管理机构", .circumstance, "根据景区的生态承载能力", "改善交通、服务设施和游览条件"⟩
theorem rule_f727755933b9_27 (e : Evidence) :
    review check_f727755933b9_27 e = .missing ↔ gap check_f727755933b9_27 e :=
  gap_iff check_f727755933b9_27 e
example : tests check_f727755933b9_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第十四条（节选）　市、区人民政府和江北新区管理机构应当根据道路交通安全管理规划和道路通行情况，定期研究道路交通安全和秩序状况，
根据实际情况办理
-/
def check_e3b6f3942ad4_14 : Rule := ⟨"市、区人民政府和江北新区管理机构", .circumstance, "根据道路交通安全管理规划和道路通行情况", "定期研究道路交通安全和秩序状况"⟩
theorem rule_e3b6f3942ad4_14 (e : Evidence) :
    review check_e3b6f3942ad4_14 e = .missing ↔ gap check_e3b6f3942ad4_14 e :=
  gap_iff check_e3b6f3942ad4_14 e
example : tests check_e3b6f3942ad4_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十五条（节选）　市、沿江各区人民政府和江北新区管理机构应当按照长江流域河湖岸线保护规划、修复规范等要求，制定并组织实施河湖岸线修复计划，
依明示要求办理
-/
def check_44474dc3f795_35 : Rule := ⟨"市、沿江各区人民政府和江北新区管理机构", .instruction, "按照长江流域河湖岸线保护规划、修复规范等要求", "制定并组织实施河湖岸线修复计划"⟩
theorem rule_44474dc3f795_35 (e : Evidence) :
    review check_44474dc3f795_35 e = .missing ↔ gap check_44474dc3f795_35 e :=
  gap_iff check_44474dc3f795_35 e
example : tests check_44474dc3f795_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四十九条（节选）　沿江各区人民政府、江北新区管理机构应当按照长江河道段格化巡查管理的要求，组织协调巡查管理工作，
依明示要求办理
-/
def check_44474dc3f795_49 : Rule := ⟨"沿江各区人民政府、江北新区管理机构", .instruction, "按照长江河道段格化巡查管理的要求", "组织协调巡查管理工作"⟩
theorem rule_44474dc3f795_49 (e : Evidence) :
    review check_44474dc3f795_49 e = .missing ↔ gap check_44474dc3f795_49 e :=
  gap_iff check_44474dc3f795_49 e
example : tests check_44474dc3f795_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第四条（节选）　城墙保护应当遵循保护为主、科学规划、合理利用、依法管理的原则。
原则适用核对
-/
def check_36ace71d0dac_4 : Rule := ⟨"城墙保护", none, .principle, "保护为主、科学规划、合理利用、依法管理的原则",
    "保护为主、科学规划、合理利用、依法管理的原则", [], none⟩
theorem rule_36ace71d0dac_4 (e : Evidence) :
    review check_36ace71d0dac_4 e = .unmet ↔ gap check_36ace71d0dac_4 e :=
  gap_iff check_36ace71d0dac_4 e
example : tests check_36ace71d0dac_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第四十五条（节选）　市、区人民政府和江北新区管理机构应当根据本市养老服务设施布局专项规划和建设计划，将养老服务设施用地纳入国土空间规划、土地利用年度计划和国有建设用地供应计划。
办理依据核对
-/
def check_bec7f38206cb_45 : Rule := ⟨"市、区人民政府和江北新区管理机构", none, .basedOn, "本市养老服务设施布局专项规划和建设计划",
    "本市养老服务设施布局专项规划和建设计划", [], some "将养老服务设施用地纳入国土空间规划、土地利用年度计划和国有建设用地供应计划"⟩
theorem rule_bec7f38206cb_45 (e : Evidence) :
    review check_bec7f38206cb_45 e = .unmet ↔ gap check_bec7f38206cb_45 e :=
  gap_iff check_bec7f38206cb_45 e
example : tests check_bec7f38206cb_45 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第四条（节选）　农村公路的发展应当遵循政府主导、各方参与、统筹规划、节约土地、保护耕地、建管养并重的原则。
原则适用核对
-/
def check_a7603b28a18e_4 : Rule := ⟨"农村公路的发展", none, .principle, "政府主导、各方参与、统筹规划、节约土地、保护耕地、建管养并重的原则",
    "政府主导、各方参与、统筹规划、节约土地、保护耕地、建管养并重的原则", [], none⟩
theorem rule_a7603b28a18e_4 (e : Evidence) :
    review check_a7603b28a18e_4 e = .unmet ↔ gap check_a7603b28a18e_4 e :=
  gap_iff check_a7603b28a18e_4 e
example : tests check_a7603b28a18e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第二十七条（节选）　农田水利工程管理主体应当根据应急预案制定具体工作方案。
办理依据核对
-/
def check_48671c1c494c_27 : Rule := ⟨"农田水利工程管理主体", none, .basedOn, "应急预案",
    "应急预案", [], some "制定具体工作方案"⟩
theorem rule_48671c1c494c_27 (e : Evidence) :
    review check_48671c1c494c_27 e = .unmet ↔ gap check_48671c1c494c_27 e :=
  gap_iff check_48671c1c494c_27 e
example : tests check_48671c1c494c_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第二条（节选）　城市数字治理应当坚持统筹规划、数据驱动、共享融合、多元参与、安全可控的原则。
原则适用核对
-/
def check_b209d5eb9e30_2 : Rule := ⟨"城市数字治理", none, .principle, "统筹规划、数据驱动、共享融合、多元参与、安全可控的原则",
    "统筹规划、数据驱动、共享融合、多元参与、安全可控的原则", [], none⟩
theorem rule_b209d5eb9e30_2 (e : Evidence) :
    review check_b209d5eb9e30_2 e = .unmet ↔ gap check_b209d5eb9e30_2 e :=
  gap_iff check_b209d5eb9e30_2 e
example : tests check_b209d5eb9e30_2 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第三条（节选）　房屋使用安全管理应当遵循预防为主、防治结合、城乡统筹、属地管理的原则。
原则适用核对
-/
def check_6d2f56e34b06_3 : Rule := ⟨"房屋使用安全管理", none, .principle, "预防为主、防治结合、城乡统筹、属地管理的原则",
    "预防为主、防治结合、城乡统筹、属地管理的原则", [], none⟩
theorem rule_6d2f56e34b06_3 (e : Evidence) :
    review check_6d2f56e34b06_3 e = .unmet ↔ gap check_6d2f56e34b06_3 e :=
  gap_iff check_6d2f56e34b06_3 e
example : tests check_6d2f56e34b06_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第三条（节选）　本市排水工作应当遵循科学规划、建管并重、雨污分流、保障安全、综合利用、城乡统筹的原则。
原则适用核对
-/
def check_6c0d80ebec7c_3 : Rule := ⟨"本市排水工作", none, .principle, "科学规划、建管并重、雨污分流、保障安全、综合利用、城乡统筹的原则",
    "科学规划、建管并重、雨污分流、保障安全、综合利用、城乡统筹的原则", [], none⟩
theorem rule_6c0d80ebec7c_3 (e : Evidence) :
    review check_6c0d80ebec7c_3 e = .unmet ↔ gap check_6c0d80ebec7c_3 e :=
  gap_iff check_6c0d80ebec7c_3 e
example : tests check_6c0d80ebec7c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第十五条（节选）　新建、改建、扩建排水设施应当按照排水专项规划建设雨水、污水分流排放设施。
依规办理核对
-/
def check_6c0d80ebec7c_15 : Rule := ⟨"新建、改建、扩建排水设施", none, .applyRule, "排水专项规划",
    "排水专项规划", [], some "建设雨水、污水分流排放设施"⟩
theorem rule_6c0d80ebec7c_15 (e : Evidence) :
    review check_6c0d80ebec7c_15 e = .unmet ↔ gap check_6c0d80ebec7c_15 e :=
  gap_iff check_6c0d80ebec7c_15 e
example : tests check_6c0d80ebec7c_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第二条（节选）　凡在本市行政区域内从事旅游经营与管理的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_8467310cf4b0_2 : Rule := ⟨"凡在本市行政区域内从事旅游经营与管理的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8467310cf4b0_2 (e : Evidence) :
    review check_8467310cf4b0_2 e = .unmet ↔ gap check_8467310cf4b0_2 e :=
  gap_iff check_8467310cf4b0_2 e
example : tests check_8467310cf4b0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十六条（节选）　新建民用建筑项目的审批(核准或者备案)、规划，工程的设计、施工、竣工验收，应当执行国家和省民用建筑节能强制性标准和工程竣工验收规范。
遵守执行核对
-/
def check_4ac63fd6c002_16 : Rule := ⟨"新建民用建筑项目的审批(核准或者备案)、规划，工程的设计、施工、竣工验收，", none, .observe, "国家和省民用建筑节能强制性标准和工程竣工验收规范",
    "国家和省民用建筑节能强制性标准和工程竣工验收规范", [], none⟩
theorem rule_4ac63fd6c002_16 (e : Evidence) :
    review check_4ac63fd6c002_16 e = .unmet ↔ gap check_4ac63fd6c002_16 e :=
  gap_iff check_4ac63fd6c002_16 e
example : tests check_4ac63fd6c002_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十一条（节选）　水库根据水质现状和经济社会发展对水量、水质的实际需要划定水功能区，水库的利用应当符合水库水功能区的要求。
符合要求核对
-/
def check_92795730f937_21 : Rule := ⟨"水库根据水质现状和经济社会发展对水量、水质的实际需要划定水功能区，水库的利用", none, .matchRule, "水库水功能区的要求",
    "水库水功能区的要求", [], none⟩
theorem rule_92795730f937_21 (e : Evidence) :
    review check_92795730f937_21 e = .unmet ↔ gap check_92795730f937_21 e :=
  gap_iff check_92795730f937_21 e
example : tests check_92795730f937_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第十六条（节选）　江宁区人民政府应当根据汤山旅游资源保护规划设立汤山温泉资源保护区。
办理依据核对
-/
def check_4e05b612cca1_16 : Rule := ⟨"江宁区人民政府", none, .basedOn, "汤山旅游资源保护规划",
    "汤山旅游资源保护规划", [], some "设立汤山温泉资源保护区"⟩
theorem rule_4e05b612cca1_16 (e : Evidence) :
    review check_4e05b612cca1_16 e = .unmet ↔ gap check_4e05b612cca1_16 e :=
  gap_iff check_4e05b612cca1_16 e
example : tests check_4e05b612cca1_16 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第三十条（节选）　旅游观光车及其他服务设施应当符合环境保护要求。
符合要求核对
-/
def check_4e05b612cca1_30 : Rule := ⟨"旅游观光车及其他服务设施", none, .matchRule, "环境保护要求",
    "环境保护要求", [], none⟩
theorem rule_4e05b612cca1_30 (e : Evidence) :
    review check_4e05b612cca1_30 e = .unmet ↔ gap check_4e05b612cca1_30 e :=
  gap_iff check_4e05b612cca1_30 e
example : tests check_4e05b612cca1_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第八条（节选）　市园林、宗教事务、文物行政主管部门以及玄武区人民政府应当根据景区详细规划制定景区设计。
办理依据核对
-/
def check_9cf3b30dee67_8 : Rule := ⟨"市园林、宗教事务、文物行政主管部门以及玄武区人民政府", none, .basedOn, "景区详细规划",
    "景区详细规划", [], some "制定景区设计"⟩
theorem rule_9cf3b30dee67_8 (e : Evidence) :
    review check_9cf3b30dee67_8 e = .unmet ↔ gap check_9cf3b30dee67_8 e :=
  gap_iff check_9cf3b30dee67_8 e
example : tests check_9cf3b30dee67_8 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第三条（节选）　电梯安全工作应当遵循安全第一、预防为主、节能环保、综合治理、权责明确、便民高效的原则。
原则适用核对
-/
def check_f55a0c3ff2b0_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、节能环保、综合治理、权责明确、便民高效的原则",
    "安全第一、预防为主、节能环保、综合治理、权责明确、便民高效的原则", [], none⟩
theorem rule_f55a0c3ff2b0_3 (e : Evidence) :
    review check_f55a0c3ff2b0_3 e = .unmet ↔ gap check_f55a0c3ff2b0_3 e :=
  gap_iff check_f55a0c3ff2b0_3 e
example : tests check_f55a0c3ff2b0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第十二条（节选）　旧城区应当结合旧城更新、道路改造、河道治理、棚户区改造、地下空间开发等要求，统筹规划管廊建设。
结合因素核对
-/
def check_6713cf1183f8_12 : Rule := ⟨"旧城区", none, .consider, "旧城更新、道路改造、河道治理、棚户区改造、地下空间开发等要求",
    "旧城更新、道路改造、河道治理、棚户区改造、地下空间开发等要求", [], some "统筹规划管廊建设"⟩
theorem rule_6713cf1183f8_12 (e : Evidence) :
    review check_6713cf1183f8_12 e = .unmet ↔ gap check_6713cf1183f8_12 e :=
  gap_iff check_6713cf1183f8_12 e
example : tests check_6713cf1183f8_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第五条（节选）　航道发展应当遵循保障安全畅通、统筹兼顾、综合利用、建管养并重的原则。
原则适用核对
-/
def check_24d951f38b16_5 : Rule := ⟨"航道发展", none, .principle, "保障安全畅通、统筹兼顾、综合利用、建管养并重的原则",
    "保障安全畅通、统筹兼顾、综合利用、建管养并重的原则", [], none⟩
theorem rule_24d951f38b16_5 (e : Evidence) :
    review check_24d951f38b16_5 e = .unmet ↔ gap check_24d951f38b16_5 e :=
  gap_iff check_24d951f38b16_5 e
example : tests check_24d951f38b16_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十七条（节选）　市、沿江各区人民政府和江北新区管理机构应当按照国家、省有关规定，对长江岸线范围内水土流失地块和容易发生水土流失的区域采取适宜植被种植与恢复、生态廊道建设等有效防治措施。
依规办理核对
-/
def check_44474dc3f795_37 : Rule := ⟨"市、沿江各区人民政府和江北新区管理机构", none, .applyRule, "国家、省有关规定",
    "国家、省有关规定", [], some "对长江岸线范围内水土流失地块和容易发生水土流失的区域采取适宜植被种植与恢复、生态廊道建设等有效防治措施"⟩
theorem rule_44474dc3f795_37 (e : Evidence) :
    review check_44474dc3f795_37 e = .unmet ↔ gap check_44474dc3f795_37 e :=
  gap_iff check_44474dc3f795_37 e
example : tests check_44474dc3f795_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

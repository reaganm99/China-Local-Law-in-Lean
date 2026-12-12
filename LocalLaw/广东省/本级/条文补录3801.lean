import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第三条（节选）　企业和企业经营者合法权益的保护工作应当遵循依法、平等、全面和共同参与的原则。
原则适用核对
-/
def check_ee848b5b04cf_3 : Rule := ⟨"企业和企业经营者合法权益的保护工作", none, .principle, "依法、平等、全面和共同参与的原则",
    "依法、平等、全面和共同参与的原则", [], none⟩
theorem rule_ee848b5b04cf_3 (e : Evidence) :
    review check_ee848b5b04cf_3 e = .unmet ↔ gap check_ee848b5b04cf_3 e :=
  gap_iff check_ee848b5b04cf_3 e
example : tests check_ee848b5b04cf_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第四条（节选）　县级以上人民政府发展改革、科技、工业和信息化、财政、人力资源社会保障、自然资源、生态环境、交通运输、水利、农业农村、商务、文化和旅游、国资、市场监督管理、政务和数据、统计、投资促进等部门，应当按照各自职责做好促进产业有序转移相关工作。
依规办理核对
-/
def check_267877168b3a_4 : Rule := ⟨"县级以上人民政府发展改革、科技、工业和信息化、财政、人力资源社会保障、自然资源、生态环境、交通运输、水利、农业农村、商务、文化和旅游、国资、市场监督管理、政务和数据、统计、投资促进等部门，", none, .applyRule, "各自职责",
    "各自职责", [], some "做好促进产业有序转移相关工作"⟩
theorem rule_267877168b3a_4 (e : Evidence) :
    review check_267877168b3a_4 e = .unmet ↔ gap check_267877168b3a_4 e :=
  gap_iff check_267877168b3a_4 e
example : tests check_267877168b3a_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第五条（节选）　教育、科技、工业和信息化、财政、人力资源社会保障、自然资源、生态环境、交通运输、水利、渔业、文化和旅游、市场监管、政务和数据、体育、能源、海洋综合执法、地方金融管理等有关主管部门和海事管理等有关单位，应当按照各自职责做好促进海洋经济高质量发展的相关工作。
依规办理核对
-/
def check_16d08a6506ba_5 : Rule := ⟨"教育、科技、工业和信息化、财政、人力资源社会保障、自然资源、生态环境、交通运输、水利、渔业、文化和旅游、市场监管、政务和数据、体育、能源、海洋综合执法、地方金融管理等有关主管部门和海事管理等有关单位，", none, .applyRule, "各自职责",
    "各自职责", [], some "做好促进海洋经济高质量发展的相关工作"⟩
theorem rule_16d08a6506ba_5 (e : Evidence) :
    review check_16d08a6506ba_5 e = .unmet ↔ gap check_16d08a6506ba_5 e :=
  gap_iff check_16d08a6506ba_5 e
example : tests check_16d08a6506ba_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第三条（节选）　农村供水应当遵循政府主导、社会参与、因地制宜、保障安全、节约用水的原则。
原则适用核对
-/
def check_941dbcbe1aaf_3 : Rule := ⟨"农村供水", none, .principle, "政府主导、社会参与、因地制宜、保障安全、节约用水的原则",
    "政府主导、社会参与、因地制宜、保障安全、节约用水的原则", [], none⟩
theorem rule_941dbcbe1aaf_3 (e : Evidence) :
    review check_941dbcbe1aaf_3 e = .unmet ↔ gap check_941dbcbe1aaf_3 e :=
  gap_iff check_941dbcbe1aaf_3 e
example : tests check_941dbcbe1aaf_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第四条（节选）　农村公路的发展应当遵循政府主导、分级负责、各方参与、统筹规划、建管养运并重、保障安全畅通和保护环境的原则。
原则适用核对
-/
def check_03304b9e1c24_4 : Rule := ⟨"农村公路的发展", none, .principle, "政府主导、分级负责、各方参与、统筹规划、建管养运并重、保障安全畅通和保护环境的原则",
    "政府主导、分级负责、各方参与、统筹规划、建管养运并重、保障安全畅通和保护环境的原则", [], none⟩
theorem rule_03304b9e1c24_4 (e : Evidence) :
    review check_03304b9e1c24_4 e = .unmet ↔ gap check_03304b9e1c24_4 e :=
  gap_iff check_03304b9e1c24_4 e
example : tests check_03304b9e1c24_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第三条（节选）　化妆品安全工作应当坚持预防为主、风险管理、全程控制、社会共治的原则。
原则适用核对
-/
def check_da649505dfcc_3 : Rule := ⟨"化妆品安全工作", none, .principle, "预防为主、风险管理、全程控制、社会共治的原则",
    "预防为主、风险管理、全程控制、社会共治的原则", [], none⟩
theorem rule_da649505dfcc_3 (e : Evidence) :
    review check_da649505dfcc_3 e = .unmet ↔ gap check_da649505dfcc_3 e :=
  gap_iff check_da649505dfcc_3 e
example : tests check_da649505dfcc_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第二十一条（节选）　委托生产化妆品的原料、直接接触化妆品的容器和包装材料，应当符合本条例第十三条、第十四条的规定。
符合要求核对
-/
def check_da649505dfcc_21 : Rule := ⟨"委托生产化妆品的原料、直接接触化妆品的容器和包装材料，", none, .matchRule, "本条例第十三条、第十四条的规定",
    "本条例第十三条、第十四条的规定", [], none⟩
theorem rule_da649505dfcc_21 (e : Evidence) :
    review check_da649505dfcc_21 e = .unmet ↔ gap check_da649505dfcc_21 e :=
  gap_iff check_da649505dfcc_21 e
example : tests check_da649505dfcc_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第三条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_09e86461a432_3 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_09e86461a432_3 (e : Evidence) :
    review check_09e86461a432_3 e = .unmet ↔ gap check_09e86461a432_3 e :=
  gap_iff check_09e86461a432_3 e
example : tests check_09e86461a432_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第三条（节选）　凡在本省行政区域内开办市场、在市场内从事商品交易、中介服务活动以及市场服务、市场管理，应当遵守本条例。
遵守执行核对
-/
def check_a240eddbb710_3 : Rule := ⟨"凡在本省行政区域内开办市场、在市场内从事商品交易、中介服务活动以及市场服务、市场管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a240eddbb710_3 (e : Evidence) :
    review check_a240eddbb710_3 e = .unmet ↔ gap check_a240eddbb710_3 e :=
  gap_iff check_a240eddbb710_3 e
example : tests check_a240eddbb710_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第五条（节选）　预售商品房应当遵循公平和诚实信用的原则。
原则适用核对
-/
def check_104061040fa4_5 : Rule := ⟨"预售商品房", none, .principle, "公平和诚实信用的原则",
    "公平和诚实信用的原则", [], none⟩
theorem rule_104061040fa4_5 (e : Evidence) :
    review check_104061040fa4_5 e = .unmet ↔ gap check_104061040fa4_5 e :=
  gap_iff check_104061040fa4_5 e
example : tests check_104061040fa4_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第十二条（节选）　地级以上市人民政府应当根据本行政区域总量控制指标，控制或者削减重点大气污染物排放总量。
办理依据核对
-/
def check_2365ca7868c5_12 : Rule := ⟨"地级以上市人民政府", none, .basedOn, "本行政区域总量控制指标",
    "本行政区域总量控制指标", [], some "控制或者削减重点大气污染物排放总量"⟩
theorem rule_2365ca7868c5_12 (e : Evidence) :
    review check_2365ca7868c5_12 e = .unmet ↔ gap check_2365ca7868c5_12 e :=
  gap_iff check_2365ca7868c5_12 e
example : tests check_2365ca7868c5_12 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第二条（节选）　在本省行政区域内从事商品经营和营利性服务的经营者，必须遵守本办法。
遵守执行核对
-/
def check_1cd413525f61_2 : Rule := ⟨"在本省行政区域内从事商品经营和营利性服务的经营者，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_1cd413525f61_2 (e : Evidence) :
    review check_1cd413525f61_2 e = .unmet ↔ gap check_1cd413525f61_2 e :=
  gap_iff check_1cd413525f61_2 e
example : tests check_1cd413525f61_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第七条（节选）　申请律师执业，应当符合律师法和其他法律、行政法规规定的条件。
符合要求核对
-/
def check_3f7309f9e04f_7 : Rule := ⟨"申请律师执业，", none, .matchRule, "律师法和其他法律、行政法规规定的条件",
    "律师法和其他法律、行政法规规定的条件", [], none⟩
theorem rule_3f7309f9e04f_7 (e : Evidence) :
    review check_3f7309f9e04f_7 e = .unmet ↔ gap check_3f7309f9e04f_7 e :=
  gap_iff check_3f7309f9e04f_7 e
example : tests check_3f7309f9e04f_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第四条（节选）　封山育林应当坚持保护生态环境与促进经济社会可持续发展相结合、统一规划与因地制宜相结合、严格管理与科学育林相结合的原则。
原则适用核对
-/
def check_5507fd7bc510_4 : Rule := ⟨"封山育林", none, .principle, "保护生态环境与促进经济社会可持续发展相结合、统一规划与因地制宜相结合、严格管理与科学育林相结合的原则",
    "保护生态环境与促进经济社会可持续发展相结合、统一规划与因地制宜相结合、严格管理与科学育林相结合的原则", [], none⟩
theorem rule_5507fd7bc510_4 (e : Evidence) :
    review check_5507fd7bc510_4 e = .unmet ↔ gap check_5507fd7bc510_4 e :=
  gap_iff check_5507fd7bc510_4 e
example : tests check_5507fd7bc510_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三条（节选）　工伤保险工作应当坚持预防、救治、补偿和康复相结合的原则。
原则适用核对
-/
def check_bc79c915c2e6_3 : Rule := ⟨"工伤保险工作", none, .principle, "预防、救治、补偿和康复相结合的原则",
    "预防、救治、补偿和康复相结合的原则", [], none⟩
theorem rule_bc79c915c2e6_3 (e : Evidence) :
    review check_bc79c915c2e6_3 e = .unmet ↔ gap check_bc79c915c2e6_3 e :=
  gap_iff check_bc79c915c2e6_3 e
example : tests check_bc79c915c2e6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第十一条（节选）　用于成品油零售网点建设的国有土地或者集体经营性建设用地的选址，应当符合国土空间规划和成品油零售网点发展规划。
符合要求核对
-/
def check_c1cb9277218b_11 : Rule := ⟨"用于成品油零售网点建设的国有土地或者集体经营性建设用地的选址，", none, .matchRule, "国土空间规划和成品油零售网点发展规划",
    "国土空间规划和成品油零售网点发展规划", [], none⟩
theorem rule_c1cb9277218b_11 (e : Evidence) :
    review check_c1cb9277218b_11 e = .unmet ↔ gap check_c1cb9277218b_11 e :=
  gap_iff check_c1cb9277218b_11 e
example : tests check_c1cb9277218b_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第三条（节选）　无线电管理应当坚持科学管理、保护资源、保障安全、促进发展的原则。
原则适用核对
-/
def check_ef99b9ac4dbb_3 : Rule := ⟨"无线电管理", none, .principle, "科学管理、保护资源、保障安全、促进发展的原则",
    "科学管理", ["保护资源", "保障安全", "促进发展"], none⟩
theorem rule_ef99b9ac4dbb_3 (e : Evidence) :
    review check_ef99b9ac4dbb_3 e = .unmet ↔ gap check_ef99b9ac4dbb_3 e :=
  gap_iff check_ef99b9ac4dbb_3 e
example : tests check_ef99b9ac4dbb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第十四条（节选）　新建加油站及新登记油罐车应当按照国家标准配套安装油气回收系统；
依规办理核对
-/
def check_648788fd1c7e_14 : Rule := ⟨"新建加油站及新登记油罐车", none, .applyRule, "国家标准",
    "国家标准", [], some "配套安装油气回收系统"⟩
theorem rule_648788fd1c7e_14 (e : Evidence) :
    review check_648788fd1c7e_14 e = .unmet ↔ gap check_648788fd1c7e_14 e :=
  gap_iff check_648788fd1c7e_14 e
example : tests check_648788fd1c7e_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四条（节选）　标准化工作应当坚持政府引导、市场驱动、社会参与、协同推进的原则。
原则适用核对
-/
def check_847b7b9ab5dc_4 : Rule := ⟨"标准化工作", none, .principle, "政府引导、市场驱动、社会参与、协同推进的原则",
    "政府引导、市场驱动、社会参与、协同推进的原则", [], none⟩
theorem rule_847b7b9ab5dc_4 (e : Evidence) :
    review check_847b7b9ab5dc_4 e = .unmet ↔ gap check_847b7b9ab5dc_4 e :=
  gap_iff check_847b7b9ab5dc_4 e
example : tests check_847b7b9ab5dc_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第五条（节选）　水产品生产经营者对其生产经营的水产品质量安全负责，生产经营的水产品应当符合水产品质量安全国家标准、行业标准或者地方标准。
符合要求核对
-/
def check_60ca16bfb4cf_5 : Rule := ⟨"水产品生产经营者对其生产经营的水产品质量安全负责，生产经营的水产品", none, .matchRule, "水产品质量安全国家标准、行业标准或者地方标准",
    "水产品质量安全国家标准、行业标准或者地方标准", [], none⟩
theorem rule_60ca16bfb4cf_5 (e : Evidence) :
    review check_60ca16bfb4cf_5 e = .unmet ↔ gap check_60ca16bfb4cf_5 e :=
  gap_iff check_60ca16bfb4cf_5 e
example : tests check_60ca16bfb4cf_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第三条（节选）　燃气工作应当遵循统筹规划、安全便民、保障供应、规范服务、节能高效和建管并重的原则。
原则适用核对
-/
def check_73217265eb57_3 : Rule := ⟨"燃气工作", none, .principle, "统筹规划、安全便民、保障供应、规范服务、节能高效和建管并重的原则",
    "统筹规划、安全便民、保障供应、规范服务、节能高效和建管并重的原则", [], none⟩
theorem rule_73217265eb57_3 (e : Evidence) :
    review check_73217265eb57_3 e = .unmet ↔ gap check_73217265eb57_3 e :=
  gap_iff check_73217265eb57_3 e
example : tests check_73217265eb57_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第三条（节选）　电梯使用安全工作应当遵循安全第一、预防为主、权责明确、便民高效的原则。
原则适用核对
-/
def check_14da31b3fd67_3 : Rule := ⟨"电梯使用安全工作", none, .principle, "安全第一、预防为主、权责明确、便民高效的原则",
    "安全第一、预防为主、权责明确、便民高效的原则", [], none⟩
theorem rule_14da31b3fd67_3 (e : Evidence) :
    review check_14da31b3fd67_3 e = .unmet ↔ gap check_14da31b3fd67_3 e :=
  gap_iff check_14da31b3fd67_3 e
example : tests check_14da31b3fd67_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二条（节选）　在本省行政区域内从事盐资源开发和盐产品生产、加工、储运、购销等活动，应当遵守本条例。
遵守执行核对
-/
def check_c7a0b5ac66f3_2 : Rule := ⟨"在本省行政区域内从事盐资源开发和盐产品生产、加工、储运、购销等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c7a0b5ac66f3_2 (e : Evidence) :
    review check_c7a0b5ac66f3_2 e = .unmet ↔ gap check_c7a0b5ac66f3_2 e :=
  gap_iff check_c7a0b5ac66f3_2 e
example : tests check_c7a0b5ac66f3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三条（节选）　社会救助工作应当遵循公开、公平、公正、及时的原则。
原则适用核对
-/
def check_8df9b92c80c1_3 : Rule := ⟨"社会救助工作", none, .principle, "公开、公平、公正、及时的原则",
    "公开、公平、公正、及时的原则", [], none⟩
theorem rule_8df9b92c80c1_3 (e : Evidence) :
    review check_8df9b92c80c1_3 e = .unmet ↔ gap check_8df9b92c80c1_3 e :=
  gap_iff check_8df9b92c80c1_3 e
example : tests check_8df9b92c80c1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第三条（节选）　社会科学普及工作应当坚持政府领导、社会支持、公众参与、资源共享、服务大众、法制保障的原则。
原则适用核对
-/
def check_c2e25f8bfe74_3 : Rule := ⟨"社会科学普及工作", none, .principle, "政府领导、社会支持、公众参与、资源共享、服务大众、法制保障的原则",
    "政府领导、社会支持、公众参与、资源共享、服务大众、法制保障的原则", [], none⟩
theorem rule_c2e25f8bfe74_3 (e : Evidence) :
    review check_c2e25f8bfe74_3 e = .unmet ↔ gap check_c2e25f8bfe74_3 e :=
  gap_iff check_c2e25f8bfe74_3 e
example : tests check_c2e25f8bfe74_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第三条（节选）　科普是公益事业，应当坚持政府主导、社会协同、全民参与、普惠共享的原则。
原则适用核对
-/
def check_f0bfc5e30677_3 : Rule := ⟨"科普是公益事业，", none, .principle, "政府主导、社会协同、全民参与、普惠共享的原则",
    "政府主导、社会协同、全民参与、普惠共享的原则", [], none⟩
theorem rule_f0bfc5e30677_3 (e : Evidence) :
    review check_f0bfc5e30677_3 e = .unmet ↔ gap check_f0bfc5e30677_3 e :=
  gap_iff check_f0bfc5e30677_3 e
example : tests check_f0bfc5e30677_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第三条（节选）　节能应当坚持宏观调控、政策激励、市场运作、技术推进和企业为主、全社会参与的原则。
原则适用核对
-/
def check_50409fafc431_3 : Rule := ⟨"节能", none, .principle, "宏观调控、政策激励、市场运作、技术推进和企业为主、全社会参与的原则",
    "宏观调控、政策激励、市场运作、技术推进和企业为主、全社会参与的原则", [], none⟩
theorem rule_50409fafc431_3 (e : Evidence) :
    review check_50409fafc431_3 e = .unmet ↔ gap check_50409fafc431_3 e :=
  gap_iff check_50409fafc431_3 e
example : tests check_50409fafc431_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第二条（节选）　本省行政区域内的车辆驾驶人、车辆所有人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_9798e26ad56c_2 : Rule := ⟨"本省行政区域内的车辆驾驶人、车辆所有人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9798e26ad56c_2 (e : Evidence) :
    review check_9798e26ad56c_2 e = .unmet ↔ gap check_9798e26ad56c_2 e :=
  gap_iff check_9798e26ad56c_2 e
example : tests check_9798e26ad56c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十七条（节选）　驾驶机动车通过上跨铁路桥梁或者下穿铁路桥梁、涵洞的道路，应当遵守限载、限高、限宽、限长等规定。
遵守执行核对
-/
def check_e0da50bc38ba_27 : Rule := ⟨"驾驶机动车通过上跨铁路桥梁或者下穿铁路桥梁、涵洞的道路，", none, .observe, "限载、限高、限宽、限长等规定",
    "限载、限高、限宽、限长等规定", [], none⟩
theorem rule_e0da50bc38ba_27 (e : Evidence) :
    review check_e0da50bc38ba_27 e = .unmet ↔ gap check_e0da50bc38ba_27 e :=
  gap_iff check_e0da50bc38ba_27 e
example : tests check_e0da50bc38ba_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第十四条（节选）　经营者应当按照强制性国家标准或者有关规定，配备相应的专业技术人员担任教员和开展技术指导、救护等工作。
依规办理核对
-/
def check_85a933f48918_14 : Rule := ⟨"经营者", none, .applyRule, "强制性国家标准或者有关规定",
    "强制性国家标准或者有关规定", [], some "配备相应的专业技术人员担任教员和开展技术指导、救护等工作"⟩
theorem rule_85a933f48918_14 (e : Evidence) :
    review check_85a933f48918_14 e = .unmet ↔ gap check_85a933f48918_14 e :=
  gap_iff check_85a933f48918_14 e
example : tests check_85a933f48918_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

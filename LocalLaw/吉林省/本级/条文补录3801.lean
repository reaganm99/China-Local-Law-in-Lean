import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第四条（节选）　保护区的保护管理工作必须遵循保护为主、护养结合、统一规划的原则。
原则适用核对
-/
def check_a52e78b2d8da_4 : Rule := ⟨"保护区的保护管理工作", none, .principle, "保护为主、护养结合、统一规划的原则",
    "保护为主、护养结合、统一规划的原则", [], none⟩
theorem rule_a52e78b2d8da_4 (e : Evidence) :
    review check_a52e78b2d8da_4 e = .unmet ↔ gap check_a52e78b2d8da_4 e :=
  gap_iff check_a52e78b2d8da_4 e
example : tests check_a52e78b2d8da_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第三条（节选）　专利工作应当遵循激励创造、促进运用、依法保护、科学管理、完善服务的原则。
原则适用核对
-/
def check_8ba98cc32898_3 : Rule := ⟨"专利工作", none, .principle, "激励创造、促进运用、依法保护、科学管理、完善服务的原则",
    "激励创造", ["促进运用", "依法保护", "科学管理", "完善服务"], none⟩
theorem rule_8ba98cc32898_3 (e : Evidence) :
    review check_8ba98cc32898_3 e = .unmet ↔ gap check_8ba98cc32898_3 e :=
  gap_iff check_8ba98cc32898_3 e
example : tests check_8ba98cc32898_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第九条（节选）　公证机构冠名、设置条件、负责人任职、变更相关事项等应当符合公证法以及其他相关规定。
符合要求核对
-/
def check_250f28f7f8c9_9 : Rule := ⟨"公证机构冠名、设置条件、负责人任职、变更相关事项等", none, .matchRule, "公证法以及其他相关规定",
    "公证法以及其他相关规定", [], none⟩
theorem rule_250f28f7f8c9_9 (e : Evidence) :
    review check_250f28f7f8c9_9 e = .unmet ↔ gap check_250f28f7f8c9_9 e :=
  gap_iff check_250f28f7f8c9_9 e
example : tests check_250f28f7f8c9_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第四条（节选）　公路发展应当遵循全面规划、合理布局、确保质量、保障畅通、保护环境、建设改造与养护管理并重的原则。
原则适用核对
-/
def check_7a7bb120f123_4 : Rule := ⟨"公路发展", none, .principle, "全面规划、合理布局、确保质量、保障畅通、保护环境、建设改造与养护管理并重的原则",
    "全面规划、合理布局、确保质量、保障畅通、保护环境、建设改造与养护管理并重的原则", [], none⟩
theorem rule_7a7bb120f123_4 (e : Evidence) :
    review check_7a7bb120f123_4 e = .unmet ↔ gap check_7a7bb120f123_4 e :=
  gap_iff check_7a7bb120f123_4 e
example : tests check_7a7bb120f123_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第五十条（节选）　在公路用地和公路建筑控制区内，提供加油、维修、餐饮、购物、休息、广告经营服务的单位和个人，应当遵守公路经营服务规范。
遵守执行核对
-/
def check_7a7bb120f123_50 : Rule := ⟨"在公路用地和公路建筑控制区内，提供加油、维修、餐饮、购物、休息、广告经营服务的单位和个人，", none, .observe, "公路经营服务规范",
    "公路经营服务规范", [], none⟩
theorem rule_7a7bb120f123_50 (e : Evidence) :
    review check_7a7bb120f123_50 e = .unmet ↔ gap check_7a7bb120f123_50 e :=
  gap_iff check_7a7bb120f123_50 e
example : tests check_7a7bb120f123_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第三条（节选）　农村供水应当坚持政府主导、社会参与、安全卫生、因地制宜、节约用水、优先保障生活用水的原则。
原则适用核对
-/
def check_14a4fb4679e8_3 : Rule := ⟨"农村供水", none, .principle, "政府主导、社会参与、安全卫生、因地制宜、节约用水、优先保障生活用水的原则",
    "政府主导、社会参与、安全卫生、因地制宜、节约用水、优先保障生活用水的原则", [], none⟩
theorem rule_14a4fb4679e8_3 (e : Evidence) :
    review check_14a4fb4679e8_3 e = .unmet ↔ gap check_14a4fb4679e8_3 e :=
  gap_iff check_14a4fb4679e8_3 e
example : tests check_14a4fb4679e8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三条（节选）　凡在本省行政区域内从事与农村水利活动有关的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_0499cfb75e65_3 : Rule := ⟨"凡在本省行政区域内从事与农村水利活动有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0499cfb75e65_3 (e : Evidence) :
    review check_0499cfb75e65_3 e = .unmet ↔ gap check_0499cfb75e65_3 e :=
  gap_iff check_0499cfb75e65_3 e
example : tests check_0499cfb75e65_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第十三条（节选）　经营和使用集体资产，应当遵循保值和增值的原则。
原则适用核对
-/
def check_4837add5bd72_13 : Rule := ⟨"经营和使用集体资产，", none, .principle, "保值和增值的原则",
    "保值和增值的原则", [], none⟩
theorem rule_4837add5bd72_13 (e : Evidence) :
    review check_4837add5bd72_13 e = .unmet ↔ gap check_4837add5bd72_13 e :=
  gap_iff check_4837add5bd72_13 e
example : tests check_4837add5bd72_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第四条（节选）　地质灾害防治工作，应当坚持预防为主、避让与治理相结合和全面规划、突出重点的原则。
原则适用核对
-/
def check_2d8205710ad5_4 : Rule := ⟨"地质灾害防治工作，", none, .principle, "预防为主、避让与治理相结合和全面规划、突出重点的原则",
    "预防为主、避让与治理相结合和全面规划、突出重点的原则", [], none⟩
theorem rule_2d8205710ad5_4 (e : Evidence) :
    review check_2d8205710ad5_4 e = .unmet ↔ gap check_2d8205710ad5_4 e :=
  gap_iff check_2d8205710ad5_4 e
example : tests check_2d8205710ad5_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第五十四条（节选）　在乡、村庄规划区内国有土地上进行建设，应当依照本条例规定办理选址意见书、建设用地规划许可证、建设工程规划许可证。
依规办理核对
-/
def check_65f2c8c814b3_54 : Rule := ⟨"在乡、村庄规划区内国有土地上进行建设，", none, .applyRule, "本条例规定",
    "本条例规定", [], some "办理选址意见书、建设用地规划许可证、建设工程规划许可证"⟩
theorem rule_65f2c8c814b3_54 (e : Evidence) :
    review check_65f2c8c814b3_54 e = .unmet ↔ gap check_65f2c8c814b3_54 e :=
  gap_iff check_65f2c8c814b3_54 e
example : tests check_65f2c8c814b3_54 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第二十八条（节选）　直接涉及运营安全的城市公共汽电车客运重点岗位人员，应当符合国家规定的条件。
符合要求核对
-/
def check_4f7b9d5e80c3_28 : Rule := ⟨"直接涉及运营安全的城市公共汽电车客运重点岗位人员，", none, .matchRule, "国家规定的条件",
    "国家规定的条件", [], none⟩
theorem rule_4f7b9d5e80c3_28 (e : Evidence) :
    review check_4f7b9d5e80c3_28 e = .unmet ↔ gap check_4f7b9d5e80c3_28 e :=
  gap_iff check_4f7b9d5e80c3_28 e
example : tests check_4f7b9d5e80c3_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十二条（节选）　开发建设住宅区、城市街道、商业网点、集贸市场、旅游景点、文化、体育、车站、码头、飞机场、停车场等公共建筑和场所，开发建设单位应当按照规划要求配套建设环境卫生设施。
依规办理核对
-/
def check_fc175734a1ee_52 : Rule := ⟨"开发建设住宅区、城市街道、商业网点、集贸市场、旅游景点、文化、体育、车站、码头、飞机场、停车场等公共建筑和场所，开发建设单位", none, .applyRule, "规划要求",
    "规划要求", [], some "配套建设环境卫生设施"⟩
theorem rule_fc175734a1ee_52 (e : Evidence) :
    review check_fc175734a1ee_52 e = .unmet ↔ gap check_fc175734a1ee_52 e :=
  gap_iff check_fc175734a1ee_52 e
example : tests check_fc175734a1ee_52 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二条（节选）　凡在本省行政区域内的组织和个人，必须遵守本办法。
遵守执行核对
-/
def check_1ad0fbf75278_2 : Rule := ⟨"凡在本省行政区域内的组织和个人，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_1ad0fbf75278_2 (e : Evidence) :
    review check_1ad0fbf75278_2 e = .unmet ↔ gap check_1ad0fbf75278_2 e :=
  gap_iff check_1ad0fbf75278_2 e
example : tests check_1ad0fbf75278_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十五条（节选）　矿山企业和个体采矿者使用的有特殊安全要求的设备、器材、防护用品和安全检测仪器，必须符合国家安全标准或者行业安全标准。
符合要求核对
-/
def check_6661b50fcd3a_25 : Rule := ⟨"矿山企业和个体采矿者使用的有特殊安全要求的设备、器材、防护用品和安全检测仪器，", none, .matchRule, "国家安全标准或者行业安全标准",
    "国家安全标准或者行业安全标准", [], none⟩
theorem rule_6661b50fcd3a_25 (e : Evidence) :
    review check_6661b50fcd3a_25 e = .unmet ↔ gap check_6661b50fcd3a_25 e :=
  gap_iff check_6661b50fcd3a_25 e
example : tests check_6661b50fcd3a_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二条（节选）　在本省行政区域内道路上通行的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本办法。
遵守执行核对
-/
def check_cf489207f45e_2 : Rule := ⟨"在本省行政区域内道路上通行的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_cf489207f45e_2 (e : Evidence) :
    review check_cf489207f45e_2 e = .unmet ↔ gap check_cf489207f45e_2 e :=
  gap_iff check_cf489207f45e_2 e
example : tests check_cf489207f45e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二条（节选）　凡在本省行政区域内的公共道路和露天公共场所举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
遵守执行核对
-/
def check_2a25dc7ad2b1_2 : Rule := ⟨"凡在本省行政区域内的公共道路和露天公共场所举行集会、游行、示威，", some "本省行政区域内", .observe, "《中华人民共和国集会游行示威法》和本办法",
    "《中华人民共和国集会游行示威法》和本办法", [], none⟩
theorem rule_2a25dc7ad2b1_2 (e : Evidence) :
    review check_2a25dc7ad2b1_2 e = .unmet ↔ gap check_2a25dc7ad2b1_2 e :=
  gap_iff check_2a25dc7ad2b1_2 e
example : tests check_2a25dc7ad2b1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第二条（节选）　在本省行政区域内，对少数民族公民进行的各级各类教育，均应当遵守本条例。
遵守执行核对
-/
def check_6fad89b6f5e2_2 : Rule := ⟨"在本省行政区域内，对少数民族公民进行的各级各类教育，均", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6fad89b6f5e2_2 (e : Evidence) :
    review check_6fad89b6f5e2_2 e = .unmet ↔ gap check_6fad89b6f5e2_2 e :=
  gap_iff check_6fad89b6f5e2_2 e
example : tests check_6fad89b6f5e2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第二十四条（节选）　房屋市政工程使用的材料、构配件和设备的质量应当符合设计文件、技术标准和合同要求。
符合要求核对
-/
def check_251b2e9bf458_24 : Rule := ⟨"房屋市政工程使用的材料、构配件和设备的质量", none, .matchRule, "设计文件、技术标准和合同要求",
    "设计文件、技术标准和合同要求", [], none⟩
theorem rule_251b2e9bf458_24 (e : Evidence) :
    review check_251b2e9bf458_24 e = .unmet ↔ gap check_251b2e9bf458_24 e :=
  gap_iff check_251b2e9bf458_24 e
example : tests check_251b2e9bf458_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二条（节选）　在本省行政区域内从事勘察设计活动，应当遵守本条例。
遵守执行核对
-/
def check_35b941641280_2 : Rule := ⟨"在本省行政区域内从事勘察设计活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_35b941641280_2 (e : Evidence) :
    review check_35b941641280_2 e = .unmet ↔ gap check_35b941641280_2 e :=
  gap_iff check_35b941641280_2 e
example : tests check_35b941641280_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三条（节选）　保护区的管理应当遵循统筹规划、加强保护、积极治理、合理开发的原则。
原则适用核对
-/
def check_bed2be018281_3 : Rule := ⟨"保护区的管理", none, .principle, "统筹规划、加强保护、积极治理、合理开发的原则",
    "统筹规划", ["加强保护", "积极治理", "合理开发"], none⟩
theorem rule_bed2be018281_3 (e : Evidence) :
    review check_bed2be018281_3 e = .unmet ↔ gap check_bed2be018281_3 e :=
  gap_iff check_bed2be018281_3 e
example : tests check_bed2be018281_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第六条（节选）　保护区内的居民和在保护区内从事各项生产建设、旅游观光和科学考察等活动的单位和个人，应当依照本条例和有关法律、法规规定，履行保护自然资源和保护治理环境的义务；
依规办理核对
-/
def check_bed2be018281_6 : Rule := ⟨"保护区内的居民和在保护区内从事各项生产建设、旅游观光和科学考察等活动的单位和个人，", none, .applyRule, "本条例和有关法律、法规规定",
    "本条例和有关法律、法规规定", [], some "履行保护自然资源和保护治理环境的义务"⟩
theorem rule_bed2be018281_6 (e : Evidence) :
    review check_bed2be018281_6 e = .unmet ↔ gap check_bed2be018281_6 e :=
  gap_iff check_bed2be018281_6 e
example : tests check_bed2be018281_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第二十七条（节选）　水污染防治设施应当符合经批准或者备案的环境影响评价文件的要求。
符合要求核对
-/
def check_d30df981da4e_27 : Rule := ⟨"水污染防治设施", none, .matchRule, "经批准或者备案的环境影响评价文件的要求",
    "经批准或者备案的环境影响评价文件的要求", [], none⟩
theorem rule_d30df981da4e_27 (e : Evidence) :
    review check_d30df981da4e_27 e = .unmet ↔ gap check_d30df981da4e_27 e :=
  gap_iff check_d30df981da4e_27 e
example : tests check_d30df981da4e_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第二条（节选）　在本省行政区域内从事林地保护管理和开发利用活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_ab302f4a14e9_2 : Rule := ⟨"在本省行政区域内从事林地保护管理和开发利用活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ab302f4a14e9_2 (e : Evidence) :
    review check_ab302f4a14e9_2 e = .unmet ↔ gap check_ab302f4a14e9_2 e :=
  gap_iff check_ab302f4a14e9_2 e
example : tests check_ab302f4a14e9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第四条（节选）　标准化工作应当坚持政府引导、市场驱动、企业为主、社会参与、开放融合的原则。
原则适用核对
-/
def check_ba6f621dd53e_4 : Rule := ⟨"标准化工作", none, .principle, "政府引导、市场驱动、企业为主、社会参与、开放融合的原则",
    "政府引导、市场驱动、企业为主、社会参与、开放融合的原则", [], none⟩
theorem rule_ba6f621dd53e_4 (e : Evidence) :
    review check_ba6f621dd53e_4 e = .unmet ↔ gap check_ba6f621dd53e_4 e :=
  gap_iff check_ba6f621dd53e_4 e
example : tests check_ba6f621dd53e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二条（节选）　在全省境内进行森林资源的保护、培育、采伐利用、植树造林、森林更新、经营管理以及其他改变森林自然生态环境的活动，都必须遵守本条例。
遵守执行核对
-/
def check_686679d1da66_2 : Rule := ⟨"在全省境内进行森林资源的保护、培育、采伐利用、植树造林、森林更新、经营管理以及其他改变森林自然生态环境的活动，都", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_686679d1da66_2 (e : Evidence) :
    review check_686679d1da66_2 e = .unmet ↔ gap check_686679d1da66_2 e :=
  gap_iff check_686679d1da66_2 e
example : tests check_686679d1da66_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第二十四条（节选）　有关单位安装的防雷装置，必须符合国务院气象主管机构的使用规定。
符合要求核对
-/
def check_9f629c603d43_24 : Rule := ⟨"有关单位安装的防雷装置，", none, .matchRule, "国务院气象主管机构的使用规定",
    "国务院气象主管机构的使用规定", [], none⟩
theorem rule_9f629c603d43_24 (e : Evidence) :
    review check_9f629c603d43_24 e = .unmet ↔ gap check_9f629c603d43_24 e :=
  gap_iff check_9f629c603d43_24 e
example : tests check_9f629c603d43_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第二条（节选）　在本省行政区域内从事气象灾害防御活动，应当遵守本条例。
遵守执行核对
-/
def check_fa80754e2ce7_2 : Rule := ⟨"在本省行政区域内从事气象灾害防御活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fa80754e2ce7_2 (e : Evidence) :
    review check_fa80754e2ce7_2 e = .unmet ↔ gap check_fa80754e2ce7_2 e :=
  gap_iff check_fa80754e2ce7_2 e
example : tests check_fa80754e2ce7_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二条（节选）　在本省行政区域内从事与水土保持有关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_090c60e210c8_2 : Rule := ⟨"在本省行政区域内从事与水土保持有关活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_090c60e210c8_2 (e : Evidence) :
    review check_090c60e210c8_2 e = .unmet ↔ gap check_090c60e210c8_2 e :=
  gap_iff check_090c60e210c8_2 e
example : tests check_090c60e210c8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第十条（节选）　水利枢纽、大中型水库、具有防洪任务的重要小型水库、水电站、重要水源工程等，应当按照国家有关规定配套设立专用水文测站或者配备水文监测设施。
依规办理核对
-/
def check_fdf66984b7a3_10 : Rule := ⟨"水利枢纽、大中型水库、具有防洪任务的重要小型水库、水电站、重要水源工程等，", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "配套设立专用水文测站或者配备水文监测设施"⟩
theorem rule_fdf66984b7a3_10 (e : Evidence) :
    review check_fdf66984b7a3_10 e = .unmet ↔ gap check_fdf66984b7a3_10 e :=
  gap_iff check_fdf66984b7a3_10 e
example : tests check_fdf66984b7a3_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第三条（节选）　水网建设应当坚持立足全局、保障民生、节水优先、空间均衡、人水和谐、绿色生态、系统谋划、统筹兼顾的基本原则。
原则适用核对
-/
def check_c24229e3dc52_3 : Rule := ⟨"水网建设", none, .principle, "立足全局、保障民生、节水优先、空间均衡、人水和谐、绿色生态、系统谋划、统筹兼顾的基本原则",
    "立足全局、保障民生、节水优先、空间均衡、人水和谐、绿色生态、系统谋划、统筹兼顾的基本原则", [], none⟩
theorem rule_c24229e3dc52_3 (e : Evidence) :
    review check_c24229e3dc52_3 e = .unmet ↔ gap check_c24229e3dc52_3 e :=
  gap_iff check_c24229e3dc52_3 e
example : tests check_c24229e3dc52_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十一条（节选）　在河道管理范围内，水域和土地的利用应当符合江河行洪、输水和航运的要求；
符合要求核对
-/
def check_01dab53e3469_21 : Rule := ⟨"在河道管理范围内，水域和土地的利用", none, .matchRule, "江河行洪、输水和航运的要求",
    "江河行洪、输水和航运的要求", [], none⟩
theorem rule_01dab53e3469_21 (e : Evidence) :
    review check_01dab53e3469_21 e = .unmet ↔ gap check_01dab53e3469_21 e :=
  gap_iff check_01dab53e3469_21 e
example : tests check_01dab53e3469_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十四条（节选）　跨越河道的管道、线路的净空高度应当符合防洪要求。
符合要求核对
-/
def check_01dab53e3469_24 : Rule := ⟨"跨越河道的管道、线路的净空高度", none, .matchRule, "防洪要求",
    "防洪要求", [], none⟩
theorem rule_01dab53e3469_24 (e : Evidence) :
    review check_01dab53e3469_24 e = .unmet ↔ gap check_01dab53e3469_24 e :=
  gap_iff check_01dab53e3469_24 e
example : tests check_01dab53e3469_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第二条（节选）　在本省行政区域内从事测绘地理信息活动，应当遵守本条例。
遵守执行核对
-/
def check_6d08c8f9923f_2 : Rule := ⟨"在本省行政区域内从事测绘地理信息活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6d08c8f9923f_2 (e : Evidence) :
    review check_6d08c8f9923f_2 e = .unmet ↔ gap check_6d08c8f9923f_2 e :=
  gap_iff check_6d08c8f9923f_2 e
example : tests check_6d08c8f9923f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第十二条（节选）　集中式供水应当符合饮用水集中式供水单位卫生规范的要求。
符合要求核对
-/
def check_b95ea75c776f_12 : Rule := ⟨"集中式供水", none, .matchRule, "饮用水集中式供水单位卫生规范的要求",
    "饮用水集中式供水单位卫生规范的要求", [], none⟩
theorem rule_b95ea75c776f_12 (e : Evidence) :
    review check_b95ea75c776f_12 e = .unmet ↔ gap check_b95ea75c776f_12 e :=
  gap_iff check_b95ea75c776f_12 e
example : tests check_b95ea75c776f_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第三条（节选）　凡属本省负责的矿产资源储量管理活动，必须遵守本条例。
遵守执行核对
-/
def check_958672ca2485_3 : Rule := ⟨"凡属本省负责的矿产资源储量管理活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_958672ca2485_3 (e : Evidence) :
    review check_958672ca2485_3 e = .unmet ↔ gap check_958672ca2485_3 e :=
  gap_iff check_958672ca2485_3 e
example : tests check_958672ca2485_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第二条（节选）　在本省行政区域内从事矿产资源开发利用与保护和监督管理活动，必须遵守本条例。
遵守执行核对
-/
def check_60f8bc77ca1d_2 : Rule := ⟨"在本省行政区域内从事矿产资源开发利用与保护和监督管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_60f8bc77ca1d_2 (e : Evidence) :
    review check_60f8bc77ca1d_2 e = .unmet ↔ gap check_60f8bc77ca1d_2 e :=
  gap_iff check_60f8bc77ca1d_2 e
example : tests check_60f8bc77ca1d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第二十五条（节选）　当发生粮食供求关系和价格显著变化或者有可能显著变化的特定情况，或者启动粮食应急响应时，从事粮食收购、加工、销售的规模以上经营者应当执行省人民政府规定的特定情况下粮食库存量的标准。
遵守执行核对
-/
def check_48e77c1b2f4f_25 : Rule := ⟨"当发生粮食供求关系和价格显著变化或者有可能显著变化的特定情况，或者启动粮食应急响应时，从事粮食收购、加工、销售的规模以上经营者", none, .observe, "省人民政府规定的特定情况下粮食库存量的标准",
    "省人民政府规定的特定情况下粮食库存量的标准", [], none⟩
theorem rule_48e77c1b2f4f_25 (e : Evidence) :
    review check_48e77c1b2f4f_25 e = .unmet ↔ gap check_48e77c1b2f4f_25 e :=
  gap_iff check_48e77c1b2f4f_25 e
example : tests check_48e77c1b2f4f_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第二条（节选）　在本省行政区域内从事耕地质量保护及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_aed8d7f8c4bc_2 : Rule := ⟨"在本省行政区域内从事耕地质量保护及其相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_aed8d7f8c4bc_2 (e : Evidence) :
    review check_aed8d7f8c4bc_2 e = .unmet ↔ gap check_aed8d7f8c4bc_2 e :=
  gap_iff check_aed8d7f8c4bc_2 e
example : tests check_aed8d7f8c4bc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第十六条（节选）　水库、油田、矿山、核电站、特大桥梁、发射塔等重大建设工程，应当按照国家有关规定，建设专用地震监测台网或者专用强震动监测设施。
依规办理核对
-/
def check_2d817a16367d_16 : Rule := ⟨"水库、油田、矿山、核电站、特大桥梁、发射塔等重大建设工程，", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "建设专用地震监测台网或者专用强震动监测设施"⟩
theorem rule_2d817a16367d_16 (e : Evidence) :
    review check_2d817a16367d_16 e = .unmet ↔ gap check_2d817a16367d_16 e :=
  gap_iff check_2d817a16367d_16 e
example : tests check_2d817a16367d_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二条（节选）　凡在本省行政区域内农村集体的有的林地上进行林业生产、经营和管理活动的都必须遵守本条例。
遵守执行核对
-/
def check_97747815740f_2 : Rule := ⟨"凡在本省行政区域内农村集体的有的林地上进行林业生产、经营和管理活动的都", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_97747815740f_2 (e : Evidence) :
    review check_97747815740f_2 e = .unmet ↔ gap check_97747815740f_2 e :=
  gap_iff check_97747815740f_2 e
example : tests check_97747815740f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第四条（节选）　发展集体林业应当坚持生态、经济、社会效益相统一的原则。
原则适用核对
-/
def check_97747815740f_4 : Rule := ⟨"发展集体林业", none, .principle, "生态、经济、社会效益相统一的原则",
    "生态、经济、社会效益相统一的原则", [], none⟩
theorem rule_97747815740f_4 (e : Evidence) :
    review check_97747815740f_4 e = .unmet ↔ gap check_97747815740f_4 e :=
  gap_iff check_97747815740f_4 e
example : tests check_97747815740f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二十八条（节选）　卫生防护区的设置、范围和要求应当符合《饮用天然矿泉水国家标准》。
符合要求核对
-/
def check_c29aecaf7aab_28 : Rule := ⟨"卫生防护区的设置、范围和要求", none, .matchRule, "《饮用天然矿泉水国家标准》",
    "《饮用天然矿泉水国家标准》", [], none⟩
theorem rule_c29aecaf7aab_28 (e : Evidence) :
    review check_c29aecaf7aab_28 e = .unmet ↔ gap check_c29aecaf7aab_28 e :=
  gap_iff check_c29aecaf7aab_28 e
example : tests check_c29aecaf7aab_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第二条（节选）　在高句丽王城、王陵及贵族墓葬保护范围和控制地带内从事保护管理、生产生活、经营服务、旅游开发、参观考察等活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_37f9f0266aea_2 : Rule := ⟨"在高句丽王城、王陵及贵族墓葬保护范围和控制地带内从事保护管理、生产生活、经营服务、旅游开发、参观考察等活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_37f9f0266aea_2 (e : Evidence) :
    review check_37f9f0266aea_2 e = .unmet ↔ gap check_37f9f0266aea_2 e :=
  gap_iff check_37f9f0266aea_2 e
example : tests check_37f9f0266aea_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第二十六条（节选）　集安市人民政府文物行政主管部门应当根据省人民政府批准公布的保护范围设置保护范围标志；
办理依据核对
-/
def check_37f9f0266aea_26 : Rule := ⟨"集安市人民政府文物行政主管部门", none, .basedOn, "省人民政府批准公布的保护范围",
    "省人民政府批准公布的保护范围", [], some "设置保护范围标志"⟩
theorem rule_37f9f0266aea_26 (e : Evidence) :
    review check_37f9f0266aea_26 e = .unmet ↔ gap check_37f9f0266aea_26 e :=
  gap_iff check_37f9f0266aea_26 e
example : tests check_37f9f0266aea_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第三条（节选）　任何单位和个人从事与保护区保护和管理有关的活动，应当遵守本条例。
遵守执行核对
-/
def check_9c86af92abd7_3 : Rule := ⟨"任何单位和个人从事与保护区保护和管理有关的活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9c86af92abd7_3 (e : Evidence) :
    review check_9c86af92abd7_3 e = .unmet ↔ gap check_9c86af92abd7_3 e :=
  gap_iff check_9c86af92abd7_3 e
example : tests check_9c86af92abd7_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第四条（节选）　保护区的保护和管理应当遵循保护优先、统筹规划、依法管护、科学利用、公众参与、损害担责的原则。
原则适用核对
-/
def check_9c86af92abd7_4 : Rule := ⟨"保护区的保护和管理", none, .principle, "保护优先、统筹规划、依法管护、科学利用、公众参与、损害担责的原则",
    "保护优先、统筹规划、依法管护、科学利用、公众参与、损害担责的原则", [], none⟩
theorem rule_9c86af92abd7_4 (e : Evidence) :
    review check_9c86af92abd7_4 e = .unmet ↔ gap check_9c86af92abd7_4 e :=
  gap_iff check_9c86af92abd7_4 e
example : tests check_9c86af92abd7_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第七条（节选）　合作区内任何单位和个人，必须遵守中华人民共和国法律、行政法规和地方性法规。
遵守执行核对
-/
def check_5f28983519d0_7 : Rule := ⟨"合作区内任何单位和个人，", none, .observe, "中华人民共和国法律、行政法规和地方性法规",
    "中华人民共和国法律、行政法规和地方性法规", [], none⟩
theorem rule_5f28983519d0_7 (e : Evidence) :
    review check_5f28983519d0_7 e = .unmet ↔ gap check_5f28983519d0_7 e :=
  gap_iff check_5f28983519d0_7 e
example : tests check_5f28983519d0_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第八条（节选）　开发区内的单位和个人，必须遵守中华人民共和国的法律、法规。
遵守执行核对
-/
def check_5cb5a7048bcc_8 : Rule := ⟨"开发区内的单位和个人，", none, .observe, "中华人民共和国的法律、法规",
    "中华人民共和国的法律、法规", [], none⟩
theorem rule_5cb5a7048bcc_8 (e : Evidence) :
    review check_5cb5a7048bcc_8 e = .unmet ↔ gap check_5cb5a7048bcc_8 e :=
  gap_iff check_5cb5a7048bcc_8 e
example : tests check_5cb5a7048bcc_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

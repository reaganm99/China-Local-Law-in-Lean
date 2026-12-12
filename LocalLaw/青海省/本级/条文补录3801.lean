import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第二条（节选）　凡在本省行政区域内从事与青海湖流域生态环境保护有关的管理、开发、建设、生产、科学研究、文化体育、旅游观光等活动，应当遵守本条例。
遵守执行核对
-/
def check_4ca40e61779d_2 : Rule := ⟨"凡在本省行政区域内从事与青海湖流域生态环境保护有关的管理、开发、建设、生产、科学研究、文化体育、旅游观光等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4ca40e61779d_2 (e : Evidence) :
    review check_4ca40e61779d_2 e = .unmet ↔ gap check_4ca40e61779d_2 e :=
  gap_iff check_4ca40e61779d_2 e
example : tests check_4ca40e61779d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第三条（节选）　专利促进与保护工作应当遵循激励创造、促进运用、依法保护、科学管理、优化服务的原则。
原则适用核对
-/
def check_aeb4c8f906f4_3 : Rule := ⟨"专利促进与保护工作", none, .principle, "激励创造、促进运用、依法保护、科学管理、优化服务的原则",
    "激励创造", ["促进运用", "依法保护", "科学管理", "优化服务"], none⟩
theorem rule_aeb4c8f906f4_3 (e : Evidence) :
    review check_aeb4c8f906f4_3 e = .unmet ↔ gap check_aeb4c8f906f4_3 e :=
  gap_iff check_aeb4c8f906f4_3 e
example : tests check_aeb4c8f906f4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第三十四条（节选）　对当事人因对方不履行调解协议，或者达成协议后又反悔起诉到人民法院的民事案件，原承办该纠纷调解的人民调解委员会应当根据受理该案的人民法院的要求，做好配合工作。
办理依据核对
-/
def check_b40bb51e2733_34 : Rule := ⟨"对当事人因对方不履行调解协议，或者达成协议后又反悔起诉到人民法院的民事案件，原承办该纠纷调解的人民调解委员会", none, .basedOn, "受理该案的人民法院的要求",
    "受理该案的人民法院的要求", [], some "做好配合工作"⟩
theorem rule_b40bb51e2733_34 (e : Evidence) :
    review check_b40bb51e2733_34 e = .unmet ↔ gap check_b40bb51e2733_34 e :=
  gap_iff check_b40bb51e2733_34 e
example : tests check_b40bb51e2733_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二条（节选）　在本省行政区域内从事农业机械监督管理工作和农业机械生产、销售、科研、推广、服务、使用的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_1da674b2f354_2 : Rule := ⟨"在本省行政区域内从事农业机械监督管理工作和农业机械生产、销售、科研、推广、服务、使用的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1da674b2f354_2 (e : Evidence) :
    review check_1da674b2f354_2 e = .unmet ↔ gap check_1da674b2f354_2 e :=
  gap_iff check_1da674b2f354_2 e
example : tests check_1da674b2f354_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第二条（节选）　凡在本省城市规划区国有土地范围内取得土地使用权，从事房地产开发、房地产交易、实施房地产管理，应当遵守本条例。
遵守执行核对
-/
def check_fbe7b8f32a14_2 : Rule := ⟨"凡在本省城市规划区国有土地范围内取得土地使用权，从事房地产开发、房地产交易、实施房地产管理，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fbe7b8f32a14_2 (e : Evidence) :
    review check_fbe7b8f32a14_2 e = .unmet ↔ gap check_fbe7b8f32a14_2 e :=
  gap_iff check_fbe7b8f32a14_2 e
example : tests check_fbe7b8f32a14_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第十一条（节选）　勘察、设计、施工、监理等单位应当依照法律、法规的规定或者合同约定，承担相应的责任。
依规办理核对
-/
def check_fbe7b8f32a14_11 : Rule := ⟨"勘察、设计、施工、监理等单位", none, .applyRule, "法律、法规的规定或者合同约定",
    "法律、法规的规定或者合同约定", [], some "承担相应的责任"⟩
theorem rule_fbe7b8f32a14_11 (e : Evidence) :
    review check_fbe7b8f32a14_11 e = .unmet ↔ gap check_fbe7b8f32a14_11 e :=
  gap_iff check_fbe7b8f32a14_11 e
example : tests check_fbe7b8f32a14_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第三条（节选）　防治大气污染应当遵循规划先行、源头治理、防治结合、公众参与、损害担责的原则。
原则适用核对
-/
def check_938f4dc14bcd_3 : Rule := ⟨"防治大气污染", none, .principle, "规划先行、源头治理、防治结合、公众参与、损害担责的原则",
    "规划先行、源头治理、防治结合、公众参与、损害担责的原则", [], none⟩
theorem rule_938f4dc14bcd_3 (e : Evidence) :
    review check_938f4dc14bcd_3 e = .unmet ↔ gap check_938f4dc14bcd_3 e :=
  gap_iff check_938f4dc14bcd_3 e
example : tests check_938f4dc14bcd_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第二条（节选）　本省行政区域内的组织和个人，均应当遵守本办法。
遵守执行核对
-/
def check_68c14068fbf3_2 : Rule := ⟨"本省行政区域内的组织和个人，均", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_68c14068fbf3_2 (e : Evidence) :
    review check_68c14068fbf3_2 e = .unmet ↔ gap check_68c14068fbf3_2 e :=
  gap_iff check_68c14068fbf3_2 e
example : tests check_68c14068fbf3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第二条（节选）　本省行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动及其监督管理，必须遵守本办法。
遵守执行核对
-/
def check_06da40a84176_2 : Rule := ⟨"本省行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动及其监督管理，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_06da40a84176_2 (e : Evidence) :
    review check_06da40a84176_2 e = .unmet ↔ gap check_06da40a84176_2 e :=
  gap_iff check_06da40a84176_2 e
example : tests check_06da40a84176_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二条（节选）　凡本省行政区域内的一切单位和个人，均应当遵守本办法。
遵守执行核对
-/
def check_3bce4ed058a1_2 : Rule := ⟨"凡本省行政区域内的一切单位和个人，均", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_3bce4ed058a1_2 (e : Evidence) :
    review check_3bce4ed058a1_2 e = .unmet ↔ gap check_3bce4ed058a1_2 e :=
  gap_iff check_3bce4ed058a1_2 e
example : tests check_3bce4ed058a1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第二条（节选）　在本省行政区域内从事母婴保健管理工作和相关技术服务等活动应当遵守本办法。
遵守执行核对
-/
def check_6fb228e6e27c_2 : Rule := ⟨"在本省行政区域内从事母婴保健管理工作和相关技术服务等活动", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_6fb228e6e27c_2 (e : Evidence) :
    review check_6fb228e6e27c_2 e = .unmet ↔ gap check_6fb228e6e27c_2 e :=
  gap_iff check_6fb228e6e27c_2 e
example : tests check_6fb228e6e27c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第二条（节选）　在本省行政区域内从事水土保持及相关活动，应当遵守本办法。
遵守执行核对
-/
def check_c2d07e3a94ca_2 : Rule := ⟨"在本省行政区域内从事水土保持及相关活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_c2d07e3a94ca_2 (e : Evidence) :
    review check_c2d07e3a94ca_2 e = .unmet ↔ gap check_c2d07e3a94ca_2 e :=
  gap_iff check_c2d07e3a94ca_2 e
example : tests check_c2d07e3a94ca_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第二条（节选）　在本省行政区域内开发、利用、节约、保护、管理水资源，防治水害，应当遵守水法和本办法。
遵守执行核对
-/
def check_df3cae04d503_2 : Rule := ⟨"在本省行政区域内开发、利用、节约、保护、管理水资源，防治水害，", some "本省行政区域内", .observe, "水法和本办法",
    "水法和本办法", [], none⟩
theorem rule_df3cae04d503_2 (e : Evidence) :
    review check_df3cae04d503_2 e = .unmet ↔ gap check_df3cae04d503_2 e :=
  gap_iff check_df3cae04d503_2 e
example : tests check_df3cae04d503_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第二条（节选）　在本省行政区域内从事测绘及相关活动，应当遵守本办法。
遵守执行核对
-/
def check_21a7bf31c675_2 : Rule := ⟨"在本省行政区域内从事测绘及相关活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_21a7bf31c675_2 (e : Evidence) :
    review check_21a7bf31c675_2 e = .unmet ↔ gap check_21a7bf31c675_2 e :=
  gap_iff check_21a7bf31c675_2 e
example : tests check_21a7bf31c675_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二条（节选）　在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守道路交通安全法律、行政法规和本办法。
遵守执行核对
-/
def check_066e86fbdc3a_2 : Rule := ⟨"在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "道路交通安全法律、行政法规和本办法",
    "道路交通安全法律、行政法规和本办法", [], none⟩
theorem rule_066e86fbdc3a_2 (e : Evidence) :
    review check_066e86fbdc3a_2 e = .unmet ↔ gap check_066e86fbdc3a_2 e :=
  gap_iff check_066e86fbdc3a_2 e
example : tests check_066e86fbdc3a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第二条（节选）　在本省行政区域内从事建筑市场管理和建筑经营活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_37664d9b87a1_2 : Rule := ⟨"在本省行政区域内从事建筑市场管理和建筑经营活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_37664d9b87a1_2 (e : Evidence) :
    review check_37664d9b87a1_2 e = .unmet ↔ gap check_37664d9b87a1_2 e :=
  gap_iff check_37664d9b87a1_2 e
example : tests check_37664d9b87a1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第三条（节选）　凡在本省行政区域内从事户外广告活动的广告主、广告经营者、广告发布者和广告监督管理者均应当遵守本条例。
遵守执行核对
-/
def check_0466b24a3275_3 : Rule := ⟨"凡在本省行政区域内从事户外广告活动的广告主、广告经营者、广告发布者和广告监督管理者均", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0466b24a3275_3 (e : Evidence) :
    review check_0466b24a3275_3 e = .unmet ↔ gap check_0466b24a3275_3 e :=
  gap_iff check_0466b24a3275_3 e
example : tests check_0466b24a3275_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第五条（节选）　省人民政府和涉及枸杞产业的市、县级人民政府发展改革、财政、人力资源社会保障、自然资源、生态环境、水利、科技、工业和信息化、商务、文化和旅游、卫生健康、林草、市场监管、金融监管等部门及气象等机构应当按照各自职责做好枸杞产业发展的相关工作。
依规办理核对
-/
def check_bc22e5c01edd_5 : Rule := ⟨"省人民政府和涉及枸杞产业的市、县级人民政府发展改革、财政、人力资源社会保障、自然资源、生态环境、水利、科技、工业和信息化、商务、文化和旅游、卫生健康、林草、市场监管、金融监管等部门及气象等机构", none, .applyRule, "各自职责",
    "各自职责", [], some "做好枸杞产业发展的相关工作"⟩
theorem rule_bc22e5c01edd_5 (e : Evidence) :
    review check_bc22e5c01edd_5 e = .unmet ↔ gap check_bc22e5c01edd_5 e :=
  gap_iff check_bc22e5c01edd_5 e
example : tests check_bc22e5c01edd_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第三条（节选）　水利工程管理应当坚持政府领导、部门协同、分级负责、社会参与的原则。
原则适用核对
-/
def check_a5ccae2ed23d_3 : Rule := ⟨"水利工程管理", none, .principle, "政府领导、部门协同、分级负责、社会参与的原则",
    "政府领导、部门协同、分级负责、社会参与的原则", [], none⟩
theorem rule_a5ccae2ed23d_3 (e : Evidence) :
    review check_a5ccae2ed23d_3 e = .unmet ↔ gap check_a5ccae2ed23d_3 e :=
  gap_iff check_a5ccae2ed23d_3 e
example : tests check_a5ccae2ed23d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第三条（节选）　治理货物运输车辆超限超载工作应当坚持政府领导、部门联动、综合治理、科技支撑、源头管控与通行监管相结合的原则。
原则适用核对
-/
def check_673cae17021f_3 : Rule := ⟨"治理货物运输车辆超限超载工作", none, .principle, "政府领导、部门联动、综合治理、科技支撑、源头管控与通行监管相结合的原则",
    "政府领导、部门联动、综合治理、科技支撑、源头管控与通行监管相结合的原则", [], none⟩
theorem rule_673cae17021f_3 (e : Evidence) :
    review check_673cae17021f_3 e = .unmet ↔ gap check_673cae17021f_3 e :=
  gap_iff check_673cae17021f_3 e
example : tests check_673cae17021f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第三条（节选）　电梯安全工作应当坚持安全第一、预防为主、权责明确、多元共治、便民高效的原则。
原则适用核对
-/
def check_f59bb485620d_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、多元共治、便民高效的原则",
    "安全第一、预防为主、权责明确、多元共治、便民高效的原则", [], none⟩
theorem rule_f59bb485620d_3 (e : Evidence) :
    review check_f59bb485620d_3 e = .unmet ↔ gap check_f59bb485620d_3 e :=
  gap_iff check_f59bb485620d_3 e
example : tests check_f59bb485620d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第二条（节选）　在本省行政区域内从事矿产资源勘查、开采和矿业权转让等矿业活动，必须遵守本条例。
遵守执行核对
-/
def check_06a1ef19c08b_2 : Rule := ⟨"在本省行政区域内从事矿产资源勘查、开采和矿业权转让等矿业活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_06a1ef19c08b_2 (e : Evidence) :
    review check_06a1ef19c08b_2 e = .unmet ↔ gap check_06a1ef19c08b_2 e :=
  gap_iff check_06a1ef19c08b_2 e
example : tests check_06a1ef19c08b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第三条（节选）　凡在本省行政区域内的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_485e4db4bdc5_3 : Rule := ⟨"凡在本省行政区域内的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_485e4db4bdc5_3 (e : Evidence) :
    review check_485e4db4bdc5_3 e = .unmet ↔ gap check_485e4db4bdc5_3 e :=
  gap_iff check_485e4db4bdc5_3 e
example : tests check_485e4db4bdc5_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第四条（节选）　邮政管理部门对邮政市场实施监督管理，应当遵循公开、公平、公正以及鼓励竞争、促进发展的原则。
原则适用核对
-/
def check_66dc5d6ff3a0_4 : Rule := ⟨"邮政管理部门对邮政市场实施监督管理，", none, .principle, "公开、公平、公正以及鼓励竞争、促进发展的原则",
    "公开、公平、公正以及鼓励竞争、促进发展的原则", [], none⟩
theorem rule_66dc5d6ff3a0_4 (e : Evidence) :
    review check_66dc5d6ff3a0_4 e = .unmet ↔ gap check_66dc5d6ff3a0_4 e :=
  gap_iff check_66dc5d6ff3a0_4 e
example : tests check_66dc5d6ff3a0_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第三条（节选）　县级以上人民代表大会及其常务委员会对政府预算决算等开展全口径审查和全过程监管，应当遵循依法实施、全面规范、突出重点、注重实效、公开透明的原则。
原则适用核对
-/
def check_0da8de37db15_3 : Rule := ⟨"县级以上人民代表大会及其常务委员会对政府预算决算等开展全口径审查和全过程监管，", none, .principle, "依法实施、全面规范、突出重点、注重实效、公开透明的原则",
    "依法实施", ["全面规范", "突出重点", "注重实效", "公开透明"], none⟩
theorem rule_0da8de37db15_3 (e : Evidence) :
    review check_0da8de37db15_3 e = .unmet ↔ gap check_0da8de37db15_3 e :=
  gap_iff check_0da8de37db15_3 e
example : tests check_0da8de37db15_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第四条（节选）　高速公路发展应当坚持科学规划、确保质量、安全畅通、高效便民、保护环境、建管养运并重的原则。
原则适用核对
-/
def check_32250ed8d37c_4 : Rule := ⟨"高速公路发展", none, .principle, "科学规划、确保质量、安全畅通、高效便民、保护环境、建管养运并重的原则",
    "科学规划、确保质量、安全畅通、高效便民、保护环境、建管养运并重的原则", [], none⟩
theorem rule_32250ed8d37c_4 (e : Evidence) :
    review check_32250ed8d37c_4 e = .unmet ↔ gap check_32250ed8d37c_4 e :=
  gap_iff check_32250ed8d37c_4 e
example : tests check_32250ed8d37c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

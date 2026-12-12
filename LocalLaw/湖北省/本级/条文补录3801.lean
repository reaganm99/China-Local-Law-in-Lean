import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第九条（节选）　农业机械产品、维修、作业等质量标准应当执行国家标准或者行业标准。
遵守执行核对
-/
def check_8b7b746f2e6a_9 : Rule := ⟨"农业机械产品、维修、作业等质量标准", none, .observe, "国家标准或者行业标准",
    "国家标准或者行业标准", [], none⟩
theorem rule_8b7b746f2e6a_9 (e : Evidence) :
    review check_8b7b746f2e6a_9 e = .unmet ↔ gap check_8b7b746f2e6a_9 e :=
  gap_iff check_8b7b746f2e6a_9 e
example : tests check_8b7b746f2e6a_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第三条（节选）　农村公路的发展应当遵循政府主导、各方参与、全面规划、节约土地、保护环境、建养并重、保障畅通的原则。
原则适用核对
-/
def check_d1ff492bedb4_3 : Rule := ⟨"农村公路的发展", none, .principle, "政府主导、各方参与、全面规划、节约土地、保护环境、建养并重、保障畅通的原则",
    "政府主导、各方参与、全面规划、节约土地、保护环境、建养并重、保障畅通的原则", [], none⟩
theorem rule_d1ff492bedb4_3 (e : Evidence) :
    review check_d1ff492bedb4_3 e = .unmet ↔ gap check_d1ff492bedb4_3 e :=
  gap_iff check_d1ff492bedb4_3 e
example : tests check_d1ff492bedb4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第二十三条（节选）　农村可再生能源设备和产品的生产应当执行相关的国家标准、行业标准或者地方标准。
遵守执行核对
-/
def check_93db01053232_23 : Rule := ⟨"农村可再生能源设备和产品的生产", none, .observe, "相关的国家标准、行业标准或者地方标准",
    "相关的国家标准、行业标准或者地方标准", [], none⟩
theorem rule_93db01053232_23 (e : Evidence) :
    review check_93db01053232_23 e = .unmet ↔ gap check_93db01053232_23 e :=
  gap_iff check_93db01053232_23 e
example : tests check_93db01053232_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第三十二条（节选）　城市生活垃圾、建筑垃圾处理场所等环境卫生设施的建设，应当符合环境卫生设施标准和技术规范要求。
符合要求核对
-/
def check_9cd7a1ce2d4c_32 : Rule := ⟨"城市生活垃圾、建筑垃圾处理场所等环境卫生设施的建设，", none, .matchRule, "环境卫生设施标准和技术规范要求",
    "环境卫生设施标准和技术规范要求", [], none⟩
theorem rule_9cd7a1ce2d4c_32 (e : Evidence) :
    review check_9cd7a1ce2d4c_32 e = .unmet ↔ gap check_9cd7a1ce2d4c_32 e :=
  gap_iff check_9cd7a1ce2d4c_32 e
example : tests check_9cd7a1ce2d4c_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二条（节选）　在本省行政区域内从事产品生产、销售和与产品生产、销售相关的活动，必须遵守本办法。
遵守执行核对
-/
def check_eb8144c73feb_2 : Rule := ⟨"在本省行政区域内从事产品生产、销售和与产品生产、销售相关的活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_eb8144c73feb_2 (e : Evidence) :
    review check_eb8144c73feb_2 e = .unmet ↔ gap check_eb8144c73feb_2 e :=
  gap_iff check_eb8144c73feb_2 e
example : tests check_eb8144c73feb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二条（节选）　本省行政区域内的公民、法人和其他组织，均应当遵守本办法。
遵守执行核对
-/
def check_fdfd2162f3a1_2 : Rule := ⟨"本省行政区域内的公民、法人和其他组织，均", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_fdfd2162f3a1_2 (e : Evidence) :
    review check_fdfd2162f3a1_2 e = .unmet ↔ gap check_fdfd2162f3a1_2 e :=
  gap_iff check_fdfd2162f3a1_2 e
example : tests check_fdfd2162f3a1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十八条（节选）　县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团应当根据代表进村、社区联系人民群众等履职需要，做好组织安排。
办理依据核对
-/
def check_8ce4bcdbcd26_38 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", none, .basedOn, "代表进村、社区联系人民群众等履职需要",
    "代表进村、社区联系人民群众等履职需要", [], some "做好组织安排"⟩
theorem rule_8ce4bcdbcd26_38 (e : Evidence) :
    review check_8ce4bcdbcd26_38 e = .unmet ↔ gap check_8ce4bcdbcd26_38 e :=
  gap_iff check_8ce4bcdbcd26_38 e
example : tests check_8ce4bcdbcd26_38 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第二条（节选）　在本省行政区域内从事矿产资源开采活动，必须遵守《矿山安全法》和本办法。
遵守执行核对
-/
def check_1b9e4bea41df_2 : Rule := ⟨"在本省行政区域内从事矿产资源开采活动，", some "本省行政区域内", .observe, "《矿山安全法》和本办法",
    "《矿山安全法》和本办法", [], none⟩
theorem rule_1b9e4bea41df_2 (e : Evidence) :
    review check_1b9e4bea41df_2 e = .unmet ↔ gap check_1b9e4bea41df_2 e :=
  gap_iff check_1b9e4bea41df_2 e
example : tests check_1b9e4bea41df_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第十八条（节选）　乡村、集镇、居民区、旅游区道路以及其他由个人或者组织自建的供机动车通行的道路，应当按照国家有关标准设置交通标志、交通标线等交通安全设施。
依规办理核对
-/
def check_c95c89e21102_18 : Rule := ⟨"乡村、集镇、居民区、旅游区道路以及其他由个人或者组织自建的供机动车通行的道路，", none, .applyRule, "国家有关标准",
    "国家有关标准", [], some "设置交通标志、交通标线等交通安全设施"⟩
theorem rule_c95c89e21102_18 (e : Evidence) :
    review check_c95c89e21102_18 e = .unmet ↔ gap check_c95c89e21102_18 e :=
  gap_iff check_c95c89e21102_18 e
example : tests check_c95c89e21102_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二条（节选）　本省境内一切防洪活动必须遵守《防洪法》和本办法。
遵守执行核对
-/
def check_b04108c9d107_2 : Rule := ⟨"本省境内一切防洪活动", none, .observe, "《防洪法》和本办法",
    "《防洪法》和本办法", [], none⟩
theorem rule_b04108c9d107_2 (e : Evidence) :
    review check_b04108c9d107_2 e = .unmet ↔ gap check_b04108c9d107_2 e :=
  gap_iff check_b04108c9d107_2 e
example : tests check_b04108c9d107_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第三条（节选）　各级人民政府依法保障公民行使集会、游行、示威的权利，公民在行使集会、游行、示威的权利的时候，必须遵守《集会游行示威法》和本办法。
遵守执行核对
-/
def check_f5ce9bba9c43_3 : Rule := ⟨"各级人民政府依法保障公民行使集会、游行、示威的权利，公民在行使集会、游行、示威的权利的时候，", none, .observe, "《集会游行示威法》和本办法",
    "《集会游行示威法》和本办法", [], none⟩
theorem rule_f5ce9bba9c43_3 (e : Evidence) :
    review check_f5ce9bba9c43_3 e = .unmet ↔ gap check_f5ce9bba9c43_3 e :=
  gap_iff check_f5ce9bba9c43_3 e
example : tests check_f5ce9bba9c43_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三条（节选）　工会劳动法律监督应当遵循依法监督、客观公正、依靠职工、注重预防的原则。
原则适用核对
-/
def check_72726385ed4a_3 : Rule := ⟨"工会劳动法律监督", none, .principle, "依法监督、客观公正、依靠职工、注重预防的原则",
    "依法监督", ["客观公正", "依靠职工", "注重预防"], none⟩
theorem rule_72726385ed4a_3 (e : Evidence) :
    review check_72726385ed4a_3 e = .unmet ↔ gap check_72726385ed4a_3 e :=
  gap_iff check_72726385ed4a_3 e
example : tests check_72726385ed4a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第二十三条（节选）　生产或者进口在国内销售、使用的无线电发射设备，应当符合产品质量等法律法规、国家标准和无线电管理的有关规定。
符合要求核对
-/
def check_f4f7a9a06d81_23 : Rule := ⟨"生产或者进口在国内销售、使用的无线电发射设备，", none, .matchRule, "产品质量等法律法规、国家标准和无线电管理的有关规定",
    "产品质量等法律法规、国家标准和无线电管理的有关规定", [], none⟩
theorem rule_f4f7a9a06d81_23 (e : Evidence) :
    review check_f4f7a9a06d81_23 e = .unmet ↔ gap check_f4f7a9a06d81_23 e :=
  gap_iff check_f4f7a9a06d81_23 e
example : tests check_f4f7a9a06d81_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第二条（节选）　在本省境内从事森林资源的保护、培育、采伐利用、经营管理以及其他影响森林生态环境的活动，必须遵守《森林法》、《实施条例》和本办法。
遵守执行核对
-/
def check_f689939c800a_2 : Rule := ⟨"在本省境内从事森林资源的保护、培育、采伐利用、经营管理以及其他影响森林生态环境的活动，", none, .observe, "《森林法》、《实施条例》和本办法",
    "《森林法》、《实施条例》和本办法", [], none⟩
theorem rule_f689939c800a_2 (e : Evidence) :
    review check_f689939c800a_2 e = .unmet ↔ gap check_f689939c800a_2 e :=
  gap_iff check_f689939c800a_2 e
example : tests check_f689939c800a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第四条（节选）　森林资源流转应当遵循依法、自愿、有偿、平等、公开、诚信原则。
原则适用核对
-/
def check_e2a8a2e390c8_4 : Rule := ⟨"森林资源流转", none, .principle, "依法、自愿、有偿、平等、公开、诚信原则",
    "依法、自愿、有偿、平等、公开、诚信原则", [], none⟩
theorem rule_e2a8a2e390c8_4 (e : Evidence) :
    review check_e2a8a2e390c8_4 e = .unmet ↔ gap check_e2a8a2e390c8_4 e :=
  gap_iff check_e2a8a2e390c8_4 e
example : tests check_e2a8a2e390c8_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民，应当遵守本条例。
遵守执行核对
-/
def check_0a42eeb04ecb_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0a42eeb04ecb_2 (e : Evidence) :
    review check_0a42eeb04ecb_2 e = .unmet ↔ gap check_0a42eeb04ecb_2 e :=
  gap_iff check_0a42eeb04ecb_2 e
example : tests check_0a42eeb04ecb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第十条（节选）　重大基础设施项目的选址和建设，应当符合防御气象灾害的要求。
符合要求核对
-/
def check_8d472559ef07_10 : Rule := ⟨"重大基础设施项目的选址和建设，", none, .matchRule, "防御气象灾害的要求",
    "防御气象灾害的要求", [], none⟩
theorem rule_8d472559ef07_10 (e : Evidence) :
    review check_8d472559ef07_10 e = .unmet ↔ gap check_8d472559ef07_10 e :=
  gap_iff check_8d472559ef07_10 e
example : tests check_8d472559ef07_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第三条（节选）　汉江流域水环境保护应当坚持保护优先、防治结合、综合治理、协同联动、公众参与、损害担责的原则。
原则适用核对
-/
def check_c678db679fa1_3 : Rule := ⟨"汉江流域水环境保护", none, .principle, "保护优先、防治结合、综合治理、协同联动、公众参与、损害担责的原则",
    "保护优先、防治结合、综合治理、协同联动、公众参与、损害担责的原则", [], none⟩
theorem rule_c678db679fa1_3 (e : Evidence) :
    review check_c678db679fa1_3 e = .unmet ↔ gap check_c678db679fa1_3 e :=
  gap_iff check_c678db679fa1_3 e
example : tests check_c678db679fa1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，应当遵守本条例。
遵守执行核对
-/
def check_aee6523730c0_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_aee6523730c0_2 (e : Evidence) :
    review check_aee6523730c0_2 e = .unmet ↔ gap check_aee6523730c0_2 e :=
  gap_iff check_aee6523730c0_2 e
example : tests check_aee6523730c0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第二条（节选）　在本省行政区域内从事测绘活动、使用测绘成果的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_ee0d4604dfa3_2 : Rule := ⟨"在本省行政区域内从事测绘活动、使用测绘成果的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ee0d4604dfa3_2 (e : Evidence) :
    review check_ee0d4604dfa3_2 e = .unmet ↔ gap check_ee0d4604dfa3_2 e :=
  gap_iff check_ee0d4604dfa3_2 e
example : tests check_ee0d4604dfa3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第二十二条（节选）　在本省行政区域内利用空间定位技术、地理信息系统技术、航空航天遥感技术、计算机和网络通讯技术等手段进行地理信息数据的采集、处理和提供的活动，应当执行本条例的相关规定。
遵守执行核对
-/
def check_ee0d4604dfa3_22 : Rule := ⟨"在本省行政区域内利用空间定位技术、地理信息系统技术、航空航天遥感技术、计算机和网络通讯技术等手段进行地理信息数据的采集、处理和提供的活动，", some "本省行政区域内", .observe, "本条例的相关规定",
    "本条例的相关规定", [], none⟩
theorem rule_ee0d4604dfa3_22 (e : Evidence) :
    review check_ee0d4604dfa3_22 e = .unmet ↔ gap check_ee0d4604dfa3_22 e :=
  gap_iff check_ee0d4604dfa3_22 e
example : tests check_ee0d4604dfa3_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本条例。
遵守执行核对
-/
def check_95bd2cc527c3_2 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_95bd2cc527c3_2 (e : Evidence) :
    review check_95bd2cc527c3_2 e = .unmet ↔ gap check_95bd2cc527c3_2 e :=
  gap_iff check_95bd2cc527c3_2 e
example : tests check_95bd2cc527c3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第三条（节选）　燃气工作应当遵循安全第一、预防为主、统筹规划、建管并重、保障供应、规范服务、节能高效的原则。
原则适用核对
-/
def check_1b1bd60fbc4c_3 : Rule := ⟨"燃气工作", none, .principle, "安全第一、预防为主、统筹规划、建管并重、保障供应、规范服务、节能高效的原则",
    "安全第一、预防为主、统筹规划、建管并重、保障供应、规范服务、节能高效的原则", [], none⟩
theorem rule_1b1bd60fbc4c_3 (e : Evidence) :
    review check_1b1bd60fbc4c_3 e = .unmet ↔ gap check_1b1bd60fbc4c_3 e :=
  gap_iff check_1b1bd60fbc4c_3 e
example : tests check_1b1bd60fbc4c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三条（节选）　电梯安全工作应当坚持安全第一、预防为主、权责明确、多元共治、便民高效的原则。
原则适用核对
-/
def check_12ea15f0c5c4_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、多元共治、便民高效的原则",
    "安全第一、预防为主、权责明确、多元共治、便民高效的原则", [], none⟩
theorem rule_12ea15f0c5c4_3 (e : Evidence) :
    review check_12ea15f0c5c4_3 e = .unmet ↔ gap check_12ea15f0c5c4_3 e :=
  gap_iff check_12ea15f0c5c4_3 e
example : tests check_12ea15f0c5c4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第二条（节选）　凡在本省境内从事矿产资源开采活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_5816917c217b_2 : Rule := ⟨"凡在本省境内从事矿产资源开采活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5816917c217b_2 (e : Evidence) :
    review check_5816917c217b_2 e = .unmet ↔ gap check_5816917c217b_2 e :=
  gap_iff check_5816917c217b_2 e
example : tests check_5816917c217b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第十七条（节选）　施工单位应当根据施工图设计文件和绿色建筑标准，将绿色建筑技术措施等相关内容纳入施工方案并组织实施；
办理依据核对
-/
def check_eae75f59858a_17 : Rule := ⟨"施工单位", none, .basedOn, "施工图设计文件和绿色建筑标准",
    "施工图设计文件和绿色建筑标准", [], some "将绿色建筑技术措施等相关内容纳入施工方案并组织实施"⟩
theorem rule_eae75f59858a_17 (e : Evidence) :
    review check_eae75f59858a_17 e = .unmet ↔ gap check_eae75f59858a_17 e :=
  gap_iff check_eae75f59858a_17 e
example : tests check_eae75f59858a_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第十三条（节选）　资产租用应当遵循公开公平和市场化的原则。
原则适用核对
-/
def check_c95021a4b8fc_13 : Rule := ⟨"资产租用", none, .principle, "公开公平和市场化的原则",
    "公开公平和市场化的原则", [], none⟩
theorem rule_c95021a4b8fc_13 (e : Evidence) :
    review check_c95021a4b8fc_13 e = .unmet ↔ gap check_c95021a4b8fc_13 e :=
  gap_iff check_c95021a4b8fc_13 e
example : tests check_c95021a4b8fc_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第二条（节选）　凡在本省行政区域内从事计量活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_419863ec2cee_2 : Rule := ⟨"凡在本省行政区域内从事计量活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_419863ec2cee_2 (e : Evidence) :
    review check_419863ec2cee_2 e = .unmet ↔ gap check_419863ec2cee_2 e :=
  gap_iff check_419863ec2cee_2 e
example : tests check_419863ec2cee_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第十一条（节选）　船舶航行、停泊以及从事船舶有关作业活动，应当遵守污染防治、饮用水水源保护等有关法律、法规和标准、规范。
遵守执行核对
-/
def check_5dcb054b2bcb_11 : Rule := ⟨"船舶航行、停泊以及从事船舶有关作业活动，", none, .observe, "污染防治、饮用水水源保护等有关法律、法规和标准、规范",
    "污染防治、饮用水水源保护等有关法律、法规和标准、规范", [], none⟩
theorem rule_5dcb054b2bcb_11 (e : Evidence) :
    review check_5dcb054b2bcb_11 e = .unmet ↔ gap check_5dcb054b2bcb_11 e :=
  gap_iff check_5dcb054b2bcb_11 e
example : tests check_5dcb054b2bcb_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二条（节选）　在本省行政区域内从事食品、食品添加剂、食品相关产品生产经营和安全管理活动，应当遵守本条例。
遵守执行核对
-/
def check_73230c315ebb_2 : Rule := ⟨"在本省行政区域内从事食品、食品添加剂、食品相关产品生产经营和安全管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_73230c315ebb_2 (e : Evidence) :
    review check_73230c315ebb_2 e = .unmet ↔ gap check_73230c315ebb_2 e :=
  gap_iff check_73230c315ebb_2 e
example : tests check_73230c315ebb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三条（节选）　高速公路管理应当遵循集中统一、安全高效、生态环保、以人为本、便民利民的原则。
原则适用核对
-/
def check_b3ba3e7c2f82_3 : Rule := ⟨"高速公路管理", none, .principle, "集中统一、安全高效、生态环保、以人为本、便民利民的原则",
    "集中统一、安全高效、生态环保、以人为本、便民利民的原则", [], none⟩
theorem rule_b3ba3e7c2f82_3 (e : Evidence) :
    review check_b3ba3e7c2f82_3 e = .unmet ↔ gap check_b3ba3e7c2f82_3 e :=
  gap_iff check_b3ba3e7c2f82_3 e
example : tests check_b3ba3e7c2f82_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

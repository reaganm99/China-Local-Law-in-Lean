import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第十七条（节选）　修复、复制、拓印炳灵寺石窟文物应当按照相关规定报批。
遵照依据核对
-/
def check_7e3216d586dd_17 : Rule := ⟨"修复、复制、拓印炳灵寺石窟文物", .source, "按照", "相关规定", "报批"⟩
theorem rule_7e3216d586dd_17 (e : Evidence) :
    review check_7e3216d586dd_17 e = .met ↔ fulfilled check_7e3216d586dd_17 e :=
  met_iff check_7e3216d586dd_17 e
example : tests check_7e3216d586dd_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第三十九条（节选）　县级以上人民政府应当采取措施支持中医药典籍研究利用，
明示途径核对
-/
def check_67c369af68a3_39 : Rule := ⟨"县级以上人民政府", .means, "采取", "措施", "支持中医药典籍研究利用"⟩
theorem rule_67c369af68a3_39 (e : Evidence) :
    review check_67c369af68a3_39 e = .met ↔ fulfilled check_67c369af68a3_39 e :=
  met_iff check_67c369af68a3_39 e
example : tests check_67c369af68a3_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第九条（节选）　乡村振兴规划应当与国土空间、环境保护、水资源、防灾减灾等规划相衔接，
衔接关系核对
-/
def check_27fb002d2d23_9 : Rule := ⟨"乡村振兴规划", .relation, "与", "国土空间、环境保护、水资源、防灾减灾等规划", "相衔接"⟩
theorem rule_27fb002d2d23_9 (e : Evidence) :
    review check_27fb002d2d23_9 e = .met ↔ fulfilled check_27fb002d2d23_9 e :=
  met_iff check_27fb002d2d23_9 e
example : tests check_27fb002d2d23_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三十三条（节选）　电力用户分布式、自备、储能等电源应当按照国家规定和行业规程进行使用、管理和报废。
遵照依据核对
-/
def check_ceb74e470c72_33 : Rule := ⟨"电力用户分布式、自备、储能等电源", .source, "按照", "国家规定和行业规程", "进行使用、管理和报废"⟩
theorem rule_ceb74e470c72_33 (e : Evidence) :
    review check_ceb74e470c72_33 e = .met ↔ fulfilled check_ceb74e470c72_33 e :=
  met_iff check_ceb74e470c72_33 e
example : tests check_ceb74e470c72_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第二十九条（节选）　政府设立的公共图书馆应当通过流动图书车、流动借阅点、自助终端等方式，为社会公众提供便捷服务，
明示途径核对
-/
def check_096982c4a34c_29 : Rule := ⟨"政府设立的公共图书馆", .means, "通过", "流动图书车、流动借阅点、自助终端等方式", "为社会公众提供便捷服务"⟩
theorem rule_096982c4a34c_29 (e : Evidence) :
    review check_096982c4a34c_29 e = .met ↔ fulfilled check_096982c4a34c_29 e :=
  met_iff check_096982c4a34c_29 e
example : tests check_096982c4a34c_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第十六条（节选）　新建、改建、扩建居民住宅区、移民搬迁安置点等，应当按照国家和本省有关规定、标准，规划和建设配套的公共文化设施。
遵照依据核对
-/
def check_099eb5788a1e_16 : Rule := ⟨"新建、改建、扩建居民住宅区、移民搬迁安置点等，", .source, "按照", "国家和本省有关规定、标准", "规划和建设配套的公共文化设施"⟩
theorem rule_099eb5788a1e_16 (e : Evidence) :
    review check_099eb5788a1e_16 e = .met ↔ fulfilled check_099eb5788a1e_16 e :=
  met_iff check_099eb5788a1e_16 e
example : tests check_099eb5788a1e_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第三条（节选）　养老服务事业发展应当与经济社会发展水平相适应，
适应关系核对
-/
def check_cc23b9ca1c1b_3 : Rule := ⟨"养老服务事业发展", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_cc23b9ca1c1b_3 (e : Evidence) :
    review check_cc23b9ca1c1b_3 e = .met ↔ fulfilled check_cc23b9ca1c1b_3 e :=
  met_iff check_cc23b9ca1c1b_3 e
example : tests check_cc23b9ca1c1b_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第二十四条（节选）　农村集体经济组织对其出资的市场主体依法享有财产收益和相应的经营管理权利，应当通过制定、参与制定该市场主体章程的方式，建立权责明确的内部监督管理和风险控制制度，
明示途径核对
-/
def check_2af2d57af4c8_24 : Rule := ⟨"农村集体经济组织对其出资的市场主体依法享有财产收益和相应的经营管理权利，", .means, "通过", "制定、参与制定该市场主体章程的方式", "建立权责明确的内部监督管理和风险控制制度"⟩
theorem rule_2af2d57af4c8_24 (e : Evidence) :
    review check_2af2d57af4c8_24 e = .met ↔ fulfilled check_2af2d57af4c8_24 e :=
  met_iff check_2af2d57af4c8_24 e
example : tests check_2af2d57af4c8_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第二十五条（节选）　农民教育培训机构承担政府教育培训任务的，应当根据承担的任务，制定具体教育培训计划，
遵照依据核对
-/
def check_5eb2087f7e16_25 : Rule := ⟨"农民教育培训机构承担政府教育培训任务的，", .source, "根据", "承担的任务", "制定具体教育培训计划"⟩
theorem rule_5eb2087f7e16_25 (e : Evidence) :
    review check_5eb2087f7e16_25 e = .met ↔ fulfilled check_5eb2087f7e16_25 e :=
  met_iff check_5eb2087f7e16_25 e
example : tests check_5eb2087f7e16_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十五条（节选）　使用空调器、冷却塔、水泵、油烟净化器、风机、发电机、变压器、锅炉、装卸设备等可能产生社会生活噪声污染的设备、设施的企业事业单位和其他经营管理者等，应当采取优化布局、集中排放等措施，防止、减轻噪声污染。
明示途径核对
-/
def check_cf53ef22d39b_15 : Rule := ⟨"使用空调器、冷却塔、水泵、油烟净化器、风机、发电机、变压器、锅炉、装卸设备等可能产生社会生活噪声污染的设备、设施的企业事业单位和其他经营管理者等，", .means, "采取", "优化布局、集中排放等措施", "防止、减轻噪声污染"⟩
theorem rule_cf53ef22d39b_15 (e : Evidence) :
    review check_cf53ef22d39b_15 e = .met ↔ fulfilled check_cf53ef22d39b_15 e :=
  met_iff check_cf53ef22d39b_15 e
example : tests check_cf53ef22d39b_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十七条（节选）　对已竣工交付使用的住宅楼、商铺、办公楼等建筑物进行室内装修活动，应当采取有效措施，防止、减轻噪声污染。
明示途径核对
-/
def check_cf53ef22d39b_17 : Rule := ⟨"对已竣工交付使用的住宅楼、商铺、办公楼等建筑物进行室内装修活动，", .means, "采取", "有效措施", "防止、减轻噪声污染"⟩
theorem rule_cf53ef22d39b_17 (e : Evidence) :
    review check_cf53ef22d39b_17 e = .met ↔ fulfilled check_cf53ef22d39b_17 e :=
  met_iff check_cf53ef22d39b_17 e
example : tests check_cf53ef22d39b_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十九条（节选）　物业服务人从事树木草坪修剪、设施维护维修，应当采取降低噪声、调整作业时间等有效措施，防止干扰居民生活。
明示途径核对
-/
def check_cf53ef22d39b_19 : Rule := ⟨"物业服务人从事树木草坪修剪、设施维护维修，", .means, "采取", "降低噪声、调整作业时间等有效措施", "防止干扰居民生活"⟩
theorem rule_cf53ef22d39b_19 (e : Evidence) :
    review check_cf53ef22d39b_19 e = .met ↔ fulfilled check_cf53ef22d39b_19 e :=
  met_iff check_cf53ef22d39b_19 e
example : tests check_cf53ef22d39b_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第五十八条（节选）　有关人民政府、负有安全生产监督管理职责的部门及其工作人员应当根据安全生产的监督管理岗位职责，对照责任、权力、监管和任务清单以及监督检查计划，
遵照依据核对
-/
def check_2c9bd9d35166_58 : Rule := ⟨"有关人民政府、负有安全生产监督管理职责的部门及其工作人员", .source, "根据", "安全生产的监督管理岗位职责", "对照责任、权力、监管和任务清单以及监督检查计划"⟩
theorem rule_2c9bd9d35166_58 (e : Evidence) :
    review check_2c9bd9d35166_58 e = .met ↔ fulfilled check_2c9bd9d35166_58 e :=
  met_iff check_2c9bd9d35166_58 e
example : tests check_2c9bd9d35166_58 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第六十六条（节选）　生产安全事故发生单位应当按照人民政府的事故调查处理意见，对本单位负有事故责任的人员进行处理，
遵照依据核对
-/
def check_2c9bd9d35166_66 : Rule := ⟨"生产安全事故发生单位", .source, "按照", "人民政府的事故调查处理意见", "对本单位负有事故责任的人员进行处理"⟩
theorem rule_2c9bd9d35166_66 (e : Evidence) :
    review check_2c9bd9d35166_66 e = .met ↔ fulfilled check_2c9bd9d35166_66 e :=
  met_iff check_2c9bd9d35166_66 e
example : tests check_2c9bd9d35166_66 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第四十一条（节选）　以宗教活动场所为主要游览内容的景区的规划建设，应当与宗教活动场所的风格、环境相协调。
协调关系核对
-/
def check_4bc68c1b298e_41 : Rule := ⟨"以宗教活动场所为主要游览内容的景区的规划建设，", .relation, "与", "宗教活动场所的风格、环境", "相协调"⟩
theorem rule_4bc68c1b298e_41 (e : Evidence) :
    review check_4bc68c1b298e_41 e = .met ↔ fulfilled check_4bc68c1b298e_41 e :=
  met_iff check_4bc68c1b298e_41 e
example : tests check_4bc68c1b298e_41 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第三十八条（节选）　县级以上人民政府体育行政部门和其他有关部门，应当按照各自职责，对经营高危险性体育项目的市场主体实施日常监督检查，
遵照依据核对
-/
def check_a6347e270ec6_38 : Rule := ⟨"县级以上人民政府体育行政部门和其他有关部门，", .source, "按照", "各自职责", "对经营高危险性体育项目的市场主体实施日常监督检查"⟩
theorem rule_a6347e270ec6_38 (e : Evidence) :
    review check_a6347e270ec6_38 e = .met ↔ fulfilled check_a6347e270ec6_38 e :=
  met_iff check_a6347e270ec6_38 e
example : tests check_a6347e270ec6_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第四十一条（节选）　县级以上人民代表大会常务委员会和乡、民族乡、镇人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_261e897a005c_41 : Rule := ⟨"县级以上人民代表大会常务委员会和乡、民族乡、镇人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_261e897a005c_41 (e : Evidence) :
    review check_261e897a005c_41 e = .met ↔ fulfilled check_261e897a005c_41 e :=
  met_iff check_261e897a005c_41 e
example : tests check_261e897a005c_41 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第二十八条（节选）　国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的，县级以上人民政府应当按照本级人民代表大会常务委员会规定的时间，将调整方案提请本级人民代表大会常务委员会审查和批准。
遵照依据核对
-/
def check_e774851a4655_28 : Rule := ⟨"国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的，县级以上人民政府", .source, "按照", "本级人民代表大会常务委员会规定的时间", "将调整方案提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_e774851a4655_28 (e : Evidence) :
    review check_e774851a4655_28 e = .met ↔ fulfilled check_e774851a4655_28 e :=
  met_iff check_e774851a4655_28 e
example : tests check_e774851a4655_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三十八条（节选）　工会应当根据经费独立原则，建立预算、决算和经费审查监督制度。
遵照依据核对
-/
def check_78619d819541_38 : Rule := ⟨"工会", .source, "根据", "经费独立原则", "建立预算、决算和经费审查监督制度"⟩
theorem rule_78619d819541_38 (e : Evidence) :
    review check_78619d819541_38 e = .met ↔ fulfilled check_78619d819541_38 e :=
  met_iff check_78619d819541_38 e
example : tests check_78619d819541_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第四十七条（节选）　用水单位应当按规定安装计量水表；
遵照依据核对
-/
def check_0c3c655e3f95_47 : Rule := ⟨"用水单位", .source, "按", "规定", "安装计量水表"⟩
theorem rule_0c3c655e3f95_47 (e : Evidence) :
    review check_0c3c655e3f95_47 e = .met ↔ fulfilled check_0c3c655e3f95_47 e :=
  met_iff check_0c3c655e3f95_47 e
example : tests check_0c3c655e3f95_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第七条（节选）　从事矿山建设工程设计和施工的单位应当依照法律、行政法规的规定，取得资质等级证书。
遵照依据核对
-/
def check_921601252106_7 : Rule := ⟨"从事矿山建设工程设计和施工的单位", .source, "依照", "法律、行政法规的规定", "取得资质等级证书"⟩
theorem rule_921601252106_7 (e : Evidence) :
    review check_921601252106_7 e = .met ↔ fulfilled check_921601252106_7 e :=
  met_iff check_921601252106_7 e
example : tests check_921601252106_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第三十三条（节选）　突发事件发生后，负责组织处置突发事件的人民政府应当根据突发事件的性质、特点，立即依法采取相应措施，
遵照依据核对
-/
def check_3d2631f4608e_33 : Rule := ⟨"突发事件发生后，负责组织处置突发事件的人民政府", .source, "根据", "突发事件的性质、特点", "立即依法采取相应措施"⟩
theorem rule_3d2631f4608e_33 (e : Evidence) :
    review check_3d2631f4608e_33 e = .met ↔ fulfilled check_3d2631f4608e_33 e :=
  met_iff check_3d2631f4608e_33 e
example : tests check_3d2631f4608e_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十条（节选）　对村镇、农田、公路、铁路的周边和沿线沙害应当采取有效措施进行治理。
明示途径核对
-/
def check_1355fee6d584_10 : Rule := ⟨"对村镇、农田、公路、铁路的周边和沿线沙害", .means, "采取", "有效措施", "进行治理"⟩
theorem rule_1355fee6d584_10 (e : Evidence) :
    review check_1355fee6d584_10 e = .met ↔ fulfilled check_1355fee6d584_10 e :=
  met_iff check_1355fee6d584_10 e
example : tests check_1355fee6d584_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第十一条（节选）　各级人民政府应当按照防洪规划和防御洪水方案建立并完善防洪体系和水文、气象、通信、预警以及洪涝灾害监测系统，
遵照依据核对
-/
def check_1f2c3ed51a00_11 : Rule := ⟨"各级人民政府", .source, "按照", "防洪规划和防御洪水方案", "建立并完善防洪体系和水文、气象、通信、预警以及洪涝灾害监测系统"⟩
theorem rule_1f2c3ed51a00_11 (e : Evidence) :
    review check_1f2c3ed51a00_11 e = .met ↔ fulfilled check_1f2c3ed51a00_11 e :=
  met_iff check_1f2c3ed51a00_11 e
example : tests check_1f2c3ed51a00_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第三条（节选）　公民依法行使集会、游行、示威的权利，各级人民政府应当依照集会游行示威法和本办法予以保障。
遵照依据核对
-/
def check_2076942d25df_3 : Rule := ⟨"公民依法行使集会、游行、示威的权利，各级人民政府", .source, "依照", "集会游行示威法和本办法", "予以保障"⟩
theorem rule_2076942d25df_3 (e : Evidence) :
    review check_2076942d25df_3 e = .met ↔ fulfilled check_2076942d25df_3 e :=
  met_iff check_2076942d25df_3 e
example : tests check_2076942d25df_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第二十四条（节选）　招标代理、造价咨询、项目代建等中介服务的取费应当按照国家和省相关规定执行，
遵照依据核对
-/
def check_29f5b95a65f5_24 : Rule := ⟨"招标代理、造价咨询、项目代建等中介服务的取费", .source, "按照", "国家和省相关规定", "执行"⟩
theorem rule_29f5b95a65f5_24 (e : Evidence) :
    review check_29f5b95a65f5_24 e = .met ↔ fulfilled check_29f5b95a65f5_24 e :=
  met_iff check_29f5b95a65f5_24 e
example : tests check_29f5b95a65f5_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第三十五条（节选）　发包单位和承包单位应当按照合同约定进行施工过程结算及竣工结算，
遵照依据核对
-/
def check_29f5b95a65f5_35 : Rule := ⟨"发包单位和承包单位", .source, "按照", "合同约定", "进行施工过程结算及竣工结算"⟩
theorem rule_29f5b95a65f5_35 (e : Evidence) :
    review check_29f5b95a65f5_35 e = .met ↔ fulfilled check_29f5b95a65f5_35 e :=
  met_iff check_29f5b95a65f5_35 e
example : tests check_29f5b95a65f5_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二十五条（节选）　设计单位应当根据勘察成果文件进行建设工程设计。
遵照依据核对
-/
def check_87475d177329_25 : Rule := ⟨"设计单位", .source, "根据", "勘察成果文件", "进行建设工程设计"⟩
theorem rule_87475d177329_25 (e : Evidence) :
    review check_87475d177329_25 e = .met ↔ fulfilled check_87475d177329_25 e :=
  met_iff check_87475d177329_25 e
example : tests check_87475d177329_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第十四条（节选）　施工图预算书应当根据施工图、施工方案、计价依据编制，
遵照依据核对
-/
def check_e2086a87a87f_14 : Rule := ⟨"施工图预算书", .source, "根据", "施工图、施工方案、计价依据", "编制"⟩
theorem rule_e2086a87a87f_14 (e : Evidence) :
    review check_e2086a87a87f_14 e = .met ↔ fulfilled check_e2086a87a87f_14 e :=
  met_iff check_e2086a87a87f_14 e
example : tests check_e2086a87a87f_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第十六条（节选）　实行工程量清单计价的建设工程项目招标人，应当按照国家和本省有关规定，将工程量清单作为招标文件的组成部分提供给投标人。
遵照依据核对
-/
def check_e2086a87a87f_16 : Rule := ⟨"实行工程量清单计价的建设工程项目招标人，", .source, "按照", "国家和本省有关规定", "将工程量清单作为招标文件的组成部分提供给投标人"⟩
theorem rule_e2086a87a87f_16 (e : Evidence) :
    review check_e2086a87a87f_16 e = .met ↔ fulfilled check_e2086a87a87f_16 e :=
  met_iff check_e2086a87a87f_16 e
example : tests check_e2086a87a87f_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三十五条（节选）　旅游服务合同的订立、履行、解除以及纠纷处理等应当依照法律、行政法规的规定执行。
遵照依据核对
-/
def check_00a1e21648f1_35 : Rule := ⟨"旅游服务合同的订立、履行、解除以及纠纷处理等", .source, "依照", "法律、行政法规的规定", "执行"⟩
theorem rule_00a1e21648f1_35 (e : Evidence) :
    review check_00a1e21648f1_35 e = .met ↔ fulfilled check_00a1e21648f1_35 e :=
  met_iff check_00a1e21648f1_35 e
example : tests check_00a1e21648f1_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第四十条（节选）　利用城乡居民自有住宅开办接待旅游者住宿的民宿,应当依照有关法律、行政法规，取得营业执照、特种行业许可证、消防安全许可证、公共场所卫生许可证等相关有效证照。
遵照依据核对
-/
def check_00a1e21648f1_40 : Rule := ⟨"利用城乡居民自有住宅开办接待旅游者住宿的民宿,", .source, "依照", "有关法律、行政法规", "取得营业执照、特种行业许可证、消防安全许可证、公共场所卫生许可证等相关有效证照"⟩
theorem rule_00a1e21648f1_40 (e : Evidence) :
    review check_00a1e21648f1_40 e = .met ↔ fulfilled check_00a1e21648f1_40 e :=
  met_iff check_00a1e21648f1_40 e
example : tests check_00a1e21648f1_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第五十六条（节选）　旅行社、饭店、餐馆、车船公司、景区（点）、经营旅游商品的商店等旅游经营者及旅游从业人员应当按照国家标准、行业标准、地方标准进行服务和管理。
遵照依据核对
-/
def check_00a1e21648f1_56 : Rule := ⟨"旅行社、饭店、餐馆、车船公司、景区（点）、经营旅游商品的商店等旅游经营者及旅游从业人员", .source, "按照", "国家标准、行业标准、地方标准", "进行服务和管理"⟩
theorem rule_00a1e21648f1_56 (e : Evidence) :
    review check_00a1e21648f1_56 e = .met ↔ fulfilled check_00a1e21648f1_56 e :=
  met_iff check_00a1e21648f1_56 e
example : tests check_00a1e21648f1_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第十条（节选）　气象设施因不可抗力遭受破坏时，当地人民政府应当采取紧急措施，组织力量修复，
明示途径核对
-/
def check_5b1655f14cd9_10 : Rule := ⟨"气象设施因不可抗力遭受破坏时，当地人民政府", .means, "采取", "紧急措施", "组织力量修复"⟩
theorem rule_5b1655f14cd9_10 (e : Evidence) :
    review check_5b1655f14cd9_10 e = .met ↔ fulfilled check_5b1655f14cd9_10 e :=
  met_iff check_5b1655f14cd9_10 e
example : tests check_5b1655f14cd9_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第三十七条（节选）　省人民政府水行政主管部门应当根据水土保持监测情况，定期对本行政区域内水土流失的类型、面积、强度、分布、变化趋势、造成的危害以及防治情况等进行公告；
遵照依据核对
-/
def check_bf5fd5d5fa35_37 : Rule := ⟨"省人民政府水行政主管部门", .source, "根据", "水土保持监测情况", "定期对本行政区域内水土流失的类型、面积、强度、分布、变化趋势、造成的危害以及防治情况等进行公告"⟩
theorem rule_bf5fd5d5fa35_37 (e : Evidence) :
    review check_bf5fd5d5fa35_37 e = .met ↔ fulfilled check_bf5fd5d5fa35_37 e :=
  met_iff check_bf5fd5d5fa35_37 e
example : tests check_bf5fd5d5fa35_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第十八条（节选）　电信业务经营者新建、改建、扩建电信设施，应当与当地城乡风貌、建筑风格、自然环境相协调，
协调关系核对
-/
def check_2b94c47f8c63_18 : Rule := ⟨"电信业务经营者新建、改建、扩建电信设施，", .relation, "与", "当地城乡风貌、建筑风格、自然环境", "相协调"⟩
theorem rule_2b94c47f8c63_18 (e : Evidence) :
    review check_2b94c47f8c63_18 e = .met ↔ fulfilled check_2b94c47f8c63_18 e :=
  met_iff check_2b94c47f8c63_18 e
example : tests check_2b94c47f8c63_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十六条（节选）　电网建设项目应当按照设计方案、规划选址、环境影响评价和水土保持方案等批准文件实施。
遵照依据核对
-/
def check_24a561237054_16 : Rule := ⟨"电网建设项目", .source, "按照", "设计方案、规划选址、环境影响评价和水土保持方案等批准文件", "实施"⟩
theorem rule_24a561237054_16 (e : Evidence) :
    review check_24a561237054_16 e = .met ↔ fulfilled check_24a561237054_16 e :=
  met_iff check_24a561237054_16 e
example : tests check_24a561237054_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第五条（节选）　省人民政府水行政主管部门和流域内各级人民政府应当依照各自职责，互相配合，
遵照依据核对
-/
def check_ae6cbba6408a_5 : Rule := ⟨"省人民政府水行政主管部门和流域内各级人民政府", .source, "依照", "各自职责", "互相配合"⟩
theorem rule_ae6cbba6408a_5 (e : Evidence) :
    review check_ae6cbba6408a_5 e = .met ↔ fulfilled check_ae6cbba6408a_5 e :=
  met_iff check_ae6cbba6408a_5 e
example : tests check_ae6cbba6408a_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十一条（节选）　守信激励措施应当与信用主体守信行为、社会贡献程度相适应。
适应关系核对
-/
def check_8569de9331d4_31 : Rule := ⟨"守信激励措施", .relation, "与", "信用主体守信行为、社会贡献程度", "相适应"⟩
theorem rule_8569de9331d4_31 (e : Evidence) :
    review check_8569de9331d4_31 e = .met ↔ fulfilled check_8569de9331d4_31 e :=
  met_iff check_8569de9331d4_31 e
example : tests check_8569de9331d4_31 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第六十二条（节选）　广播、电视、报刊、互联网等媒体应当通过新闻报道、专题专栏、公益广告等形式，普及社会信用知识，
明示途径核对
-/
def check_8569de9331d4_62 : Rule := ⟨"广播、电视、报刊、互联网等媒体", .means, "通过", "新闻报道、专题专栏、公益广告等形式", "普及社会信用知识"⟩
theorem rule_8569de9331d4_62 (e : Evidence) :
    review check_8569de9331d4_62 e = .met ↔ fulfilled check_8569de9331d4_62 e :=
  met_iff check_8569de9331d4_62 e
example : tests check_8569de9331d4_62 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第十二条（节选）　对获得最低生活保障后生活仍有困难的老年人、未成年人、重度残疾人和重病患者，县级以上人民政府应当采取多种措施保障其基本生活。
明示途径核对
-/
def check_341d47226214_12 : Rule := ⟨"对获得最低生活保障后生活仍有困难的老年人、未成年人、重度残疾人和重病患者，县级以上人民政府", .means, "采取", "多种措施", "保障其基本生活"⟩
theorem rule_341d47226214_12 (e : Evidence) :
    review check_341d47226214_12 e = .met ↔ fulfilled check_341d47226214_12 e :=
  met_iff check_341d47226214_12 e
example : tests check_341d47226214_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十三条（节选）　最低生活保障家庭中法定劳动年龄内有劳动能力的成员均处于失业状态的，县级以上人民政府应当采取有针对性的措施，确保该家庭至少有一人就业。
明示途径核对
-/
def check_341d47226214_43 : Rule := ⟨"最低生活保障家庭中法定劳动年龄内有劳动能力的成员均处于失业状态的，县级以上人民政府", .means, "采取", "有针对性的措施", "确保该家庭至少有一人就业"⟩
theorem rule_341d47226214_43 (e : Evidence) :
    review check_341d47226214_43 e = .met ↔ fulfilled check_341d47226214_43 e :=
  met_iff check_341d47226214_43 e
example : tests check_341d47226214_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第十一条（节选）　国家机关、社会团体、企业事业单位以及其他组织，应当结合各自职责，对本单位人员开展禁毒宣传教育。
结合情形核对
-/
def check_1856cfe5cbc9_11 : Rule := ⟨"国家机关、社会团体、企业事业单位以及其他组织，", .circumstance, "结合", "各自职责", "对本单位人员开展禁毒宣传教育"⟩
theorem rule_1856cfe5cbc9_11 (e : Evidence) :
    review check_1856cfe5cbc9_11 e = .met ↔ fulfilled check_1856cfe5cbc9_11 e :=
  met_iff check_1856cfe5cbc9_11 e
example : tests check_1856cfe5cbc9_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十二条（节选）　自然保护区、旅游景点、公园、商场、机场、车站、影剧院、体育场馆等公共场所的经营管理单位，应当采用科普橱窗、科普画廊、科普宣传手册、公共宣传栏、多媒体等方式，开展经常性的科普宣传活动。
明示途径核对
-/
def check_2745e50a0608_22 : Rule := ⟨"自然保护区、旅游景点、公园、商场、机场、车站、影剧院、体育场馆等公共场所的经营管理单位，", .means, "采用", "科普橱窗、科普画廊、科普宣传手册、公共宣传栏、多媒体等方式", "开展经常性的科普宣传活动"⟩
theorem rule_2745e50a0608_22 (e : Evidence) :
    review check_2745e50a0608_22 e = .met ↔ fulfilled check_2745e50a0608_22 e :=
  met_iff check_2745e50a0608_22 e
example : tests check_2745e50a0608_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第三十条（节选）　承担政府财政支持的重点科学技术研究项目的单位，应当根据项目特点开展相关科普宣传，
遵照依据核对
-/
def check_2745e50a0608_30 : Rule := ⟨"承担政府财政支持的重点科学技术研究项目的单位，", .source, "根据", "项目特点", "开展相关科普宣传"⟩
theorem rule_2745e50a0608_30 (e : Evidence) :
    review check_2745e50a0608_30 e = .met ↔ fulfilled check_2745e50a0608_30 e :=
  met_iff check_2745e50a0608_30 e
example : tests check_2745e50a0608_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第三十六条（节选）　报刊、广播、电视、互联网等媒体应当通过新闻报道、开设专栏、发布公益广告等方式宣传红色资源，
明示途径核对
-/
def check_746700117999_36 : Rule := ⟨"报刊、广播、电视、互联网等媒体", .means, "通过", "新闻报道、开设专栏、发布公益广告等方式", "宣传红色资源"⟩
theorem rule_746700117999_36 (e : Evidence) :
    review check_746700117999_36 e = .met ↔ fulfilled check_746700117999_36 e :=
  met_iff check_746700117999_36 e
example : tests check_746700117999_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第十二条（节选）　地方统计调查项目应当与国家统计调查项目、部门统计调查项目相衔接，
衔接关系核对
-/
def check_2072d20e77dd_12 : Rule := ⟨"地方统计调查项目", .relation, "与", "国家统计调查项目、部门统计调查项目", "相衔接"⟩
theorem rule_2072d20e77dd_12 (e : Evidence) :
    review check_2072d20e77dd_12 e = .met ↔ fulfilled check_2072d20e77dd_12 e :=
  met_iff check_2072d20e77dd_12 e
example : tests check_2072d20e77dd_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第十七条（节选）　女职工代表、少数民族职工代表在职工代表中的比例应当与本单位女职工、少数民族职工人数在全体职工人数中所占比例相适应。
适应关系核对
-/
def check_90463e8bf2b2_17 : Rule := ⟨"女职工代表、少数民族职工代表在职工代表中的比例", .relation, "与", "本单位女职工、少数民族职工人数在全体职工人数中所占比例", "相适应"⟩
theorem rule_90463e8bf2b2_17 (e : Evidence) :
    review check_90463e8bf2b2_17 e = .met ↔ fulfilled check_90463e8bf2b2_17 e :=
  met_iff check_90463e8bf2b2_17 e
example : tests check_90463e8bf2b2_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第十七条（节选）　用水单位的用水计划应当根据用水定额、本行政区域年度用水计划制定。
遵照依据核对
-/
def check_6a8723e49c97_17 : Rule := ⟨"用水单位的用水计划", .source, "根据", "用水定额、本行政区域年度用水计划", "制定"⟩
theorem rule_6a8723e49c97_17 (e : Evidence) :
    review check_6a8723e49c97_17 e = .met ↔ fulfilled check_6a8723e49c97_17 e :=
  met_iff check_6a8723e49c97_17 e
example : tests check_6a8723e49c97_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第三十六条（节选）　水源涵养、防沙治沙、国土绿化等生态用水应当根据当地水资源情况，因地制宜、合理分配。
遵照依据核对
-/
def check_6a8723e49c97_36 : Rule := ⟨"水源涵养、防沙治沙、国土绿化等生态用水", .source, "根据", "当地水资源情况", "因地制宜、合理分配"⟩
theorem rule_6a8723e49c97_36 (e : Evidence) :
    review check_6a8723e49c97_36 e = .met ↔ fulfilled check_6a8723e49c97_36 e :=
  met_iff check_6a8723e49c97_36 e
example : tests check_6a8723e49c97_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第十条（节选）　草原调查应当按照国家有关规定进行。
遵照依据核对
-/
def check_5b8b8f54d7cc_10 : Rule := ⟨"草原调查", .source, "按照", "国家有关规定", "进行"⟩
theorem rule_5b8b8f54d7cc_10 (e : Evidence) :
    review check_5b8b8f54d7cc_10 e = .met ↔ fulfilled check_5b8b8f54d7cc_10 e :=
  met_iff check_5b8b8f54d7cc_10 e
example : tests check_5b8b8f54d7cc_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第十九条（节选）　行政执法监督应当采取普遍检查与重点检查、日常检查与专项检查相结合的方式进行。
明示途径核对
-/
def check_36cd3de60d74_19 : Rule := ⟨"行政执法监督", .means, "采取", "普遍检查与重点检查、日常检查与专项检查相结合的方式", "进行"⟩
theorem rule_36cd3de60d74_19 (e : Evidence) :
    review check_36cd3de60d74_19 e = .met ↔ fulfilled check_36cd3de60d74_19 e :=
  met_iff check_36cd3de60d74_19 e
example : tests check_36cd3de60d74_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第七条（节选）　省人民政府和边境所在地市、县人民政府以及有关部门应当采取有效措施，鼓励和支持边民在边境生产生活，
明示途径核对
-/
def check_1ee18854a5aa_7 : Rule := ⟨"省人民政府和边境所在地市、县人民政府以及有关部门", .means, "采取", "有效措施", "鼓励和支持边民在边境生产生活"⟩
theorem rule_1ee18854a5aa_7 (e : Evidence) :
    review check_1ee18854a5aa_7 e = .met ↔ fulfilled check_1ee18854a5aa_7 e :=
  met_iff check_1ee18854a5aa_7 e
example : tests check_1ee18854a5aa_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第七条（节选）　省、市（州）邮政管理部门和各级邮政管理服务机构应当按照全省统一邮政业发展规划开展相关工作。
遵照依据核对
-/
def check_8bdce6e75612_7 : Rule := ⟨"省、市（州）邮政管理部门和各级邮政管理服务机构", .source, "按照", "全省统一邮政业发展规划", "开展相关工作"⟩
theorem rule_8bdce6e75612_7 (e : Evidence) :
    review check_8bdce6e75612_7 e = .met ↔ fulfilled check_8bdce6e75612_7 e :=
  met_iff check_8bdce6e75612_7 e
example : tests check_8bdce6e75612_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第九条（节选）　邮政设施应当按照国家规定的标准设置。
遵照依据核对
-/
def check_8bdce6e75612_9 : Rule := ⟨"邮政设施", .source, "按照", "国家规定的标准", "设置"⟩
theorem rule_8bdce6e75612_9 (e : Evidence) :
    review check_8bdce6e75612_9 e = .met ↔ fulfilled check_8bdce6e75612_9 e :=
  met_iff check_8bdce6e75612_9 e
example : tests check_8bdce6e75612_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第十二条（节选）　编制风景名胜区总体规划应当与国民经济和社会发展规划、城乡建设规划、土地利用规划、自然保护区规划、旅游发展规划等相衔接，
衔接关系核对
-/
def check_32153ea0e1b6_12 : Rule := ⟨"编制风景名胜区总体规划", .relation, "与", "国民经济和社会发展规划、城乡建设规划、土地利用规划、自然保护区规划、旅游发展规划等", "相衔接"⟩
theorem rule_32153ea0e1b6_12 (e : Evidence) :
    review check_32153ea0e1b6_12 e = .met ↔ fulfilled check_32153ea0e1b6_12 e :=
  met_iff check_32153ea0e1b6_12 e
example : tests check_32153ea0e1b6_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第二十七条（节选）　风景名胜区内的建设活动应当按照风景名胜区规划进行，
遵照依据核对
-/
def check_32153ea0e1b6_27 : Rule := ⟨"风景名胜区内的建设活动", .source, "按照", "风景名胜区规划", "进行"⟩
theorem rule_32153ea0e1b6_27 (e : Evidence) :
    review check_32153ea0e1b6_27 e = .met ↔ fulfilled check_32153ea0e1b6_27 e :=
  met_iff check_32153ea0e1b6_27 e
example : tests check_32153ea0e1b6_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第二十三条（节选）　管委会应当根据风景名胜区规划的要求，科学合理的设置固体废物堆集点，
遵照依据核对
-/
def check_d24f97614274_23 : Rule := ⟨"管委会", .source, "根据", "风景名胜区规划的要求", "科学合理的设置固体废物堆集点"⟩
theorem rule_d24f97614274_23 (e : Evidence) :
    review check_d24f97614274_23 e = .met ↔ fulfilled check_d24f97614274_23 e :=
  met_iff check_d24f97614274_23 e
example : tests check_d24f97614274_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

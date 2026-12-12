import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第二条（节选）　凡在承德避暑山庄及周围寺庙保护范围和建设控制地带内从事保护管理、生产经营、开发建设、旅游、考察、宗教、文化等活动的组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_110a8015eabd_2 : Rule := ⟨"凡在承德避暑山庄及周围寺庙保护范围和建设控制地带内从事保护管理、生产经营、开发建设、旅游、考察、宗教、文化等活动的组织和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_110a8015eabd_2 (e : Evidence) :
    review check_110a8015eabd_2 e = .unmet ↔ gap check_110a8015eabd_2 e :=
  gap_iff check_110a8015eabd_2 e
example : tests check_110a8015eabd_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第三条（节选）　防治船舶大气污染应当坚持预防为主、防治结合、综合治理和损害担责的原则。
原则适用核对
-/
def check_af2fb4a244c4_3 : Rule := ⟨"防治船舶大气污染", none, .principle, "预防为主、防治结合、综合治理和损害担责的原则",
    "预防为主、防治结合、综合治理和损害担责的原则", [], none⟩
theorem rule_af2fb4a244c4_3 (e : Evidence) :
    review check_af2fb4a244c4_3 e = .unmet ↔ gap check_af2fb4a244c4_3 e :=
  gap_iff check_af2fb4a244c4_3 e
example : tests check_af2fb4a244c4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第二条（节选）　在本省行政区域内使用、印制商品条码的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_a64179e8574b_2 : Rule := ⟨"在本省行政区域内使用、印制商品条码的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a64179e8574b_2 (e : Evidence) :
    review check_a64179e8574b_2 e = .unmet ↔ gap check_a64179e8574b_2 e :=
  gap_iff check_a64179e8574b_2 e
example : tests check_a64179e8574b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第五条（节选）　凡本省行政区域内的国家机关、政党、社会团体、企业事业单位、城乡基层自治组织、学校和公民都应当遵守本条例。
遵守执行核对
-/
def check_a614a187900b_5 : Rule := ⟨"凡本省行政区域内的国家机关、政党、社会团体、企业事业单位、城乡基层自治组织、学校和公民都", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a614a187900b_5 (e : Evidence) :
    review check_a614a187900b_5 e = .unmet ↔ gap check_a614a187900b_5 e :=
  gap_iff check_a614a187900b_5 e
example : tests check_a614a187900b_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三条（节选）　土壤污染防治应当坚持预防为主、保护优先、分类管理、风险管控、损害担责、公众参与的原则。
原则适用核对
-/
def check_81c1a6dd6b79_3 : Rule := ⟨"土壤污染防治", none, .principle, "预防为主、保护优先、分类管理、风险管控、损害担责、公众参与的原则",
    "预防为主、保护优先、分类管理、风险管控、损害担责、公众参与的原则", [], none⟩
theorem rule_81c1a6dd6b79_3 (e : Evidence) :
    review check_81c1a6dd6b79_3 e = .unmet ↔ gap check_81c1a6dd6b79_3 e :=
  gap_iff check_81c1a6dd6b79_3 e
example : tests check_81c1a6dd6b79_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第二条（节选）　在本省行政区域内勘查、开采利用和保护地热资源，必须遵守本条例。
遵守执行核对
-/
def check_a3371e1abf57_2 : Rule := ⟨"在本省行政区域内勘查、开采利用和保护地热资源，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a3371e1abf57_2 (e : Evidence) :
    review check_a3371e1abf57_2 e = .unmet ↔ gap check_a3371e1abf57_2 e :=
  gap_iff check_a3371e1abf57_2 e
example : tests check_a3371e1abf57_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第三十六条（节选）　探矿权转让的受让人应当符合国家规定的探矿权申请人的条件。
符合要求核对
-/
def check_edd9a7f1d50c_36 : Rule := ⟨"探矿权转让的受让人", none, .matchRule, "国家规定的探矿权申请人的条件",
    "国家规定的探矿权申请人的条件", [], none⟩
theorem rule_edd9a7f1d50c_36 (e : Evidence) :
    review check_edd9a7f1d50c_36 e = .unmet ↔ gap check_edd9a7f1d50c_36 e :=
  gap_iff check_edd9a7f1d50c_36 e
example : tests check_edd9a7f1d50c_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第二条（节选）　在本省行政区域内从事地震安全性评价活动，应当遵守本条例。
遵守执行核对
-/
def check_55fbc00c655a_2 : Rule := ⟨"在本省行政区域内从事地震安全性评价活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_55fbc00c655a_2 (e : Evidence) :
    review check_55fbc00c655a_2 e = .unmet ↔ gap check_55fbc00c655a_2 e :=
  gap_iff check_55fbc00c655a_2 e
example : tests check_55fbc00c655a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第二条（节选）　在本省行政区域内制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_0713ee63705a_2 : Rule := ⟨"在本省行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0713ee63705a_2 (e : Evidence) :
    review check_0713ee63705a_2 e = .unmet ↔ gap check_0713ee63705a_2 e :=
  gap_iff check_0713ee63705a_2 e
example : tests check_0713ee63705a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第十条（节选）　城市市容和环境卫生责任人应当依照国家或者本省规定的城市容貌标准和城市环境卫生质量标准，做好责任区内的城市市容和环境卫生工作。
依规办理核对
-/
def check_204ded70c591_10 : Rule := ⟨"城市市容和环境卫生责任人", none, .applyRule, "国家或者本省规定的城市容貌标准和城市环境卫生质量标准",
    "国家或者本省规定的城市容貌标准和城市环境卫生质量标准", [], some "做好责任区内的城市市容和环境卫生工作"⟩
theorem rule_204ded70c591_10 (e : Evidence) :
    review check_204ded70c591_10 e = .unmet ↔ gap check_204ded70c591_10 e :=
  gap_iff check_204ded70c591_10 e
example : tests check_204ded70c591_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第二条（节选）　凡在本省行政区域内从事与农业技术推广工作有关的单位和个人，必须遵守本办法。
遵守执行核对
-/
def check_f2771b2e03d4_2 : Rule := ⟨"凡在本省行政区域内从事与农业技术推广工作有关的单位和个人，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_f2771b2e03d4_2 (e : Evidence) :
    review check_f2771b2e03d4_2 e = .unmet ↔ gap check_f2771b2e03d4_2 e :=
  gap_iff check_f2771b2e03d4_2 e
example : tests check_f2771b2e03d4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，应当遵守本办法。
遵守执行核对
-/
def check_cfdf99c13294_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、其他组织和公民，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_cfdf99c13294_2 (e : Evidence) :
    review check_cfdf99c13294_2 e = .unmet ↔ gap check_cfdf99c13294_2 e :=
  gap_iff check_cfdf99c13294_2 e
example : tests check_cfdf99c13294_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第二条（节选）　在本省行政区域内从事气象探测、预报、服务和气象灾害防御、人工影响天气、气候资源利用、气象科学技术研究等活动，应当遵守本办法。
遵守执行核对
-/
def check_39d6bb55eb58_2 : Rule := ⟨"在本省行政区域内从事气象探测、预报、服务和气象灾害防御、人工影响天气、气候资源利用、气象科学技术研究等活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_39d6bb55eb58_2 (e : Evidence) :
    review check_39d6bb55eb58_2 e = .unmet ↔ gap check_39d6bb55eb58_2 e :=
  gap_iff check_39d6bb55eb58_2 e
example : tests check_39d6bb55eb58_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十六条（节选）　开发、利用水资源和水域的活动以及向水体排污，应当符合经批准的水功能区划的要求。
符合要求核对
-/
def check_68cbbe0d7045_26 : Rule := ⟨"开发、利用水资源和水域的活动以及向水体排污，", none, .matchRule, "经批准的水功能区划的要求",
    "经批准的水功能区划的要求", [], none⟩
theorem rule_68cbbe0d7045_26 (e : Evidence) :
    review check_68cbbe0d7045_26 e = .unmet ↔ gap check_68cbbe0d7045_26 e :=
  gap_iff check_68cbbe0d7045_26 e
example : tests check_68cbbe0d7045_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第二条（节选）　在本省行政区域内从事防洪以及与防洪有关的活动，必须遵守本办法。
遵守执行核对
-/
def check_b1dc87ef592f_2 : Rule := ⟨"在本省行政区域内从事防洪以及与防洪有关的活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_b1dc87ef592f_2 (e : Evidence) :
    review check_b1dc87ef592f_2 e = .unmet ↔ gap check_b1dc87ef592f_2 e :=
  gap_iff check_b1dc87ef592f_2 e
example : tests check_b1dc87ef592f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第二条（节选）　凡在本省行政区域内举行的集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
遵守执行核对
-/
def check_899137d7a792_2 : Rule := ⟨"凡在本省行政区域内举行的集会、游行、示威，", some "本省行政区域内", .observe, "《中华人民共和国集会游行示威法》和本办法",
    "《中华人民共和国集会游行示威法》和本办法", [], none⟩
theorem rule_899137d7a792_2 (e : Evidence) :
    review check_899137d7a792_2 e = .unmet ↔ gap check_899137d7a792_2 e :=
  gap_iff check_899137d7a792_2 e
example : tests check_899137d7a792_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第三条（节选）　凡在本省行政区域内从事封山育林及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_d9a14071480b_3 : Rule := ⟨"凡在本省行政区域内从事封山育林及其相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d9a14071480b_3 (e : Evidence) :
    review check_d9a14071480b_3 e = .unmet ↔ gap check_d9a14071480b_3 e :=
  gap_iff check_d9a14071480b_3 e
example : tests check_d9a14071480b_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第四条（节选）　封山育林应当坚持统一规划、因地制宜、封山与育林相结合的原则；
原则适用核对
-/
def check_d9a14071480b_4 : Rule := ⟨"封山育林", none, .principle, "统一规划、因地制宜、封山与育林相结合的原则",
    "统一规划、因地制宜、封山与育林相结合的原则", [], none⟩
theorem rule_d9a14071480b_4 (e : Evidence) :
    review check_d9a14071480b_4 e = .unmet ↔ gap check_d9a14071480b_4 e :=
  gap_iff check_d9a14071480b_4 e
example : tests check_d9a14071480b_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第二条（节选）　在本省行政区域内从事建筑活动，实施对建筑活动的监督管理，应当遵守本条例。
遵守执行核对
-/
def check_71241f330ea1_2 : Rule := ⟨"在本省行政区域内从事建筑活动，实施对建筑活动的监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_71241f330ea1_2 (e : Evidence) :
    review check_71241f330ea1_2 e = .unmet ↔ gap check_71241f330ea1_2 e :=
  gap_iff check_71241f330ea1_2 e
example : tests check_71241f330ea1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四条（节选）　志愿服务应当遵循合法、自愿、无偿、平等、诚信的原则。
原则适用核对
-/
def check_7e0768fe959d_4 : Rule := ⟨"志愿服务", none, .principle, "合法、自愿、无偿、平等、诚信的原则",
    "合法、自愿、无偿、平等、诚信的原则", [], none⟩
theorem rule_7e0768fe959d_4 (e : Evidence) :
    review check_7e0768fe959d_4 e = .unmet ↔ gap check_7e0768fe959d_4 e :=
  gap_iff check_7e0768fe959d_4 e
example : tests check_7e0768fe959d_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二条（节选）　凡在本省行政区域内从事新闻活动和与新闻活动有关的组织、个人，均应当遵守本条例。
遵守执行核对
-/
def check_8a75f6250797_2 : Rule := ⟨"凡在本省行政区域内从事新闻活动和与新闻活动有关的组织、个人，均", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8a75f6250797_2 (e : Evidence) :
    review check_8a75f6250797_2 e = .unmet ↔ gap check_8a75f6250797_2 e :=
  gap_iff check_8a75f6250797_2 e
example : tests check_8a75f6250797_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第三十五条（节选）　利用水域岸线空间从事旅游、运动娱乐项目、种植养殖等活动，应当符合水域岸线空间管控要求。
符合要求核对
-/
def check_35e914854612_35 : Rule := ⟨"利用水域岸线空间从事旅游、运动娱乐项目、种植养殖等活动，", none, .matchRule, "水域岸线空间管控要求",
    "水域岸线空间管控要求", [], none⟩
theorem rule_35e914854612_35 (e : Evidence) :
    review check_35e914854612_35 e = .unmet ↔ gap check_35e914854612_35 e :=
  gap_iff check_35e914854612_35 e
example : tests check_35e914854612_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第二条（节选）　在本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务，应当遵守本条例。
遵守执行核对
-/
def check_cd176c1254da_2 : Rule := ⟨"在本省行政区域内从事测绘活动、使用测绘成果、提供地理信息服务，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cd176c1254da_2 (e : Evidence) :
    review check_cd176c1254da_2 e = .unmet ↔ gap check_cd176c1254da_2 e :=
  gap_iff check_cd176c1254da_2 e
example : tests check_cd176c1254da_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三条（节选）　消费者合法权益的保护应当遵循国家保护、经营者自律和社会监督相结合的原则。
原则适用核对
-/
def check_e832468b6ebf_3 : Rule := ⟨"消费者合法权益的保护", none, .principle, "国家保护、经营者自律和社会监督相结合的原则",
    "国家保护、经营者自律和社会监督相结合的原则", [], none⟩
theorem rule_e832468b6ebf_3 (e : Evidence) :
    review check_e832468b6ebf_3 e = .unmet ↔ gap check_e832468b6ebf_3 e :=
  gap_iff check_e832468b6ebf_3 e
example : tests check_e832468b6ebf_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第二条（节选）　在本省行政区域内的水域、滩涂以及国家规定由本省实行监督管理的水域、滩涂从事渔业活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_02a90266dee8_2 : Rule := ⟨"在本省行政区域内的水域、滩涂以及国家规定由本省实行监督管理的水域、滩涂从事渔业活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_02a90266dee8_2 (e : Evidence) :
    review check_02a90266dee8_2 e = .unmet ↔ gap check_02a90266dee8_2 e :=
  gap_iff check_02a90266dee8_2 e
example : tests check_02a90266dee8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第三条（节选）　港口污染防治应当遵循生态优先、预防为主、陆海统筹、港城协同、绿色发展的原则。
原则适用核对
-/
def check_abfd3a490c9c_3 : Rule := ⟨"港口污染防治", none, .principle, "生态优先、预防为主、陆海统筹、港城协同、绿色发展的原则",
    "生态优先、预防为主、陆海统筹、港城协同、绿色发展的原则", [], none⟩
theorem rule_abfd3a490c9c_3 (e : Evidence) :
    review check_abfd3a490c9c_3 e = .unmet ↔ gap check_abfd3a490c9c_3 e :=
  gap_iff check_abfd3a490c9c_3 e
example : tests check_abfd3a490c9c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第十一条（节选）　城乡建设应当按照国土空间规划和燃气发展规划，配套建设燃气设施或者预留燃气设施建设用地。
依规办理核对
-/
def check_b321c6bf1871_11 : Rule := ⟨"城乡建设", none, .applyRule, "国土空间规划和燃气发展规划",
    "国土空间规划和燃气发展规划", [], some "配套建设燃气设施或者预留燃气设施建设用地"⟩
theorem rule_b321c6bf1871_11 (e : Evidence) :
    review check_b321c6bf1871_11 e = .unmet ↔ gap check_b321c6bf1871_11 e :=
  gap_iff check_b321c6bf1871_11 e
example : tests check_b321c6bf1871_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二条（节选）　在本省行政区域内勘查、开发利用矿产资源的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_b5e7776a47e1_2 : Rule := ⟨"在本省行政区域内勘查、开发利用矿产资源的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b5e7776a47e1_2 (e : Evidence) :
    review check_b5e7776a47e1_2 e = .unmet ↔ gap check_b5e7776a47e1_2 e :=
  gap_iff check_b5e7776a47e1_2 e
example : tests check_b5e7776a47e1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第三条（节选）　终身教育工作应当坚持政府主导、社会参与、统筹协调、资源共享的原则。
原则适用核对
-/
def check_1b439d67e303_3 : Rule := ⟨"终身教育工作", none, .principle, "政府主导、社会参与、统筹协调、资源共享的原则",
    "政府主导、社会参与、统筹协调、资源共享的原则", [], none⟩
theorem rule_1b439d67e303_3 (e : Evidence) :
    review check_1b439d67e303_3 e = .unmet ↔ gap check_1b439d67e303_3 e :=
  gap_iff check_1b439d67e303_3 e
example : tests check_1b439d67e303_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第三条（节选）　节能工作应当遵循政府引导、市场驱动、科技引领、公众参与的原则；
原则适用核对
-/
def check_4c37fd95da13_3 : Rule := ⟨"节能工作", none, .principle, "政府引导、市场驱动、科技引领、公众参与的原则",
    "政府引导、市场驱动、科技引领、公众参与的原则", [], none⟩
theorem rule_4c37fd95da13_3 (e : Evidence) :
    review check_4c37fd95da13_3 e = .unmet ↔ gap check_4c37fd95da13_3 e :=
  gap_iff check_4c37fd95da13_3 e
example : tests check_4c37fd95da13_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第二十八条（节选）　使用财政性资金或者以财政性资金为主的机关办公建筑、公益性建筑、保障性住房以及单体建筑面积超过两万平方米的大型公共建筑，应当执行绿色建筑标准。
遵守执行核对
-/
def check_4c37fd95da13_28 : Rule := ⟨"使用财政性资金或者以财政性资金为主的机关办公建筑、公益性建筑、保障性住房以及单体建筑面积超过两万平方米的大型公共建筑，", none, .observe, "绿色建筑标准",
    "绿色建筑标准", [], none⟩
theorem rule_4c37fd95da13_28 (e : Evidence) :
    review check_4c37fd95da13_28 e = .unmet ↔ gap check_4c37fd95da13_28 e :=
  gap_iff check_4c37fd95da13_28 e
example : tests check_4c37fd95da13_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二条（节选）　在本省行政区域内从事计量活动、进行计量监督，必须遵守本条例。
遵守执行核对
-/
def check_e319d6a5d829_2 : Rule := ⟨"在本省行政区域内从事计量活动、进行计量监督，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e319d6a5d829_2 (e : Evidence) :
    review check_e319d6a5d829_2 e = .unmet ↔ gap check_e319d6a5d829_2 e :=
  gap_iff check_e319d6a5d829_2 e
example : tests check_e319d6a5d829_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第四条（节选）　追究错案和执法过错责任人的责任，应当坚持实事求是、有错必纠、责罚相当、教育与惩戒相结合的原则。
原则适用核对
-/
def check_cf68aa3299a4_4 : Rule := ⟨"追究错案和执法过错责任人的责任，", none, .principle, "实事求是、有错必纠、责罚相当、教育与惩戒相结合的原则",
    "实事求是、有错必纠、责罚相当、教育与惩戒相结合的原则", [], none⟩
theorem rule_cf68aa3299a4_4 (e : Evidence) :
    review check_cf68aa3299a4_4 e = .unmet ↔ gap check_cf68aa3299a4_4 e :=
  gap_iff check_cf68aa3299a4_4 e
example : tests check_cf68aa3299a4_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第三条（节选）　预算的审查监督，应当坚持依法实施、全面规范、突出重点、注重实效、公开透明的原则。
原则适用核对
-/
def check_7de628630cf4_3 : Rule := ⟨"预算的审查监督，", none, .principle, "依法实施、全面规范、突出重点、注重实效、公开透明的原则",
    "依法实施", ["全面规范", "突出重点", "注重实效", "公开透明"], none⟩
theorem rule_7de628630cf4_3 (e : Evidence) :
    review check_7de628630cf4_3 e = .unmet ↔ gap check_7de628630cf4_3 e :=
  gap_iff check_7de628630cf4_3 e
example : tests check_7de628630cf4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第二条（节选）　本省行政区域内白洋淀流域的水资源保护利用、环境污染防治、防洪排涝、生态修复保护及其监督管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_907bf1a50a3d_2 : Rule := ⟨"本省行政区域内白洋淀流域的水资源保护利用、环境污染防治、防洪排涝、生态修复保护及其监督管理等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_907bf1a50a3d_2 (e : Evidence) :
    review check_907bf1a50a3d_2 e = .unmet ↔ gap check_907bf1a50a3d_2 e :=
  gap_iff check_907bf1a50a3d_2 e
example : tests check_907bf1a50a3d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement

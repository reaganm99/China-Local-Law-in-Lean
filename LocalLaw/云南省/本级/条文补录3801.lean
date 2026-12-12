import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第二条（节选）　在三江并流世界自然遗产地范围内从事保护、利用活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_66a9e790836c_2 : Rule := ⟨"在三江并流世界自然遗产地范围内从事保护、利用活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_66a9e790836c_2 (e : Evidence) :
    review check_66a9e790836c_2 e = .unmet ↔ gap check_66a9e790836c_2 e :=
  gap_iff check_66a9e790836c_2 e
example : tests check_66a9e790836c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第三条（节选）　在丽江古城内居住和从事保护、管理、利用及其他活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_94c6a4fb732b_3 : Rule := ⟨"在丽江古城内居住和从事保护、管理、利用及其他活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_94c6a4fb732b_3 (e : Evidence) :
    review check_94c6a4fb732b_3 e = .unmet ↔ gap check_94c6a4fb732b_3 e :=
  gap_iff check_94c6a4fb732b_3 e
example : tests check_94c6a4fb732b_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第二条（节选）　在云龙水库保护区和输水设施保护范围内活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_59a511bca632_2 : Rule := ⟨"在云龙水库保护区和输水设施保护范围内活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_59a511bca632_2 (e : Evidence) :
    review check_59a511bca632_2 e = .unmet ↔ gap check_59a511bca632_2 e :=
  gap_iff check_59a511bca632_2 e
example : tests check_59a511bca632_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第二条（节选）　本省行政区域内的供电企业、用户及与供用电活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_84dfb87b5f1a_2 : Rule := ⟨"本省行政区域内的供电企业、用户及与供用电活动有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_84dfb87b5f1a_2 (e : Evidence) :
    review check_84dfb87b5f1a_2 e = .unmet ↔ gap check_84dfb87b5f1a_2 e :=
  gap_iff check_84dfb87b5f1a_2 e
example : tests check_84dfb87b5f1a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第三条（节选）　信息化建设应当遵循统筹规划、资源共享、面向市场、立足创新、深化应用、注重效益和安全可靠的原则。
原则适用核对
-/
def check_e153af2ce67c_3 : Rule := ⟨"信息化建设", none, .principle, "统筹规划、资源共享、面向市场、立足创新、深化应用、注重效益和安全可靠的原则",
    "统筹规划、资源共享、面向市场、立足创新、深化应用、注重效益和安全可靠的原则", [], none⟩
theorem rule_e153af2ce67c_3 (e : Evidence) :
    review check_e153af2ce67c_3 e = .unmet ↔ gap check_e153af2ce67c_3 e :=
  gap_iff check_e153af2ce67c_3 e
example : tests check_e153af2ce67c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第三条（节选）　在本省行政区域内从事农业机械生产、销售、科研、教育、推广、使用、维修、管理的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_98bcad48424e_3 : Rule := ⟨"在本省行政区域内从事农业机械生产、销售、科研、教育、推广、使用、维修、管理的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_98bcad48424e_3 (e : Evidence) :
    review check_98bcad48424e_3 e = .unmet ↔ gap check_98bcad48424e_3 e :=
  gap_iff check_98bcad48424e_3 e
example : tests check_98bcad48424e_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第三条（节选）　在本省行政区域内的一切单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_5daa6db1bd0f_3 : Rule := ⟨"在本省行政区域内的一切单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5daa6db1bd0f_3 (e : Evidence) :
    review check_5daa6db1bd0f_3 e = .unmet ↔ gap check_5daa6db1bd0f_3 e :=
  gap_iff check_5daa6db1bd0f_3 e
example : tests check_5daa6db1bd0f_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第二条（节选）　在本省行政区域内勘查、开采、利用、保护和管理地热水资源，必须遵守本条例。
遵守执行核对
-/
def check_edc736bcaab6_2 : Rule := ⟨"在本省行政区域内勘查、开采、利用、保护和管理地热水资源，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_edc736bcaab6_2 (e : Evidence) :
    review check_edc736bcaab6_2 e = .unmet ↔ gap check_edc736bcaab6_2 e :=
  gap_iff check_edc736bcaab6_2 e
example : tests check_edc736bcaab6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第三条（节选）　在本省行政区域内从事与地质环境有关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_e38c14fe24de_3 : Rule := ⟨"在本省行政区域内从事与地质环境有关活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e38c14fe24de_3 (e : Evidence) :
    review check_e38c14fe24de_3 e = .unmet ↔ gap check_e38c14fe24de_3 e :=
  gap_iff check_e38c14fe24de_3 e
example : tests check_e38c14fe24de_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第二条（节选）　本省行政区域内制定和实施城乡规划，在规划区内进行建设及其监督管理活动，应当遵守本条例。
遵守执行核对
-/
def check_bba0e05a6b9b_2 : Rule := ⟨"本省行政区域内制定和实施城乡规划，在规划区内进行建设及其监督管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bba0e05a6b9b_2 (e : Evidence) :
    review check_bba0e05a6b9b_2 e = .unmet ↔ gap check_bba0e05a6b9b_2 e :=
  gap_iff check_bba0e05a6b9b_2 e
example : tests check_bba0e05a6b9b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第十条（节选）　房地产开发应当遵守环境保护、文物保护等有关法律、法规。
遵守执行核对
-/
def check_0b2ce50a859b_10 : Rule := ⟨"房地产开发", none, .observe, "环境保护、文物保护等有关法律、法规",
    "环境保护、文物保护等有关法律、法规", [], none⟩
theorem rule_0b2ce50a859b_10 (e : Evidence) :
    review check_0b2ce50a859b_10 e = .unmet ↔ gap check_0b2ce50a859b_10 e :=
  gap_iff check_0b2ce50a859b_10 e
example : tests check_0b2ce50a859b_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第二十条（节选）　房地产开发企业预售商品房，应当按照本条例第二十一条的规定申请办理商品房预售许可证。
依规办理核对
-/
def check_0b2ce50a859b_20 : Rule := ⟨"房地产开发企业预售商品房，", none, .applyRule, "本条例第二十一条的规定",
    "本条例第二十一条的规定", [], some "申请办理商品房预售许可证"⟩
theorem rule_0b2ce50a859b_20 (e : Evidence) :
    review check_0b2ce50a859b_20 e = .unmet ↔ gap check_0b2ce50a859b_20 e :=
  gap_iff check_0b2ce50a859b_20 e
example : tests check_0b2ce50a859b_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第二条（节选）　在本省行政区域内的一切组织和个人，均应当遵守本办法。
遵守执行核对
-/
def check_18edefbcb7cf_2 : Rule := ⟨"在本省行政区域内的一切组织和个人，均", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_18edefbcb7cf_2 (e : Evidence) :
    review check_18edefbcb7cf_2 e = .unmet ↔ gap check_18edefbcb7cf_2 e :=
  gap_iff check_18edefbcb7cf_2 e
example : tests check_18edefbcb7cf_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第二条（节选）　在本省行政区域内从事农业技术推广及其有关活动的单位和个人，必须遵守本办法。
遵守执行核对
-/
def check_793b1d32662b_2 : Rule := ⟨"在本省行政区域内从事农业技术推广及其有关活动的单位和个人，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_793b1d32662b_2 (e : Evidence) :
    review check_793b1d32662b_2 e = .unmet ↔ gap check_793b1d32662b_2 e :=
  gap_iff check_793b1d32662b_2 e
example : tests check_793b1d32662b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第三条（节选）　凡在本省行政区域内从事自然资源开发、生产建设的单位和个人，必须遵守《水土保持法》、《实施条例》和本办法。
遵守执行核对
-/
def check_0ce113956418_3 : Rule := ⟨"凡在本省行政区域内从事自然资源开发、生产建设的单位和个人，", some "本省行政区域内", .observe, "《水土保持法》、《实施条例》和本办法",
    "《水土保持法》、《实施条例》和本办法", [], none⟩
theorem rule_0ce113956418_3 (e : Evidence) :
    review check_0ce113956418_3 e = .unmet ↔ gap check_0ce113956418_3 e :=
  gap_iff check_0ce113956418_3 e
example : tests check_0ce113956418_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第十条（节选）　建设水工程，必须符合流域综合规划或者水资源综合利用的原则。
符合要求核对
-/
def check_69744c08ff10_10 : Rule := ⟨"建设水工程，", none, .matchRule, "流域综合规划或者水资源综合利用的原则",
    "流域综合规划或者水资源综合利用的原则", [], none⟩
theorem rule_69744c08ff10_10 (e : Evidence) :
    review check_69744c08ff10_10 e = .unmet ↔ gap check_69744c08ff10_10 e :=
  gap_iff check_69744c08ff10_10 e
example : tests check_69744c08ff10_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第三条（节选）　工会劳动法律监督应当遵循依法监督、依靠群众、公正客观、平等协商、密切合作的原则。
原则适用核对
-/
def check_b1b055269ebd_3 : Rule := ⟨"工会劳动法律监督", none, .principle, "依法监督、依靠群众、公正客观、平等协商、密切合作的原则",
    "依法监督、依靠群众、公正客观、平等协商、密切合作的原则", [], none⟩
theorem rule_b1b055269ebd_3 (e : Evidence) :
    review check_b1b055269ebd_3 e = .unmet ↔ gap check_b1b055269ebd_3 e :=
  gap_iff check_b1b055269ebd_3 e
example : tests check_b1b055269ebd_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十七条（节选）　编制抗震防灾规划应当遵循预防为主、因地制宜、突出重点、城乡并举和防、抗、避、救相结合的原则。
原则适用核对
-/
def check_6f45621a6835_17 : Rule := ⟨"编制抗震防灾规划", none, .principle, "预防为主、因地制宜、突出重点、城乡并举和防、抗、避、救相结合的原则",
    "预防为主、因地制宜、突出重点、城乡并举和防、抗、避、救相结合的原则", [], none⟩
theorem rule_6f45621a6835_17 (e : Evidence) :
    review check_6f45621a6835_17 e = .unmet ↔ gap check_6f45621a6835_17 e :=
  gap_iff check_6f45621a6835_17 e
example : tests check_6f45621a6835_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第二十六条（节选）　抚仙湖流域内因生态环境保护需要迁出的项目或者原住居民，应当按照公平合理、妥善安置的原则，依法给予补偿。
依规办理核对
-/
def check_825220ef7a38_26 : Rule := ⟨"抚仙湖流域内因生态环境保护需要迁出的项目或者原住居民，", none, .applyRule, "公平合理、妥善安置的原则",
    "公平合理、妥善安置的原则", [], some "依法给予补偿"⟩
theorem rule_825220ef7a38_26 (e : Evidence) :
    review check_825220ef7a38_26 e = .unmet ↔ gap check_825220ef7a38_26 e :=
  gap_iff check_825220ef7a38_26 e
example : tests check_825220ef7a38_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第十一条（节选）　无线电管理机构对设置、使用无线电台的申请，应当按照法律、法规规定的时限审批。
依规办理核对
-/
def check_aeea00442006_11 : Rule := ⟨"无线电管理机构对设置、使用无线电台的申请，", none, .applyRule, "法律、法规",
    "法律、法规", [], some "规定的时限审批"⟩
theorem rule_aeea00442006_11 (e : Evidence) :
    review check_aeea00442006_11 e = .unmet ↔ gap check_aeea00442006_11 e :=
  gap_iff check_aeea00442006_11 e
example : tests check_aeea00442006_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二十三条（节选）　生产、进口、销售、使用的无线电发射设备，应当符合环境保护等有关法律、法规的规定。
符合要求核对
-/
def check_aeea00442006_23 : Rule := ⟨"生产、进口、销售、使用的无线电发射设备，", none, .matchRule, "环境保护等有关法律、法规的规定",
    "环境保护等有关法律、法规的规定", [], none⟩
theorem rule_aeea00442006_23 (e : Evidence) :
    review check_aeea00442006_23 e = .unmet ↔ gap check_aeea00442006_23 e :=
  gap_iff check_aeea00442006_23 e
example : tests check_aeea00442006_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第三条（节选）　在保护区从事活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_073a43434952_3 : Rule := ⟨"在保护区从事活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_073a43434952_3 (e : Evidence) :
    review check_073a43434952_3 e = .unmet ↔ gap check_073a43434952_3 e :=
  gap_iff check_073a43434952_3 e
example : tests check_073a43434952_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第二条（节选）　在水库保护区从事活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_bd7f344690f6_2 : Rule := ⟨"在水库保护区从事活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bd7f344690f6_2 (e : Evidence) :
    review check_bd7f344690f6_2 e = .unmet ↔ gap check_bd7f344690f6_2 e :=
  gap_iff check_bd7f344690f6_2 e
example : tests check_bd7f344690f6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第二条（节选）　普洱市城市规划区内的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_9374027db797_2 : Rule := ⟨"普洱市城市规划区内的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9374027db797_2 (e : Evidence) :
    review check_9374027db797_2 e = .unmet ↔ gap check_9374027db797_2 e :=
  gap_iff check_9374027db797_2 e
example : tests check_9374027db797_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第十九条（节选）　生产经营的林木种子，应当符合国家、行业或者地方有关质量标准。
符合要求核对
-/
def check_b940776861cd_19 : Rule := ⟨"生产经营的林木种子，", none, .matchRule, "国家、行业或者地方有关质量标准",
    "国家、行业或者地方有关质量标准", [], none⟩
theorem rule_b940776861cd_19 (e : Evidence) :
    review check_b940776861cd_19 e = .unmet ↔ gap check_b940776861cd_19 e :=
  gap_iff check_b940776861cd_19 e
example : tests check_b940776861cd_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第二条（节选）　在本省行政区域内从事森林资源的保护、培育、经营管理、科学研究和开发利用等活动，应当遵守本条例。
遵守执行核对
-/
def check_92400f06f3dc_2 : Rule := ⟨"在本省行政区域内从事森林资源的保护、培育、经营管理、科学研究和开发利用等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_92400f06f3dc_2 (e : Evidence) :
    review check_92400f06f3dc_2 e = .unmet ↔ gap check_92400f06f3dc_2 e :=
  gap_iff check_92400f06f3dc_2 e
example : tests check_92400f06f3dc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二条（节选）　凡在本省行政区域内开展母婴保健工作必须遵守本条例。
遵守执行核对
-/
def check_edad8907ec2f_2 : Rule := ⟨"凡在本省行政区域内开展母婴保健工作", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_edad8907ec2f_2 (e : Evidence) :
    review check_edad8907ec2f_2 e = .unmet ↔ gap check_edad8907ec2f_2 e :=
  gap_iff check_edad8907ec2f_2 e
example : tests check_edad8907ec2f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第二条（节选）　在本省行政区域内从事气候资源保护和开发利用等有关活动，应当遵守本条例。
遵守执行核对
-/
def check_4ee527aa9bcb_2 : Rule := ⟨"在本省行政区域内从事气候资源保护和开发利用等有关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4ee527aa9bcb_2 (e : Evidence) :
    review check_4ee527aa9bcb_2 e = .unmet ↔ gap check_4ee527aa9bcb_2 e :=
  gap_iff check_4ee527aa9bcb_2 e
example : tests check_4ee527aa9bcb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第二条（节选）　在本省行政区域内从事气象探测、预报、科研和气象灾害防御、气候资源利用等活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_c062fce615cc_2 : Rule := ⟨"在本省行政区域内从事气象探测、预报、科研和气象灾害防御、气候资源利用等活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c062fce615cc_2 (e : Evidence) :
    review check_c062fce615cc_2 e = .unmet ↔ gap check_c062fce615cc_2 e :=
  gap_iff check_c062fce615cc_2 e
example : tests check_c062fce615cc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第二条（节选）　在本省行政区域内开展水土保持工作，或者从事可能造成水土流失的自然资源开发利用、生产建设及其他活动，应当遵守本条例。
遵守执行核对
-/
def check_abd02babb14d_2 : Rule := ⟨"在本省行政区域内开展水土保持工作，或者从事可能造成水土流失的自然资源开发利用、生产建设及其他活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_abd02babb14d_2 (e : Evidence) :
    review check_abd02babb14d_2 e = .unmet ↔ gap check_abd02babb14d_2 e :=
  gap_iff check_abd02babb14d_2 e
example : tests check_abd02babb14d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第二条（节选）　在本省行政区域内的国家机关、社会团体、企业事业单位和其他组织以及公民，应当遵守本条例。
遵守执行核对
-/
def check_1b19e59470e3_2 : Rule := ⟨"在本省行政区域内的国家机关、社会团体、企业事业单位和其他组织以及公民，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1b19e59470e3_2 (e : Evidence) :
    review check_1b19e59470e3_2 e = .unmet ↔ gap check_1b19e59470e3_2 e :=
  gap_iff check_1b19e59470e3_2 e
example : tests check_1b19e59470e3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第二条（节选）　本省行政区域内的测绘工作及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_b472300564e1_2 : Rule := ⟨"本省行政区域内的测绘工作及其相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b472300564e1_2 (e : Evidence) :
    review check_b472300564e1_2 e = .unmet ↔ gap check_b472300564e1_2 e :=
  gap_iff check_b472300564e1_2 e
example : tests check_b472300564e1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二条（节选）　本省行政区域内的机关、团体、企业、事业等单位和其他组织、个人，应当遵守本条例。
遵守执行核对
-/
def check_0495550ab552_2 : Rule := ⟨"本省行政区域内的机关、团体、企业、事业等单位和其他组织、个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0495550ab552_2 (e : Evidence) :
    review check_0495550ab552_2 e = .unmet ↔ gap check_0495550ab552_2 e :=
  gap_iff check_0495550ab552_2 e
example : tests check_0495550ab552_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第二条（节选）　本省行政区域内从事渔业生产及其他与渔业活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_2d2efe5c1d31_2 : Rule := ⟨"本省行政区域内从事渔业生产及其他与渔业活动有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2d2efe5c1d31_2 (e : Evidence) :
    review check_2d2efe5c1d31_2 e = .unmet ↔ gap check_2d2efe5c1d31_2 e :=
  gap_iff check_2d2efe5c1d31_2 e
example : tests check_2d2efe5c1d31_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第三十五条（节选）　在牛栏江流域上游保护区内已设置排污口的生产企业，排放水污染物应当符合国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标。
符合要求核对
-/
def check_2acda9c27ecf_35 : Rule := ⟨"在牛栏江流域上游保护区内已设置排污口的生产企业，排放水污染物", none, .matchRule, "国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标",
    "国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标", [], none⟩
theorem rule_2acda9c27ecf_35 (e : Evidence) :
    review check_2acda9c27ecf_35 e = .unmet ↔ gap check_2acda9c27ecf_35 e :=
  gap_iff check_2acda9c27ecf_35 e
example : tests check_2acda9c27ecf_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第二条（节选）　在玉溪市城市规划区内的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_b9e686adc1df_2 : Rule := ⟨"在玉溪市城市规划区内的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b9e686adc1df_2 (e : Evidence) :
    review check_b9e686adc1df_2 e = .unmet ↔ gap check_b9e686adc1df_2 e :=
  gap_iff check_b9e686adc1df_2 e
example : tests check_b9e686adc1df_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第三条（节选）　任何单位和个人在本省行政区域内必须遵守本条例。
遵守执行核对
-/
def check_6f346e22ed29_3 : Rule := ⟨"任何单位和个人在本省行政区域内", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6f346e22ed29_3 (e : Evidence) :
    review check_6f346e22ed29_3 e = .unmet ↔ gap check_6f346e22ed29_3 e :=
  gap_iff check_6f346e22ed29_3 e
example : tests check_6f346e22ed29_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第二条（节选）　在本省行政区域内从事矿产资源勘查、开采和管理的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_6f9021159113_2 : Rule := ⟨"在本省行政区域内从事矿产资源勘查、开采和管理的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6f9021159113_2 (e : Evidence) :
    review check_6f9021159113_2 e = .unmet ↔ gap check_6f9021159113_2 e :=
  gap_iff check_6f9021159113_2 e
example : tests check_6f9021159113_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第五条（节选）　本省内的一切机关、社会团体、企业事业单位、城乡基层群众性自治组织和各族公民，都必须遵守本条例。
遵守执行核对
-/
def check_7782c8f83ee5_5 : Rule := ⟨"本省内的一切机关、社会团体、企业事业单位、城乡基层群众性自治组织和各族公民，都", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7782c8f83ee5_5 (e : Evidence) :
    review check_7782c8f83ee5_5 e = .unmet ↔ gap check_7782c8f83ee5_5 e :=
  gap_iff check_7782c8f83ee5_5 e
example : tests check_7782c8f83ee5_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二条（节选）　在本省行政区域内从事绿化造林及其经营管理活动的单位和个人，都必须遵守本条例。
遵守执行核对
-/
def check_7b28f62dd237_2 : Rule := ⟨"在本省行政区域内从事绿化造林及其经营管理活动的单位和个人，都", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7b28f62dd237_2 (e : Evidence) :
    review check_7b28f62dd237_2 e = .unmet ↔ gap check_7b28f62dd237_2 e :=
  gap_iff check_7b28f62dd237_2 e
example : tests check_7b28f62dd237_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第三条（节选）　凡在本省行政区域内建设和管理自然保护区，必须遵守本条例。
遵守执行核对
-/
def check_8c9a3280ebba_3 : Rule := ⟨"凡在本省行政区域内建设和管理自然保护区，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8c9a3280ebba_3 (e : Evidence) :
    review check_8c9a3280ebba_3 e = .unmet ↔ gap check_8c9a3280ebba_3 e :=
  gap_iff check_8c9a3280ebba_3 e
example : tests check_8c9a3280ebba_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第二条（节选）　在本省行政区域内从事能源开发、利用、管理及其相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_cd5dce7ffe4d_2 : Rule := ⟨"在本省行政区域内从事能源开发、利用、管理及其相关活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cd5dce7ffe4d_2 (e : Evidence) :
    review check_cd5dce7ffe4d_2 e = .unmet ↔ gap check_cd5dce7ffe4d_2 e :=
  gap_iff check_cd5dce7ffe4d_2 e
example : tests check_cd5dce7ffe4d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第三十一条（节选）　确定赤水河流域河段的重点水污染物排放总量，应当符合水环境控制目标要求。
符合要求核对
-/
def check_b8ffb56a6d1d_31 : Rule := ⟨"确定赤水河流域河段的重点水污染物排放总量，", none, .matchRule, "水环境控制目标要求",
    "水环境控制目标要求", [], none⟩
theorem rule_b8ffb56a6d1d_31 (e : Evidence) :
    review check_b8ffb56a6d1d_31 e = .unmet ↔ gap check_b8ffb56a6d1d_31 e :=
  gap_iff check_b8ffb56a6d1d_31 e
example : tests check_b8ffb56a6d1d_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第三条（节选）　边境管理应当坚持依法管理、严守国界、维护稳定、服务开放、促进发展、便民利民的原则。
原则适用核对
-/
def check_7c834a18e29e_3 : Rule := ⟨"边境管理", none, .principle, "依法管理、严守国界、维护稳定、服务开放、促进发展、便民利民的原则",
    "依法管理", ["严守国界", "维护稳定", "服务开放", "促进发展", "便民利民"], none⟩
theorem rule_7c834a18e29e_3 (e : Evidence) :
    review check_7c834a18e29e_3 e = .unmet ↔ gap check_7c834a18e29e_3 e :=
  gap_iff check_7c834a18e29e_3 e
example : tests check_7c834a18e29e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第二条（节选）　本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_3448b42a8954_2 : Rule := ⟨"本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3448b42a8954_2 (e : Evidence) :
    review check_3448b42a8954_2 e = .unmet ↔ gap check_3448b42a8954_2 e :=
  gap_iff check_3448b42a8954_2 e
example : tests check_3448b42a8954_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第十八条（节选）　邮政企业销售或者免费为用户提供的封装用品应当符合国家或者行业标准。
符合要求核对
-/
def check_5332dcce0624_18 : Rule := ⟨"邮政企业销售或者免费为用户提供的封装用品", none, .matchRule, "国家或者行业标准",
    "国家或者行业标准", [], none⟩
theorem rule_5332dcce0624_18 (e : Evidence) :
    review check_5332dcce0624_18 e = .unmet ↔ gap check_5332dcce0624_18 e :=
  gap_iff check_5332dcce0624_18 e
example : tests check_5332dcce0624_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第二条（节选）　本省行政区域重点高原湖泊流域内纳入名录管理的入湖河道的生态环境保护治理等相关活动，应当遵守本条例。
遵守执行核对
-/
def check_4579c6346962_2 : Rule := ⟨"本省行政区域重点高原湖泊流域内纳入名录管理的入湖河道的生态环境保护治理等相关活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4579c6346962_2 (e : Evidence) :
    review check_4579c6346962_2 e = .unmet ↔ gap check_4579c6346962_2 e :=
  gap_iff check_4579c6346962_2 e
example : tests check_4579c6346962_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第三条（节选）　入湖河道保护治理工作应当遵循保护优先、从严管控、属地管理、综合治理、系统治理、源头治理的原则。
原则适用核对
-/
def check_4579c6346962_3 : Rule := ⟨"入湖河道保护治理工作", none, .principle, "保护优先、从严管控、属地管理、综合治理、系统治理、源头治理的原则",
    "保护优先", ["从严管控", "属地管理", "综合治理", "系统治理", "源头治理"], none⟩
theorem rule_4579c6346962_3 (e : Evidence) :
    review check_4579c6346962_3 e = .unmet ↔ gap check_4579c6346962_3 e :=
  gap_iff check_4579c6346962_3 e
example : tests check_4579c6346962_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第二十条（节选）　电子商务经营者为采集、出售、收购野生植物及其制品所提供的服务应当符合野生植物保护要求。
符合要求核对
-/
def check_e51433ff7a1e_20 : Rule := ⟨"电子商务经营者为采集、出售、收购野生植物及其制品所提供的服务", none, .matchRule, "野生植物保护要求",
    "野生植物保护要求", [], none⟩
theorem rule_e51433ff7a1e_20 (e : Evidence) :
    review check_e51433ff7a1e_20 e = .unmet ↔ gap check_e51433ff7a1e_20 e :=
  gap_iff check_e51433ff7a1e_20 e
example : tests check_e51433ff7a1e_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第二十四条（节选）　其他建设工程，应当按照国家颁布的地震动参数区划图或者地震小区划结果确定的抗震设防要求，进行抗震设防。
依规办理核对
-/
def check_d4cbab675a47_24 : Rule := ⟨"其他建设工程，", none, .applyRule, "国家颁布的地震动参数区划图或者地震小区划结果确定的抗震设防要求",
    "国家颁布的地震动参数区划图或者地震小区划结果确定的抗震设防要求", [], some "进行抗震设防"⟩
theorem rule_d4cbab675a47_24 (e : Evidence) :
    review check_d4cbab675a47_24 e = .unmet ↔ gap check_d4cbab675a47_24 e :=
  gap_iff check_d4cbab675a47_24 e
example : tests check_d4cbab675a47_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第二条（节选）　本省行政区域内的企业和企业全体职工以及对集体合同实施管理、监督的部门应当遵守本条例。
遵守执行核对
-/
def check_400fe869816a_2 : Rule := ⟨"本省行政区域内的企业和企业全体职工以及对集体合同实施管理、监督的部门", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_400fe869816a_2 (e : Evidence) :
    review check_400fe869816a_2 e = .unmet ↔ gap check_400fe869816a_2 e :=
  gap_iff check_400fe869816a_2 e
example : tests check_400fe869816a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement

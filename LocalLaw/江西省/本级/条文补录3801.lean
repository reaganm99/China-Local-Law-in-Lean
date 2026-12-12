import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第六条（节选）　常委会组成人员依法履行职责必须坚持民主集中制和集体行使职权的原则。
原则适用核对
-/
def check_5ba45952ac7b_6 : Rule := ⟨"常委会组成人员依法履行职责", none, .principle, "民主集中制和集体行使职权的原则",
    "民主集中制和集体行使职权的原则", [], none⟩
theorem rule_5ba45952ac7b_6 (e : Evidence) :
    review check_5ba45952ac7b_6 e = .unmet ↔ gap check_5ba45952ac7b_6 e :=
  gap_iff check_5ba45952ac7b_6 e
example : tests check_5ba45952ac7b_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第二条（节选）　在本省行政区域内从事墙体材料的研究、开发、生产、销售、使用和管理及相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_5d2f0703a737_2 : Rule := ⟨"在本省行政区域内从事墙体材料的研究、开发、生产、销售、使用和管理及相关活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5d2f0703a737_2 (e : Evidence) :
    review check_5d2f0703a737_2 e = .unmet ↔ gap check_5d2f0703a737_2 e :=
  gap_iff check_5d2f0703a737_2 e
example : tests check_5d2f0703a737_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位和其他组织，应当依照本条例的规定，履行保障军人军属合法权益的责任和义务。
依规办理核对
-/
def check_e2edd1c806f3_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位和其他组织，", some "本省行政区域内", .applyRule, "本条例的规定",
    "本条例的规定", [], some "履行保障军人军属合法权益的责任和义务"⟩
theorem rule_e2edd1c806f3_2 (e : Evidence) :
    review check_e2edd1c806f3_2 e = .unmet ↔ gap check_e2edd1c806f3_2 e :=
  gap_iff check_e2edd1c806f3_2 e
example : tests check_e2edd1c806f3_2 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第三条（节选）　在本行政区域内生产、经营、使用、维修农业机械和从事农业机械质量监督、技术推广、教育培训、安全监督等管理服务活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_da1a1e9ed21e_3 : Rule := ⟨"在本行政区域内生产、经营、使用、维修农业机械和从事农业机械质量监督、技术推广、教育培训、安全监督等管理服务活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_da1a1e9ed21e_3 (e : Evidence) :
    review check_da1a1e9ed21e_3 e = .unmet ↔ gap check_da1a1e9ed21e_3 e :=
  gap_iff check_da1a1e9ed21e_3 e
example : tests check_da1a1e9ed21e_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第四条（节选）　农业生态环境保护应当遵循预防为主、防治结合、管护并举、职责严明的原则。
原则适用核对
-/
def check_9daca2d18a89_4 : Rule := ⟨"农业生态环境保护", none, .principle, "预防为主、防治结合、管护并举、职责严明的原则",
    "预防为主、防治结合、管护并举、职责严明的原则", [], none⟩
theorem rule_9daca2d18a89_4 (e : Evidence) :
    review check_9daca2d18a89_4 e = .unmet ↔ gap check_9daca2d18a89_4 e :=
  gap_iff check_9daca2d18a89_4 e
example : tests check_9daca2d18a89_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第九条（节选）　农田水利规划的编制，应当符合国民经济和社会发展规划、土地利用总体规划、农业发展规划、水资源综合规划等有关规划。
符合要求核对
-/
def check_be3134af0827_9 : Rule := ⟨"农田水利规划的编制，", none, .matchRule, "国民经济和社会发展规划、土地利用总体规划、农业发展规划、水资源综合规划等有关规划",
    "国民经济和社会发展规划、土地利用总体规划、农业发展规划、水资源综合规划等有关规划", [], none⟩
theorem rule_be3134af0827_9 (e : Evidence) :
    review check_be3134af0827_9 e = .unmet ↔ gap check_be3134af0827_9 e :=
  gap_iff check_be3134af0827_9 e
example : tests check_be3134af0827_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第四条（节选）　实行厂务公开应当遵循依法、真实、及时的原则。
原则适用核对
-/
def check_414b86f3c3b1_4 : Rule := ⟨"实行厂务公开", none, .principle, "依法、真实、及时的原则",
    "依法、真实、及时的原则", [], none⟩
theorem rule_414b86f3c3b1_4 (e : Evidence) :
    review check_414b86f3c3b1_4 e = .unmet ↔ gap check_414b86f3c3b1_4 e :=
  gap_iff check_414b86f3c3b1_4 e
example : tests check_414b86f3c3b1_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文节选
第六条（节选）　企业、事业单位和民办非企业单位应当按照本条例规定建立和实行厂务公开制度。
依规办理核对
-/
def check_414b86f3c3b1_6 : Rule := ⟨"企业、事业单位和民办非企业单位", none, .applyRule, "本条例规定",
    "本条例规定", [], some "建立和实行厂务公开制度"⟩
theorem rule_414b86f3c3b1_6 (e : Evidence) :
    review check_414b86f3c3b1_6 e = .unmet ↔ gap check_414b86f3c3b1_6 e :=
  gap_iff check_414b86f3c3b1_6 e
example : tests check_414b86f3c3b1_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二条（节选）　在本省行政区域内从事促进个体私营经济发展的相关活动，应当遵守本条例。
遵守执行核对
-/
def check_68b5880eb965_2 : Rule := ⟨"在本省行政区域内从事促进个体私营经济发展的相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_68b5880eb965_2 (e : Evidence) :
    review check_68b5880eb965_2 e = .unmet ↔ gap check_68b5880eb965_2 e :=
  gap_iff check_68b5880eb965_2 e
example : tests check_68b5880eb965_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第五条（节选）　古树名木保护应当坚持专业保护与公众保护相结合、定期养护与日常养护相结合的原则。
原则适用核对
-/
def check_eebe8a9883e1_5 : Rule := ⟨"古树名木保护", none, .principle, "专业保护与公众保护相结合、定期养护与日常养护相结合的原则",
    "专业保护与公众保护相结合、定期养护与日常养护相结合的原则", [], none⟩
theorem rule_eebe8a9883e1_5 (e : Evidence) :
    review check_eebe8a9883e1_5 e = .unmet ↔ gap check_eebe8a9883e1_5 e :=
  gap_iff check_eebe8a9883e1_5 e
example : tests check_eebe8a9883e1_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第二条（节选）　本省行政区域内的商品交易市场开办者、经营者和市场监督管理者，应当遵守本条例。
遵守执行核对
-/
def check_7380a93e5b7d_2 : Rule := ⟨"本省行政区域内的商品交易市场开办者、经营者和市场监督管理者，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7380a93e5b7d_2 (e : Evidence) :
    review check_7380a93e5b7d_2 e = .unmet ↔ gap check_7380a93e5b7d_2 e :=
  gap_iff check_7380a93e5b7d_2 e
example : tests check_7380a93e5b7d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三条（节选）　地质灾害防治工作，应当坚持预防为主、避让与治理相结合、全面规划、突出重点、属地管理、分级负责的原则。
原则适用核对
-/
def check_7ae6630cecfb_3 : Rule := ⟨"地质灾害防治工作，", none, .principle, "预防为主、避让与治理相结合、全面规划、突出重点、属地管理、分级负责的原则",
    "预防为主、避让与治理相结合、全面规划、突出重点、属地管理、分级负责的原则", [], none⟩
theorem rule_7ae6630cecfb_3 (e : Evidence) :
    review check_7ae6630cecfb_3 e = .unmet ↔ gap check_7ae6630cecfb_3 e :=
  gap_iff check_7ae6630cecfb_3 e
example : tests check_7ae6630cecfb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第二条（节选）　本省行政区域内城乡规划的制定、修改、实施和监督检查以及规划区内的建设活动，必须遵守本条例。
遵守执行核对
-/
def check_e1b3cf9d3cad_2 : Rule := ⟨"本省行政区域内城乡规划的制定、修改、实施和监督检查以及规划区内的建设活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e1b3cf9d3cad_2 (e : Evidence) :
    review check_e1b3cf9d3cad_2 e = .unmet ↔ gap check_e1b3cf9d3cad_2 e :=
  gap_iff check_e1b3cf9d3cad_2 e
example : tests check_e1b3cf9d3cad_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第六条（节选）　土地使用权出让，必须符合土地利用总体规划、城市规划和年度建设用地计划。
符合要求核对
-/
def check_0a05f7f7fd9a_6 : Rule := ⟨"土地使用权出让，", none, .matchRule, "土地利用总体规划、城市规划和年度建设用地计划",
    "土地利用总体规划、城市规划和年度建设用地计划", [], none⟩
theorem rule_0a05f7f7fd9a_6 (e : Evidence) :
    review check_0a05f7f7fd9a_6 e = .unmet ↔ gap check_0a05f7f7fd9a_6 e :=
  gap_iff check_0a05f7f7fd9a_6 e
example : tests check_0a05f7f7fd9a_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第二条（节选）　凡在本省城市规划区国有土地范围内，在依法取得房地产开发用地使用权的土地上进行基础设施、房屋建设的开发活动，必须遵守本条例。
遵守执行核对
-/
def check_8f8537c30b88_2 : Rule := ⟨"凡在本省城市规划区国有土地范围内，在依法取得房地产开发用地使用权的土地上进行基础设施、房屋建设的开发活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8f8537c30b88_2 (e : Evidence) :
    review check_8f8537c30b88_2 e = .unmet ↔ gap check_8f8537c30b88_2 e :=
  gap_iff check_8f8537c30b88_2 e
example : tests check_8f8537c30b88_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第八条（节选）　在城市旧城区进行房地产开发，应当遵循疏散人口、增加绿地、完善设施、改善环境的原则和先安置、后拆迁的原则。
原则适用核对
-/
def check_8f8537c30b88_8 : Rule := ⟨"在城市旧城区进行房地产开发，", none, .principle, "疏散人口、增加绿地、完善设施、改善环境的原则和先安置、后拆迁的原则",
    "疏散人口、增加绿地、完善设施、改善环境的原则和先安置、后拆迁的原则", [], none⟩
theorem rule_8f8537c30b88_8 (e : Evidence) :
    review check_8f8537c30b88_8 e = .unmet ↔ gap check_8f8537c30b88_8 e :=
  gap_iff check_8f8537c30b88_8 e
example : tests check_8f8537c30b88_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第十八条（节选）　在本省行政区域内推行母婴保健保偿责任制，应当坚持预防为主、平等自愿、有偿服务的原则。
原则适用核对
-/
def check_930992925cd6_18 : Rule := ⟨"在本省行政区域内推行母婴保健保偿责任制，", some "本省行政区域内", .principle, "预防为主、平等自愿、有偿服务的原则",
    "预防为主、平等自愿、有偿服务的原则", [], none⟩
theorem rule_930992925cd6_18 (e : Evidence) :
    review check_930992925cd6_18 e = .unmet ↔ gap check_930992925cd6_18 e :=
  gap_iff check_930992925cd6_18 e
example : tests check_930992925cd6_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第二条（节选）　在本省行政区域内开展水土保持工作，或者从事可能造成水土流失的自然资源开发利用、生产建设及其他活动，应当遵守《中华人民共和国水土保持法》和本办法。
遵守执行核对
-/
def check_9635c3aa9001_2 : Rule := ⟨"在本省行政区域内开展水土保持工作，或者从事可能造成水土流失的自然资源开发利用、生产建设及其他活动，", some "本省行政区域内", .observe, "《中华人民共和国水土保持法》和本办法",
    "《中华人民共和国水土保持法》和本办法", [], none⟩
theorem rule_9635c3aa9001_2 (e : Evidence) :
    review check_9635c3aa9001_2 e = .unmet ↔ gap check_9635c3aa9001_2 e :=
  gap_iff check_9635c3aa9001_2 e
example : tests check_9635c3aa9001_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本办法。
遵守执行核对
-/
def check_35382b1984c0_2 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_35382b1984c0_2 (e : Evidence) :
    review check_35382b1984c0_2 e = .unmet ↔ gap check_35382b1984c0_2 e :=
  gap_iff check_35382b1984c0_2 e
example : tests check_35382b1984c0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第二条（节选）　在本省行政区域内从事煤炭生产、经营、管理活动，必须遵守本办法。
遵守执行核对
-/
def check_837e4969f6ce_2 : Rule := ⟨"在本省行政区域内从事煤炭生产、经营、管理活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_837e4969f6ce_2 (e : Evidence) :
    review check_837e4969f6ce_2 e = .unmet ↔ gap check_837e4969f6ce_2 e :=
  gap_iff check_837e4969f6ce_2 e
example : tests check_837e4969f6ce_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第二条（节选）　凡在本省行政区域内从事矿山设计、建设、生产、安全管理和监督工作的，都必须遵守《矿山安全法》和本办法。
遵守执行核对
-/
def check_ff68e9000a86_2 : Rule := ⟨"凡在本省行政区域内从事矿山设计、建设、生产、安全管理和监督工作的，都", some "本省行政区域内", .observe, "《矿山安全法》和本办法",
    "《矿山安全法》和本办法", [], none⟩
theorem rule_ff68e9000a86_2 (e : Evidence) :
    review check_ff68e9000a86_2 e = .unmet ↔ gap check_ff68e9000a86_2 e :=
  gap_iff check_ff68e9000a86_2 e
example : tests check_ff68e9000a86_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第三条（节选）　节能工作应当遵循政府引导、市场调节、科技推动、政策激励和社会参与的原则；
原则适用核对
-/
def check_c18e0e5a40f5_3 : Rule := ⟨"节能工作", none, .principle, "政府引导、市场调节、科技推动、政策激励和社会参与的原则",
    "政府引导、市场调节、科技推动、政策激励和社会参与的原则", [], none⟩
theorem rule_c18e0e5a40f5_3 (e : Evidence) :
    review check_c18e0e5a40f5_3 e = .unmet ↔ gap check_c18e0e5a40f5_3 e :=
  gap_iff check_c18e0e5a40f5_3 e
example : tests check_c18e0e5a40f5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第二条（节选）　本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和本办法。
遵守执行核对
-/
def check_618dfc6ecd17_2 : Rule := ⟨"本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和本办法",
    "《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和本办法", [], none⟩
theorem rule_618dfc6ecd17_2 (e : Evidence) :
    review check_618dfc6ecd17_2 e = .unmet ↔ gap check_618dfc6ecd17_2 e :=
  gap_iff check_618dfc6ecd17_2 e
example : tests check_618dfc6ecd17_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二条（节选）　在本省行政区域内举行的集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
遵守执行核对
-/
def check_406dceff1c4c_2 : Rule := ⟨"在本省行政区域内举行的集会、游行、示威，", some "本省行政区域内", .observe, "《中华人民共和国集会游行示威法》和本办法",
    "《中华人民共和国集会游行示威法》和本办法", [], none⟩
theorem rule_406dceff1c4c_2 (e : Evidence) :
    review check_406dceff1c4c_2 e = .unmet ↔ gap check_406dceff1c4c_2 e :=
  gap_iff check_406dceff1c4c_2 e
example : tests check_406dceff1c4c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第三条（节选）　在本省行政区域内从事商品生产经营和经营性服务的自然人、法人及其他组织均应当遵守本条例。
遵守执行核对
-/
def check_c771d5297f5d_3 : Rule := ⟨"在本省行政区域内从事商品生产经营和经营性服务的自然人、法人及其他组织均", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c771d5297f5d_3 (e : Evidence) :
    review check_c771d5297f5d_3 e = .unmet ↔ gap check_c771d5297f5d_3 e :=
  gap_iff check_c771d5297f5d_3 e
example : tests check_c771d5297f5d_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第二条（节选）　在本省行政区域内从事建筑活动，实施对建筑活动的监督管理，必须遵守本条例。
遵守执行核对
-/
def check_8d837087e819_2 : Rule := ⟨"在本省行政区域内从事建筑活动，实施对建筑活动的监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8d837087e819_2 (e : Evidence) :
    review check_8d837087e819_2 e = .unmet ↔ gap check_8d837087e819_2 e :=
  gap_iff check_8d837087e819_2 e
example : tests check_8d837087e819_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第二十四条（节选）　用于建筑工程的建筑材料、建筑构配件和设备必须符合产品质量标准和设计文件要求。
符合要求核对
-/
def check_8d837087e819_24 : Rule := ⟨"用于建筑工程的建筑材料、建筑构配件和设备", none, .matchRule, "产品质量标准和设计文件要求",
    "产品质量标准和设计文件要求", [], none⟩
theorem rule_8d837087e819_24 (e : Evidence) :
    review check_8d837087e819_24 e = .unmet ↔ gap check_8d837087e819_24 e :=
  gap_iff check_8d837087e819_24 e
example : tests check_8d837087e819_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第二十一条（节选）　新兵审定必须坚持集体审定的原则。
原则适用核对
-/
def check_b1f4b07838ae_21 : Rule := ⟨"新兵审定", none, .principle, "集体审定的原则",
    "集体审定的原则", [], none⟩
theorem rule_b1f4b07838ae_21 (e : Evidence) :
    review check_b1f4b07838ae_21 e = .unmet ↔ gap check_b1f4b07838ae_21 e :=
  gap_iff check_b1f4b07838ae_21 e
example : tests check_b1f4b07838ae_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第二条（节选）　在本省行政区域内从事户外广告经营及其管理活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_c1007b3c4dc5_2 : Rule := ⟨"在本省行政区域内从事户外广告经营及其管理活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c1007b3c4dc5_2 (e : Evidence) :
    review check_c1007b3c4dc5_2 e = .unmet ↔ gap check_c1007b3c4dc5_2 e :=
  gap_iff check_c1007b3c4dc5_2 e
example : tests check_c1007b3c4dc5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二条（节选）　凡在本省境内从事技术开发、转让、许可、咨询或者服务活动的企业、事业单位、社会团体和其他组织以及个人，应当遵守本条例。
遵守执行核对
-/
def check_36dcc2842532_2 : Rule := ⟨"凡在本省境内从事技术开发、转让、许可、咨询或者服务活动的企业、事业单位、社会团体和其他组织以及个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_36dcc2842532_2 (e : Evidence) :
    review check_36dcc2842532_2 e = .unmet ↔ gap check_36dcc2842532_2 e :=
  gap_iff check_36dcc2842532_2 e
example : tests check_36dcc2842532_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第十六条（节选）　新建加油站及新登记油罐车应当按照国家标准配套安装油气回收系统；
依规办理核对
-/
def check_3ba297b75882_16 : Rule := ⟨"新建加油站及新登记油罐车", none, .applyRule, "国家标准",
    "国家标准", [], some "配套安装油气回收系统"⟩
theorem rule_3ba297b75882_16 (e : Evidence) :
    review check_3ba297b75882_16 e = .unmet ↔ gap check_3ba297b75882_16 e :=
  gap_iff check_3ba297b75882_16 e
example : tests check_3ba297b75882_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第二条（节选）　在本省行政区域内从事森林、林木的培育、保护、利用和森林、林木、林地的经营管理活动，应当遵守本条例。
遵守执行核对
-/
def check_793c1186639c_2 : Rule := ⟨"在本省行政区域内从事森林、林木的培育、保护、利用和森林、林木、林地的经营管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_793c1186639c_2 (e : Evidence) :
    review check_793c1186639c_2 e = .unmet ↔ gap check_793c1186639c_2 e :=
  gap_iff check_793c1186639c_2 e
example : tests check_793c1186639c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第三条（节选）　在本省行政区域内从事植物保护活动应当遵守本条例。
遵守执行核对
-/
def check_57b3eac4a48f_3 : Rule := ⟨"在本省行政区域内从事植物保护活动", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_57b3eac4a48f_3 (e : Evidence) :
    review check_57b3eac4a48f_3 e = .unmet ↔ gap check_57b3eac4a48f_3 e :=
  gap_iff check_57b3eac4a48f_3 e
example : tests check_57b3eac4a48f_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三十四条（节选）　在城乡规划区内，搭建临时建筑物、构筑物或者改变建筑物用途，应当符合消防安全要求。
符合要求核对
-/
def check_af7a4912421b_34 : Rule := ⟨"在城乡规划区内，搭建临时建筑物、构筑物或者改变建筑物用途，", none, .matchRule, "消防安全要求",
    "消防安全要求", [], none⟩
theorem rule_af7a4912421b_34 (e : Evidence) :
    review check_af7a4912421b_34 e = .unmet ↔ gap check_af7a4912421b_34 e :=
  gap_iff check_af7a4912421b_34 e
example : tests check_af7a4912421b_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第二条（节选）　在本省行政区域内从事渔业生产以及与渔业有关的活动，应当遵守本条例。
遵守执行核对
-/
def check_1aa3b7c3a431_2 : Rule := ⟨"在本省行政区域内从事渔业生产以及与渔业有关的活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1aa3b7c3a431_2 (e : Evidence) :
    review check_1aa3b7c3a431_2 e = .unmet ↔ gap check_1aa3b7c3a431_2 e :=
  gap_iff check_1aa3b7c3a431_2 e
example : tests check_1aa3b7c3a431_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第二条（节选）　在本省行政区域内从事湿地保护、利用、管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_017f367cf7cb_2 : Rule := ⟨"在本省行政区域内从事湿地保护、利用、管理等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_017f367cf7cb_2 (e : Evidence) :
    review check_017f367cf7cb_2 e = .unmet ↔ gap check_017f367cf7cb_2 e :=
  gap_iff check_017f367cf7cb_2 e
example : tests check_017f367cf7cb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第三条（节选）　爱国卫生工作应当遵循政府主导、部门协作、属地管理、全民参与、科学治理、预防为主、群防群控、社会监督的原则。
原则适用核对
-/
def check_980be898e706_3 : Rule := ⟨"爱国卫生工作", none, .principle, "政府主导、部门协作、属地管理、全民参与、科学治理、预防为主、群防群控、社会监督的原则",
    "政府主导、部门协作、属地管理、全民参与、科学治理、预防为主、群防群控、社会监督的原则", [], none⟩
theorem rule_980be898e706_3 (e : Evidence) :
    review check_980be898e706_3 e = .unmet ↔ gap check_980be898e706_3 e :=
  gap_iff check_980be898e706_3 e
example : tests check_980be898e706_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第三条（节选）　特种设备安全工作应当坚持安全第一、预防为主、节能环保、综合治理的原则。
原则适用核对
-/
def check_b111b306bc3f_3 : Rule := ⟨"特种设备安全工作", none, .principle, "安全第一、预防为主、节能环保、综合治理的原则",
    "安全第一、预防为主、节能环保、综合治理的原则", [], none⟩
theorem rule_b111b306bc3f_3 (e : Evidence) :
    review check_b111b306bc3f_3 e = .unmet ↔ gap check_b111b306bc3f_3 e :=
  gap_iff check_b111b306bc3f_3 e
example : tests check_b111b306bc3f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第三条（节选）　环境污染防治应当坚持全面规划、预防为主、防治结合、综合治理的原则。
原则适用核对
-/
def check_d9d8aef24565_3 : Rule := ⟨"环境污染防治", none, .principle, "全面规划、预防为主、防治结合、综合治理的原则",
    "全面规划、预防为主、防治结合、综合治理的原则", [], none⟩
theorem rule_d9d8aef24565_3 (e : Evidence) :
    review check_d9d8aef24565_3 e = .unmet ↔ gap check_d9d8aef24565_3 e :=
  gap_iff check_d9d8aef24565_3 e
example : tests check_d9d8aef24565_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第二条（节选）　在本省行政区域内从事矿产资源规划、勘查、开采、矿山地质环境保护与恢复治理，以及监督管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_bf45389dc0e3_2 : Rule := ⟨"在本省行政区域内从事矿产资源规划、勘查、开采、矿山地质环境保护与恢复治理，以及监督管理等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bf45389dc0e3_2 (e : Evidence) :
    review check_bf45389dc0e3_2 e = .unmet ↔ gap check_bf45389dc0e3_2 e :=
  gap_iff check_bf45389dc0e3_2 e
example : tests check_bf45389dc0e3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第二条（节选）　在本省行政区域内从事计量活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_43fb2cfbb66b_2 : Rule := ⟨"在本省行政区域内从事计量活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_43fb2cfbb66b_2 (e : Evidence) :
    review check_43fb2cfbb66b_2 e = .unmet ↔ gap check_43fb2cfbb66b_2 e :=
  gap_iff check_43fb2cfbb66b_2 e
example : tests check_43fb2cfbb66b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第三条（节选）　在灌区范围内从事水利工程建设、管理、保护和涉及水利工程的各项建设活动以及取水、用水的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_8b6d3b098901_3 : Rule := ⟨"在灌区范围内从事水利工程建设、管理、保护和涉及水利工程的各项建设活动以及取水、用水的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8b6d3b098901_3 (e : Evidence) :
    review check_8b6d3b098901_3 e = .unmet ↔ gap check_8b6d3b098901_3 e :=
  gap_iff check_8b6d3b098901_3 e
example : tests check_8b6d3b098901_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第二条（节选）　本省行政区域内从事道路运输经营、道路运输相关业务及其管理活动，应当遵守本条例。
遵守执行核对
-/
def check_27675f8628bd_2 : Rule := ⟨"本省行政区域内从事道路运输经营、道路运输相关业务及其管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_27675f8628bd_2 (e : Evidence) :
    review check_27675f8628bd_2 e = .unmet ↔ gap check_27675f8628bd_2 e :=
  gap_iff check_27675f8628bd_2 e
example : tests check_27675f8628bd_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第二条（节选）　本省行政区域内的邮政设施建设、邮政普遍服务、快递业务以及监督管理活动，应当遵守本条例。
遵守执行核对
-/
def check_16f0dc247c9c_2 : Rule := ⟨"本省行政区域内的邮政设施建设、邮政普遍服务、快递业务以及监督管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_16f0dc247c9c_2 (e : Evidence) :
    review check_16f0dc247c9c_2 e = .unmet ↔ gap check_16f0dc247c9c_2 e :=
  gap_iff check_16f0dc247c9c_2 e
example : tests check_16f0dc247c9c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第二条（节选）　本省行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩的生产经营活动以及对其实施监督管理，应当遵守本条例。
遵守执行核对
-/
def check_b335a1bc4d0c_2 : Rule := ⟨"本省行政区域内食品小作坊、小餐饮、小食杂店和食品小摊贩的生产经营活动以及对其实施监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b335a1bc4d0c_2 (e : Evidence) :
    review check_b335a1bc4d0c_2 e = .unmet ↔ gap check_b335a1bc4d0c_2 e :=
  gap_iff check_b335a1bc4d0c_2 e
example : tests check_b335a1bc4d0c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第二条（节选）　在鄱阳湖生态经济区范围内从事影响环境的生产、经营、建设、旅游、科学研究、管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_ec50cc93b5b7_2 : Rule := ⟨"在鄱阳湖生态经济区范围内从事影响环境的生产、经营、建设、旅游、科学研究、管理等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ec50cc93b5b7_2 (e : Evidence) :
    review check_ec50cc93b5b7_2 e = .unmet ↔ gap check_ec50cc93b5b7_2 e :=
  gap_iff check_ec50cc93b5b7_2 e
example : tests check_ec50cc93b5b7_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

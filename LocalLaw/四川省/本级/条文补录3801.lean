import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第三十五条（节选）　农民专业合作社发展种植业、养殖业应当符合国家耕地保护政策。
符合要求核对
-/
def check_9c84d3cee64d_35 : Rule := ⟨"农民专业合作社发展种植业、养殖业", none, .matchRule, "国家耕地保护政策",
    "国家耕地保护政策", [], none⟩
theorem rule_9c84d3cee64d_35 (e : Evidence) :
    review check_9c84d3cee64d_35 e = .unmet ↔ gap check_9c84d3cee64d_35 e :=
  gap_iff check_9c84d3cee64d_35 e
example : tests check_9c84d3cee64d_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十四条（节选）　承包农民集体所有的荒山、荒地、荒滩，应当遵守《中华人民共和国农村土地承包法》等有关法律、法规的规定。
遵守执行核对
-/
def check_151546df6503_24 : Rule := ⟨"承包农民集体所有的荒山、荒地、荒滩，", none, .observe, "《中华人民共和国农村土地承包法》等有关法律、法规的规定",
    "《中华人民共和国农村土地承包法》等有关法律、法规的规定", [], none⟩
theorem rule_151546df6503_24 (e : Evidence) :
    review check_151546df6503_24 e = .unmet ↔ gap check_151546df6503_24 e :=
  gap_iff check_151546df6503_24 e
example : tests check_151546df6503_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第二十七条（节选）　企业或者主管部门应当依照国家规定通知相关工会参加劳动条件、安全卫生设施的设计审查、竣工验收工作。
依规办理核对
-/
def check_77dc3832dd4d_27 : Rule := ⟨"企业或者主管部门", none, .applyRule, "国家规定",
    "国家规定", [], some "通知相关工会参加劳动条件、安全卫生设施的设计审查、竣工验收工作"⟩
theorem rule_77dc3832dd4d_27 (e : Evidence) :
    review check_77dc3832dd4d_27 e = .unmet ↔ gap check_77dc3832dd4d_27 e :=
  gap_iff check_77dc3832dd4d_27 e
example : tests check_77dc3832dd4d_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第二条（节选）　在四川省行政区域内从事母婴保健服务活动的机构及其人员应当遵守本实施办法。
遵守执行核对
-/
def check_9d360930a176_2 : Rule := ⟨"在四川省行政区域内从事母婴保健服务活动的机构及其人员", none, .observe, "本实施办法",
    "本实施办法", [], none⟩
theorem rule_9d360930a176_2 (e : Evidence) :
    review check_9d360930a176_2 e = .unmet ↔ gap check_9d360930a176_2 e :=
  gap_iff check_9d360930a176_2 e
example : tests check_9d360930a176_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第二条（节选）　在四川省行政区域内从事水土保持及相关活动应当遵守《中华人民共和国水土保持法》和本实施办法。
遵守执行核对
-/
def check_6442fbee8fb4_2 : Rule := ⟨"在四川省行政区域内从事水土保持及相关活动", none, .observe, "《中华人民共和国水土保持法》和本实施办法",
    "《中华人民共和国水土保持法》和本实施办法", [], none⟩
theorem rule_6442fbee8fb4_2 (e : Evidence) :
    review check_6442fbee8fb4_2 e = .unmet ↔ gap check_6442fbee8fb4_2 e :=
  gap_iff check_6442fbee8fb4_2 e
example : tests check_6442fbee8fb4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二条（节选）　在本省行政区域内的一切水域（含宜渔稻田）、滩涂从事养殖、采捕水生动物、水生植物等渔业活动，必须遵守本办法。
遵守执行核对
-/
def check_9fa4ccb2e777_2 : Rule := ⟨"在本省行政区域内的一切水域（含宜渔稻田）、滩涂从事养殖、采捕水生动物、水生植物等渔业活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_9fa4ccb2e777_2 (e : Evidence) :
    review check_9fa4ccb2e777_2 e = .unmet ↔ gap check_9fa4ccb2e777_2 e :=
  gap_iff check_9fa4ccb2e777_2 e
example : tests check_9fa4ccb2e777_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第二条（节选）　在本省行政区域内从事矿产资源勘探和矿山设计、建设、生产、闭坑等矿产资源开采活动及矿山安全监督和管理，必须遵守《中华人民共和国矿山安全法》、《中华人民共和国矿山安全法实施条例》和本办法。
遵守执行核对
-/
def check_c96271d04ce1_2 : Rule := ⟨"在本省行政区域内从事矿产资源勘探和矿山设计、建设、生产、闭坑等矿产资源开采活动及矿山安全监督和管理，", some "本省行政区域内", .observe, "《中华人民共和国矿山安全法》、《中华人民共和国矿山安全法实施条例》和本办法",
    "《中华人民共和国矿山安全法》、《中华人民共和国矿山安全法实施条例》和本办法", [], none⟩
theorem rule_c96271d04ce1_2 (e : Evidence) :
    review check_c96271d04ce1_2 e = .unmet ↔ gap check_c96271d04ce1_2 e :=
  gap_iff check_c96271d04ce1_2 e
example : tests check_c96271d04ce1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二条（节选）　在四川省行政区域内从事草原的规划、保护、修复、利用和管理活动，必须遵守《中华人民共和国草原法》和本实施办法。
遵守执行核对
-/
def check_ab01a316147c_2 : Rule := ⟨"在四川省行政区域内从事草原的规划、保护、修复、利用和管理活动，", none, .observe, "《中华人民共和国草原法》和本实施办法",
    "《中华人民共和国草原法》和本实施办法", [], none⟩
theorem rule_ab01a316147c_2 (e : Evidence) :
    review check_ab01a316147c_2 e = .unmet ↔ gap check_ab01a316147c_2 e :=
  gap_iff check_ab01a316147c_2 e
example : tests check_ab01a316147c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第二条（节选）　四川省行政区域内的地方各级人民政府及其相关部门和车辆驾驶人、行人、乘车人、车辆所有人、车辆管理人以及与道路交通活动有关的单位与个人，应当遵守本实施办法。
遵守执行核对
-/
def check_89eb25c392be_2 : Rule := ⟨"四川省行政区域内的地方各级人民政府及其相关部门和车辆驾驶人、行人、乘车人、车辆所有人、车辆管理人以及与道路交通活动有关的单位与个人，", none, .observe, "本实施办法",
    "本实施办法", [], none⟩
theorem rule_89eb25c392be_2 (e : Evidence) :
    review check_89eb25c392be_2 e = .unmet ↔ gap check_89eb25c392be_2 e :=
  gap_iff check_89eb25c392be_2 e
example : tests check_89eb25c392be_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第二条（节选）　在四川省行政区域内举行集会、游行、示威，应当遵守本办法。
遵守执行核对
-/
def check_0e2e798f30d7_2 : Rule := ⟨"在四川省行政区域内举行集会、游行、示威，", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_0e2e798f30d7_2 (e : Evidence) :
    review check_0e2e798f30d7_2 e = .unmet ↔ gap check_0e2e798f30d7_2 e :=
  gap_iff check_0e2e798f30d7_2 e
example : tests check_0e2e798f30d7_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第三条（节选）　在四川省行政区域内从事中医药活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_269e820c5cf3_3 : Rule := ⟨"在四川省行政区域内从事中医药活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_269e820c5cf3_3 (e : Evidence) :
    review check_269e820c5cf3_3 e = .unmet ↔ gap check_269e820c5cf3_3 e :=
  gap_iff check_269e820c5cf3_3 e
example : tests check_269e820c5cf3_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十一条（节选）　生产、销售的产品或者其包装上的标识应当符合《中华人民共和国产品质量法》第二十七条、第二十八条的规定和国家关于产品标识、标志的其他规定。
符合要求核对
-/
def check_cbb4cd943c9c_21 : Rule := ⟨"生产、销售的产品或者其包装上的标识", none, .matchRule, "《中华人民共和国产品质量法》第二十七条、第二十八条的规定和国家关于产品标识、标志的其他规定",
    "《中华人民共和国产品质量法》第二十七条、第二十八条的规定和国家关于产品标识、标志的其他规定", [], none⟩
theorem rule_cbb4cd943c9c_21 (e : Evidence) :
    review check_cbb4cd943c9c_21 e = .unmet ↔ gap check_cbb4cd943c9c_21 e :=
  gap_iff check_cbb4cd943c9c_21 e
example : tests check_cbb4cd943c9c_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266268fe1063
原文节选
第十一条（节选）　常务委员会组成人员在常务委员会的各种会议上，应当遵守常务委员会议事规则和其他有关规定。
遵守执行核对
-/
def check_33c9f98c0d95_11 : Rule := ⟨"常务委员会组成人员在常务委员会的各种会议上，", none, .observe, "常务委员会议事规则和其他有关规定",
    "常务委员会议事规则和其他有关规定", [], none⟩
theorem rule_33c9f98c0d95_11 (e : Evidence) :
    review check_33c9f98c0d95_11 e = .unmet ↔ gap check_33c9f98c0d95_11 e :=
  gap_iff check_33c9f98c0d95_11 e
example : tests check_33c9f98c0d95_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三条（节选）　人民调解应当遵循平等自愿、合法合理、及时便民、诚实信用、尊重当事人诉讼权利的原则。
原则适用核对
-/
def check_93e482a949c5_3 : Rule := ⟨"人民调解", none, .principle, "平等自愿、合法合理、及时便民、诚实信用、尊重当事人诉讼权利的原则",
    "平等自愿、合法合理、及时便民、诚实信用、尊重当事人诉讼权利的原则", [], none⟩
theorem rule_93e482a949c5_3 (e : Evidence) :
    review check_93e482a949c5_3 e = .unmet ↔ gap check_93e482a949c5_3 e :=
  gap_iff check_93e482a949c5_3 e
example : tests check_93e482a949c5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二条（节选）　在四川省行政区域内的国家机关、企业、事业单位以及其它组织和个人进行有关价格活动，必须遵守本条例。
遵守执行核对
-/
def check_b18bf3acba7a_2 : Rule := ⟨"在四川省行政区域内的国家机关、企业、事业单位以及其它组织和个人进行有关价格活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b18bf3acba7a_2 (e : Evidence) :
    review check_b18bf3acba7a_2 e = .unmet ↔ gap check_b18bf3acba7a_2 e :=
  gap_iff check_b18bf3acba7a_2 e
example : tests check_b18bf3acba7a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第三条（节选）　企业和企业经营者权益保护工作应当遵循依法、平等、全面、共同参与的原则。
原则适用核对
-/
def check_858059421c4d_3 : Rule := ⟨"企业和企业经营者权益保护工作", none, .principle, "依法、平等、全面、共同参与的原则",
    "依法、平等、全面、共同参与的原则", [], none⟩
theorem rule_858059421c4d_3 (e : Evidence) :
    review check_858059421c4d_3 e = .unmet ↔ gap check_858059421c4d_3 e :=
  gap_iff check_858059421c4d_3 e
example : tests check_858059421c4d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第二条（节选）　凡在四川省行政区域内的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_7cfa0f38d60f_2 : Rule := ⟨"凡在四川省行政区域内的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7cfa0f38d60f_2 (e : Evidence) :
    review check_7cfa0f38d60f_2 e = .unmet ↔ gap check_7cfa0f38d60f_2 e :=
  gap_iff check_7cfa0f38d60f_2 e
example : tests check_7cfa0f38d60f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第三条（节选）　促进川菜发展工作应当坚持政府引导、市场主导、各方参与、传承弘扬、鼓励创新、绿色健康的原则。
原则适用核对
-/
def check_330e0bd7a221_3 : Rule := ⟨"促进川菜发展工作", none, .principle, "政府引导、市场主导、各方参与、传承弘扬、鼓励创新、绿色健康的原则",
    "政府引导、市场主导、各方参与、传承弘扬、鼓励创新、绿色健康的原则", [], none⟩
theorem rule_330e0bd7a221_3 (e : Evidence) :
    review check_330e0bd7a221_3 e = .unmet ↔ gap check_330e0bd7a221_3 e :=
  gap_iff check_330e0bd7a221_3 e
example : tests check_330e0bd7a221_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三条（节选）　农村公路的发展应当遵循统筹规划、因地制宜、安全适用、生态环保、建管养运并重的原则。
原则适用核对
-/
def check_a98e25c936a4_3 : Rule := ⟨"农村公路的发展", none, .principle, "统筹规划、因地制宜、安全适用、生态环保、建管养运并重的原则",
    "统筹规划、因地制宜、安全适用、生态环保、建管养运并重的原则", [], none⟩
theorem rule_a98e25c936a4_3 (e : Evidence) :
    review check_a98e25c936a4_3 e = .unmet ↔ gap check_a98e25c936a4_3 e :=
  gap_iff check_a98e25c936a4_3 e
example : tests check_a98e25c936a4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二条（节选）　凡在四川省行政区域内从事农村机电提灌的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_b6471b7a2ca4_2 : Rule := ⟨"凡在四川省行政区域内从事农村机电提灌的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b6471b7a2ca4_2 (e : Evidence) :
    review check_b6471b7a2ca4_2 e = .unmet ↔ gap check_b6471b7a2ca4_2 e :=
  gap_iff check_b6471b7a2ca4_2 e
example : tests check_b6471b7a2ca4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第四条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_3b792411e3e0_4 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_3b792411e3e0_4 (e : Evidence) :
    review check_3b792411e3e0_4 e = .unmet ↔ gap check_3b792411e3e0_4 e :=
  gap_iff check_3b792411e3e0_4 e
example : tests check_3b792411e3e0_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第三条（节选）　土壤污染防治应当坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则。
原则适用核对
-/
def check_bc2c28dcaf05_3 : Rule := ⟨"土壤污染防治", none, .principle, "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则",
    "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则", [], none⟩
theorem rule_bc2c28dcaf05_3 (e : Evidence) :
    review check_bc2c28dcaf05_3 e = .unmet ↔ gap check_bc2c28dcaf05_3 e :=
  gap_iff check_bc2c28dcaf05_3 e
example : tests check_bc2c28dcaf05_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第三条（节选）　在四川省行政区域内从事区域地质环境、城市地质环境、矿山地质环境、地质遗迹的勘查、评价、监测、利用、保护和地质灾害防治的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_875e9e82cd67_3 : Rule := ⟨"在四川省行政区域内从事区域地质环境、城市地质环境、矿山地质环境、地质遗迹的勘查、评价、监测、利用、保护和地质灾害防治的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_875e9e82cd67_3 (e : Evidence) :
    review check_875e9e82cd67_3 e = .unmet ↔ gap check_875e9e82cd67_3 e :=
  gap_iff check_875e9e82cd67_3 e
example : tests check_875e9e82cd67_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第二条（节选）　四川省行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_8797dac80494_2 : Rule := ⟨"四川省行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8797dac80494_2 (e : Evidence) :
    review check_8797dac80494_2 e = .unmet ↔ gap check_8797dac80494_2 e :=
  gap_iff check_8797dac80494_2 e
example : tests check_8797dac80494_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第五十条（节选）　乡村建设应当坚持村民自治的原则。
原则适用核对
-/
def check_8797dac80494_50 : Rule := ⟨"乡村建设", none, .principle, "村民自治的原则",
    "村民自治的原则", [], none⟩
theorem rule_8797dac80494_50 (e : Evidence) :
    review check_8797dac80494_50 e = .unmet ↔ gap check_8797dac80494_50 e :=
  gap_iff check_8797dac80494_50 e
example : tests check_8797dac80494_50 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二十条（节选）　应急供水水量、水压应当符合城市供水应急预案规定的要求。
符合要求核对
-/
def check_c9d1e62c7bd2_20 : Rule := ⟨"应急供水水量、水压", none, .matchRule, "城市供水应急预案规定的要求",
    "城市供水应急预案规定的要求", [], none⟩
theorem rule_c9d1e62c7bd2_20 (e : Evidence) :
    review check_c9d1e62c7bd2_20 e = .unmet ↔ gap check_c9d1e62c7bd2_20 e :=
  gap_iff check_c9d1e62c7bd2_20 e
example : tests check_c9d1e62c7bd2_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第四条（节选）　大熊猫国家公园保护和管理应当坚持科学规划、依法保护、合理利用、多方参与的原则。
原则适用核对
-/
def check_a918762fe453_4 : Rule := ⟨"大熊猫国家公园保护和管理", none, .principle, "科学规划、依法保护、合理利用、多方参与的原则",
    "科学规划、依法保护、合理利用、多方参与的原则", [], none⟩
theorem rule_a918762fe453_4 (e : Evidence) :
    review check_a918762fe453_4 e = .unmet ↔ gap check_a918762fe453_4 e :=
  gap_iff check_a918762fe453_4 e
example : tests check_a918762fe453_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第六条（节选）　大熊猫国家公园所在地县级以上地方人民政府有关部门应当按照各自职责共同做好大熊猫国家公园保护和管理相关工作。
依规办理核对
-/
def check_a918762fe453_6 : Rule := ⟨"大熊猫国家公园所在地县级以上地方人民政府有关部门", none, .applyRule, "各自职责",
    "各自职责", [], some "共同做好大熊猫国家公园保护和管理相关工作"⟩
theorem rule_a918762fe453_6 (e : Evidence) :
    review check_a918762fe453_6 e = .unmet ↔ gap check_a918762fe453_6 e :=
  gap_iff check_a918762fe453_6 e
example : tests check_a918762fe453_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第三条（节选）　在四川省行政区域内从事天然林保护、管理和资源利用等活动，必须遵守本条例。
遵守执行核对
-/
def check_0b15e21c1158_3 : Rule := ⟨"在四川省行政区域内从事天然林保护、管理和资源利用等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0b15e21c1158_3 (e : Evidence) :
    review check_0b15e21c1158_3 e = .unmet ↔ gap check_0b15e21c1158_3 e :=
  gap_iff check_0b15e21c1158_3 e
example : tests check_0b15e21c1158_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第四条（节选）　生产经营单位及其从业人员必须遵守安全生产法律、法规、规章、标准、规范、作业规程以及安全技术措施等相关规定。
遵守执行核对
-/
def check_57de30009e03_4 : Rule := ⟨"生产经营单位及其从业人员", none, .observe, "安全生产法律、法规、规章、标准、规范、作业规程以及安全技术措施等相关规定",
    "安全生产法律、法规、规章、标准、规范、作业规程以及安全技术措施等相关规定", [], none⟩
theorem rule_57de30009e03_4 (e : Evidence) :
    review check_57de30009e03_4 e = .unmet ↔ gap check_57de30009e03_4 e :=
  gap_iff check_57de30009e03_4 e
example : tests check_57de30009e03_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十六条（节选）　安全设备、系统和装置的设计、制造、安装、使用、检测、维修、改造和报废，应当符合国家标准或者行业标准。
符合要求核对
-/
def check_57de30009e03_36 : Rule := ⟨"安全设备、系统和装置的设计、制造、安装、使用、检测、维修、改造和报废，", none, .matchRule, "国家标准或者行业标准",
    "国家标准或者行业标准", [], none⟩
theorem rule_57de30009e03_36 (e : Evidence) :
    review check_57de30009e03_36 e = .unmet ↔ gap check_57de30009e03_36 e :=
  gap_iff check_57de30009e03_36 e
example : tests check_57de30009e03_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第二条（节选）　在四川省行政区域内从事建筑活动的当事人应当遵守本条例。
遵守执行核对
-/
def check_c7d575a98049_2 : Rule := ⟨"在四川省行政区域内从事建筑活动的当事人", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c7d575a98049_2 (e : Evidence) :
    review check_c7d575a98049_2 e = .unmet ↔ gap check_c7d575a98049_2 e :=
  gap_iff check_c7d575a98049_2 e
example : tests check_c7d575a98049_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第七条（节选）　技术交易活动应当遵循合法、自愿、平等、诚实信用的原则。
原则适用核对
-/
def check_fa9f1e9728de_7 : Rule := ⟨"技术交易活动", none, .principle, "合法、自愿、平等、诚实信用的原则",
    "合法、自愿、平等、诚实信用的原则", [], none⟩
theorem rule_fa9f1e9728de_7 (e : Evidence) :
    review check_fa9f1e9728de_7 e = .unmet ↔ gap check_fa9f1e9728de_7 e :=
  gap_iff check_fa9f1e9728de_7 e
example : tests check_fa9f1e9728de_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十三条（节选）　编制村、集镇建设规划，必须符合公路、河道、管线等有关法律、法规的规定。
符合要求核对
-/
def check_2ae89507143a_13 : Rule := ⟨"编制村、集镇建设规划，", none, .matchRule, "公路、河道、管线等有关法律、法规的规定",
    "公路、河道、管线等有关法律、法规的规定", [], none⟩
theorem rule_2ae89507143a_13 (e : Evidence) :
    review check_2ae89507143a_13 e = .unmet ↔ gap check_2ae89507143a_13 e :=
  gap_iff check_2ae89507143a_13 e
example : tests check_2ae89507143a_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二条（节选）　在四川省行政区域内从事气象灾害的预防、监测、预报、预警和应急处置等防御活动，应当遵守本条例。
遵守执行核对
-/
def check_4be96bf117c6_2 : Rule := ⟨"在四川省行政区域内从事气象灾害的预防、监测、预报、预警和应急处置等防御活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4be96bf117c6_2 (e : Evidence) :
    review check_4be96bf117c6_2 e = .unmet ↔ gap check_4be96bf117c6_2 e :=
  gap_iff check_4be96bf117c6_2 e
example : tests check_4be96bf117c6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第十五条（节选）　从事旅客运输、危险货物运输或者大件货物运输的船舶，应当按照国家和省的有关规定安装、使用船舶安全监控装置。
依规办理核对
-/
def check_034771c40f9d_15 : Rule := ⟨"从事旅客运输、危险货物运输或者大件货物运输的船舶，", none, .applyRule, "国家和省的有关规定",
    "国家和省的有关规定", [], some "安装、使用船舶安全监控装置"⟩
theorem rule_034771c40f9d_15 (e : Evidence) :
    review check_034771c40f9d_15 e = .unmet ↔ gap check_034771c40f9d_15 e :=
  gap_iff check_034771c40f9d_15 e
example : tests check_034771c40f9d_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第三条（节选）　水利工程管理应当坚持统一管理和分级管理相结合、专业管理和群众管理相结合的原则。
原则适用核对
-/
def check_1ef748246169_3 : Rule := ⟨"水利工程管理", none, .principle, "统一管理和分级管理相结合、专业管理和群众管理相结合的原则",
    "统一管理和分级管理相结合、专业管理和群众管理相结合的原则", [], none⟩
theorem rule_1ef748246169_3 (e : Evidence) :
    review check_1ef748246169_3 e = .unmet ↔ gap check_1ef748246169_3 e :=
  gap_iff check_1ef748246169_3 e
example : tests check_1ef748246169_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第二条（节选）　在本省行政区域内从事水文活动及其相关管理工作，应当遵守本条例。
遵守执行核对
-/
def check_4a58e0a5b1a2_2 : Rule := ⟨"在本省行政区域内从事水文活动及其相关管理工作，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4a58e0a5b1a2_2 (e : Evidence) :
    review check_4a58e0a5b1a2_2 e = .unmet ↔ gap check_4a58e0a5b1a2_2 e :=
  gap_iff check_4a58e0a5b1a2_2 e
example : tests check_4a58e0a5b1a2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第二条（节选）　在本省行政区域内从事对自然地理要素或者地表人工设施的形状、大小、空间位置及其属性等进行测定、采集、表述，对获取的数据、信息、成果进行处理和提供以及相关管理的活动，应当遵守本条例。
遵守执行核对
-/
def check_1e26ca2df728_2 : Rule := ⟨"在本省行政区域内从事对自然地理要素或者地表人工设施的形状、大小、空间位置及其属性等进行测定、采集、表述，对获取的数据、信息、成果进行处理和提供以及相关管理的活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1e26ca2df728_2 (e : Evidence) :
    review check_1e26ca2df728_2 e = .unmet ↔ gap check_1e26ca2df728_2 e :=
  gap_iff check_1e26ca2df728_2 e
example : tests check_1e26ca2df728_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第三条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本条例。
遵守执行核对
-/
def check_4ba3cd5029e6_3 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4ba3cd5029e6_3 (e : Evidence) :
    review check_4ba3cd5029e6_3 e = .unmet ↔ gap check_4ba3cd5029e6_3 e :=
  gap_iff check_4ba3cd5029e6_3 e
example : tests check_4ba3cd5029e6_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第三条（节选）　燃气工作应当坚持统筹规划、保障安全、便民利民、确保供应、规范服务、节能环保、智能高效和建管并重的原则。
原则适用核对
-/
def check_ce5c5d4d2554_3 : Rule := ⟨"燃气工作", none, .principle, "统筹规划、保障安全、便民利民、确保供应、规范服务、节能环保、智能高效和建管并重的原则",
    "统筹规划、保障安全、便民利民、确保供应、规范服务、节能环保、智能高效和建管并重的原则", [], none⟩
theorem rule_ce5c5d4d2554_3 (e : Evidence) :
    review check_ce5c5d4d2554_3 e = .unmet ↔ gap check_ce5c5d4d2554_3 e :=
  gap_iff check_ce5c5d4d2554_3 e
example : tests check_ce5c5d4d2554_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第三十条（节选）　编制或者调整土地利用总体规划、城乡规划、环境保护规划、林地保护利用规划、水土保持规划等规划，应当遵守生态保护红线的规定。
遵守执行核对
-/
def check_e344322d1fe5_30 : Rule := ⟨"编制或者调整土地利用总体规划、城乡规划、环境保护规划、林地保护利用规划、水土保持规划等规划，", none, .observe, "生态保护红线的规定",
    "生态保护红线的规定", [], none⟩
theorem rule_e344322d1fe5_30 (e : Evidence) :
    review check_e344322d1fe5_30 e = .unmet ↔ gap check_e344322d1fe5_30 e :=
  gap_iff check_e344322d1fe5_30 e
example : tests check_e344322d1fe5_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第四条（节选）　发展现代农业园区应当遵循政府引导、主体多元、农户参与、市场运作、绿色生态、创新驱动、科学管理的原则。
原则适用核对
-/
def check_2bb447e90871_4 : Rule := ⟨"发展现代农业园区", none, .principle, "政府引导、主体多元、农户参与、市场运作、绿色生态、创新驱动、科学管理的原则",
    "政府引导、主体多元、农户参与、市场运作、绿色生态、创新驱动、科学管理的原则", [], none⟩
theorem rule_2bb447e90871_4 (e : Evidence) :
    review check_2bb447e90871_4 e = .unmet ↔ gap check_2bb447e90871_4 e :=
  gap_iff check_2bb447e90871_4 e
example : tests check_2bb447e90871_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第十一条（节选）　编写规划的生态环境影响篇章或者说明、生态环境影响报告书，应当符合国家规划生态环境影响评价技术导则的要求。
符合要求核对
-/
def check_138321ee86d2_11 : Rule := ⟨"编写规划的生态环境影响篇章或者说明、生态环境影响报告书，", none, .matchRule, "国家规划生态环境影响评价技术导则的要求",
    "国家规划生态环境影响评价技术导则的要求", [], none⟩
theorem rule_138321ee86d2_11 (e : Evidence) :
    review check_138321ee86d2_11 e = .unmet ↔ gap check_138321ee86d2_11 e :=
  gap_iff check_138321ee86d2_11 e
example : tests check_138321ee86d2_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第三条（节选）　电梯安全工作应当遵循安全第一、预防为主、权责明确、多元共治、便民高效的原则。
原则适用核对
-/
def check_435a94e3f23a_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、多元共治、便民高效的原则",
    "安全第一、预防为主、权责明确、多元共治、便民高效的原则", [], none⟩
theorem rule_435a94e3f23a_3 (e : Evidence) :
    review check_435a94e3f23a_3 e = .unmet ↔ gap check_435a94e3f23a_3 e :=
  gap_iff check_435a94e3f23a_3 e
example : tests check_435a94e3f23a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第二条（节选）　在四川省行政区域内勘查、开采矿产资源，必须遵守本条例。
遵守执行核对
-/
def check_0f49f4e0d995_2 : Rule := ⟨"在四川省行政区域内勘查、开采矿产资源，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0f49f4e0d995_2 (e : Evidence) :
    review check_0f49f4e0d995_2 e = .unmet ↔ gap check_0f49f4e0d995_2 e :=
  gap_iff check_0f49f4e0d995_2 e
example : tests check_0f49f4e0d995_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二条（节选）　四川省行政区域内的国家机关、社会团体、企业、事业单位、其他组织和个人，必须遵守国家统计法律、行政法规和本条例。
遵守执行核对
-/
def check_931a7814ace7_2 : Rule := ⟨"四川省行政区域内的国家机关、社会团体、企业、事业单位、其他组织和个人，", none, .observe, "国家统计法律、行政法规和本条例",
    "国家统计法律、行政法规和本条例", [], none⟩
theorem rule_931a7814ace7_2 (e : Evidence) :
    review check_931a7814ace7_2 e = .unmet ↔ gap check_931a7814ace7_2 e :=
  gap_iff check_931a7814ace7_2 e
example : tests check_931a7814ace7_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第二条（节选）　凡在四川省行政区域内的单位和个人都必须遵守本条例。
遵守执行核对
-/
def check_1da57659e7a6_2 : Rule := ⟨"凡在四川省行政区域内的单位和个人都", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1da57659e7a6_2 (e : Evidence) :
    review check_1da57659e7a6_2 e = .unmet ↔ gap check_1da57659e7a6_2 e :=
  gap_iff check_1da57659e7a6_2 e
example : tests check_1da57659e7a6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第六条（节选）　每年春、秋两季为全省开展绿化活动的季节，各地应当根据当地的自然气候条件适时开展绿化活动。
办理依据核对
-/
def check_1da57659e7a6_6 : Rule := ⟨"每年春、秋两季为全省开展绿化活动的季节，各地", none, .basedOn, "当地的自然气候条件",
    "当地的自然气候条件", [], some "适时开展绿化活动"⟩
theorem rule_1da57659e7a6_6 (e : Evidence) :
    review check_1da57659e7a6_6 e = .unmet ↔ gap check_1da57659e7a6_6 e :=
  gap_iff check_1da57659e7a6_6 e
example : tests check_1da57659e7a6_6 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第二条（节选）　本省行政区域内从事邮政业规划、服务、建设、管理及其相关的活动，接受邮政服务，应当遵守本条例。
遵守执行核对
-/
def check_128215ca4c03_2 : Rule := ⟨"本省行政区域内从事邮政业规划、服务、建设、管理及其相关的活动，接受邮政服务，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_128215ca4c03_2 (e : Evidence) :
    review check_128215ca4c03_2 e = .unmet ↔ gap check_128215ca4c03_2 e :=
  gap_iff check_128215ca4c03_2 e
example : tests check_128215ca4c03_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第三条（节选）　凡在四川境内长江流域进行生产建设和其它社会活动的单位和个人，都必须遵守本条例。
遵守执行核对
-/
def check_7a3dcbde77b3_3 : Rule := ⟨"凡在四川境内长江流域进行生产建设和其它社会活动的单位和个人，都", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7a3dcbde77b3_3 (e : Evidence) :
    review check_7a3dcbde77b3_3 e = .unmet ↔ gap check_7a3dcbde77b3_3 e :=
  gap_iff check_7a3dcbde77b3_3 e
example : tests check_7a3dcbde77b3_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第四条（节选）　长江流域各江河的开发利用，必须符合水源涵养保护的要求。
符合要求核对
-/
def check_7a3dcbde77b3_4 : Rule := ⟨"长江流域各江河的开发利用，", none, .matchRule, "水源涵养保护的要求",
    "水源涵养保护的要求", [], none⟩
theorem rule_7a3dcbde77b3_4 (e : Evidence) :
    review check_7a3dcbde77b3_4 e = .unmet ↔ gap check_7a3dcbde77b3_4 e :=
  gap_iff check_7a3dcbde77b3_4 e
example : tests check_7a3dcbde77b3_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二条（节选）　凡在四川省长江防护林体系建设总体规划区内从事长江防护林体系规划、建设、保护、管理和经营利用活动，必须遵守本条例。
遵守执行核对
-/
def check_e5ac3e7d973e_2 : Rule := ⟨"凡在四川省长江防护林体系建设总体规划区内从事长江防护林体系规划、建设、保护、管理和经营利用活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e5ac3e7d973e_2 (e : Evidence) :
    review check_e5ac3e7d973e_2 e = .unmet ↔ gap check_e5ac3e7d973e_2 e :=
  gap_iff check_e5ac3e7d973e_2 e
example : tests check_e5ac3e7d973e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第三条（节选）　预算审查监督应当坚持依法实施、全面规范、公开透明、突出重点、注重实效的原则。
原则适用核对
-/
def check_d224da2c6165_3 : Rule := ⟨"预算审查监督", none, .principle, "依法实施、全面规范、公开透明、突出重点、注重实效的原则",
    "依法实施", ["全面规范", "公开透明", "突出重点", "注重实效"], none⟩
theorem rule_d224da2c6165_3 (e : Evidence) :
    review check_d224da2c6165_3 e = .unmet ↔ gap check_d224da2c6165_3 e :=
  gap_iff check_d224da2c6165_3 e
example : tests check_d224da2c6165_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

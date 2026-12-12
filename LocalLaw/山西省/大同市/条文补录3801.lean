import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第二条（节选）　云冈石窟的保护、利用和管理以及在云冈石窟保护范围内游览、考察或者进行其他活动，应当遵守本条例。
遵守执行核对
-/
def check_200a2db448db_2 : Rule := ⟨"云冈石窟的保护、利用和管理以及在云冈石窟保护范围内游览、考察或者进行其他活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_200a2db448db_2 (e : Evidence) :
    review check_200a2db448db_2 e = .unmet ↔ gap check_200a2db448db_2 e :=
  gap_iff check_200a2db448db_2 e
example : tests check_200a2db448db_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第三条（节选）　地方立法应当遵循立法法和山西省地方立法条例确立的基本原则。
原则适用核对
-/
def check_96651660d287_3 : Rule := ⟨"地方立法", none, .principle, "立法法和山西省地方立法条例确立的基本原则",
    "立法法和山西省地方立法条例确立的基本原则", [], none⟩
theorem rule_96651660d287_3 (e : Evidence) :
    review check_96651660d287_3 e = .unmet ↔ gap check_96651660d287_3 e :=
  gap_iff check_96651660d287_3 e
example : tests check_96651660d287_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，必须遵守本条例。
遵守执行核对
-/
def check_f61218c63b89_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f61218c63b89_2 (e : Evidence) :
    review check_f61218c63b89_2 e = .unmet ↔ gap check_f61218c63b89_2 e :=
  gap_iff check_f61218c63b89_2 e
example : tests check_f61218c63b89_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第二条（节选）　在本市行政区域内从事城市供水工作的单位和使用城市供水的用户，应当遵守本条例。
遵守执行核对
-/
def check_5134dad0058b_2 : Rule := ⟨"在本市行政区域内从事城市供水工作的单位和使用城市供水的用户，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5134dad0058b_2 (e : Evidence) :
    review check_5134dad0058b_2 e = .unmet ↔ gap check_5134dad0058b_2 e :=
  gap_iff check_5134dad0058b_2 e
example : tests check_5134dad0058b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第三条（节选）　城市绿化应当坚持政府主导、社会参与、生态优先、科学规划、因地制宜、建管并重的原则。
原则适用核对
-/
def check_5b060620975d_3 : Rule := ⟨"城市绿化", none, .principle, "政府主导、社会参与、生态优先、科学规划、因地制宜、建管并重的原则",
    "政府主导、社会参与、生态优先、科学规划、因地制宜、建管并重的原则", [], none⟩
theorem rule_5b060620975d_3 (e : Evidence) :
    review check_5b060620975d_3 e = .unmet ↔ gap check_5b060620975d_3 e :=
  gap_iff check_5b060620975d_3 e
example : tests check_5b060620975d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第二条（节选）　在本市城市规划区内使用公共设施供水及自建设施供水的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_f0669015943f_2 : Rule := ⟨"在本市城市规划区内使用公共设施供水及自建设施供水的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f0669015943f_2 (e : Evidence) :
    review check_f0669015943f_2 e = .unmet ↔ gap check_f0669015943f_2 e :=
  gap_iff check_f0669015943f_2 e
example : tests check_f0669015943f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第三条（节选）　排水与污水处理应当坚持尊重自然、统筹规划、配套建设、建管并重、保障安全、综合利用的原则。
原则适用核对
-/
def check_81893798a640_3 : Rule := ⟨"排水与污水处理", none, .principle, "尊重自然、统筹规划、配套建设、建管并重、保障安全、综合利用的原则",
    "尊重自然、统筹规划、配套建设、建管并重、保障安全、综合利用的原则", [], none⟩
theorem rule_81893798a640_3 (e : Evidence) :
    review check_81893798a640_3 e = .unmet ↔ gap check_81893798a640_3 e :=
  gap_iff check_81893798a640_3 e
example : tests check_81893798a640_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第八条（节选）　新建、改建、扩建排水设施，应当符合雨水、污水分流规范要求。
符合要求核对
-/
def check_81893798a640_8 : Rule := ⟨"新建、改建、扩建排水设施，", none, .matchRule, "雨水、污水分流规范要求",
    "雨水、污水分流规范要求", [], none⟩
theorem rule_81893798a640_8 (e : Evidence) :
    review check_81893798a640_8 e = .unmet ↔ gap check_81893798a640_8 e :=
  gap_iff check_81893798a640_8 e
example : tests check_81893798a640_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第三条（节选）　在御河流域本市管辖范围从事规划建设、资源开发、生产生活、生态保护和监督管理等有关活动，应当遵守本条例。
遵守执行核对
-/
def check_d55b51104188_3 : Rule := ⟨"在御河流域本市管辖范围从事规划建设、资源开发、生产生活、生态保护和监督管理等有关活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d55b51104188_3 (e : Evidence) :
    review check_d55b51104188_3 e = .unmet ↔ gap check_d55b51104188_3 e :=
  gap_iff check_d55b51104188_3 e
example : tests check_d55b51104188_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第二条（节选）　凡在本市行政区域内从事生产（含改装、组装）、销售、使用、维修车用发动机、机动车排气净化装置和销售机动车燃料活动的单位和个人，以及从事机动车排气污染防治管理工作的相关部门，应当遵守本条例。
遵守执行核对
-/
def check_cdff58aa8f4d_2 : Rule := ⟨"凡在本市行政区域内从事生产（含改装、组装）、销售、使用、维修车用发动机、机动车排气净化装置和销售机动车燃料活动的单位和个人，以及从事机动车排气污染防治管理工作的相关部门，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cdff58aa8f4d_2 (e : Evidence) :
    review check_cdff58aa8f4d_2 e = .unmet ↔ gap check_cdff58aa8f4d_2 e :=
  gap_iff check_cdff58aa8f4d_2 e
example : tests check_cdff58aa8f4d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第十五条（节选）　开发、利用地下水，应当符合地下水功能区划和地下水开采总量控制要求。
符合要求核对
-/
def check_479b0ee48358_15 : Rule := ⟨"开发、利用地下水，", none, .matchRule, "地下水功能区划和地下水开采总量控制要求",
    "地下水功能区划和地下水开采总量控制要求", [], none⟩
theorem rule_479b0ee48358_15 (e : Evidence) :
    review check_479b0ee48358_15 e = .unmet ↔ gap check_479b0ee48358_15 e :=
  gap_iff check_479b0ee48358_15 e
example : tests check_479b0ee48358_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第三条（节选）　海绵城市建设应当遵循生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_f1fbfd5b9a98_3 : Rule := ⟨"海绵城市建设", none, .principle, "生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_f1fbfd5b9a98_3 (e : Evidence) :
    review check_f1fbfd5b9a98_3 e = .unmet ↔ gap check_f1fbfd5b9a98_3 e :=
  gap_iff check_f1fbfd5b9a98_3 e
example : tests check_f1fbfd5b9a98_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第二条（节选）　在本市行政区域内从事煤炭资源勘查、开发利用和保护及其监督管理的单位和个人，应当遵守本办法。
遵守执行核对
-/
def check_a58592d3c24a_2 : Rule := ⟨"在本市行政区域内从事煤炭资源勘查、开发利用和保护及其监督管理的单位和个人，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_a58592d3c24a_2 (e : Evidence) :
    review check_a58592d3c24a_2 e = .unmet ↔ gap check_a58592d3c24a_2 e :=
  gap_iff check_a58592d3c24a_2 e
example : tests check_a58592d3c24a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第三条（节选）　燃煤污染防治，应当坚持生态优先、保障民生、预防为主、规划先行、综合治理、公众参与的原则。
原则适用核对
-/
def check_712ad7bfcee8_3 : Rule := ⟨"燃煤污染防治，", none, .principle, "生态优先、保障民生、预防为主、规划先行、综合治理、公众参与的原则",
    "生态优先、保障民生、预防为主、规划先行、综合治理、公众参与的原则", [], none⟩
theorem rule_712ad7bfcee8_3 (e : Evidence) :
    review check_712ad7bfcee8_3 e = .unmet ↔ gap check_712ad7bfcee8_3 e :=
  gap_iff check_712ad7bfcee8_3 e
example : tests check_712ad7bfcee8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第四条（节选）　生活垃圾分类管理应当遵循政府推动、全民参与、因地制宜、简便易行的原则。
原则适用核对
-/
def check_08e395906c66_4 : Rule := ⟨"生活垃圾分类管理", none, .principle, "政府推动、全民参与、因地制宜、简便易行的原则",
    "政府推动、全民参与、因地制宜、简便易行的原则", [], none⟩
theorem rule_08e395906c66_4 (e : Evidence) :
    review check_08e395906c66_4 e = .unmet ↔ gap check_08e395906c66_4 e :=
  gap_iff check_08e395906c66_4 e
example : tests check_08e395906c66_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

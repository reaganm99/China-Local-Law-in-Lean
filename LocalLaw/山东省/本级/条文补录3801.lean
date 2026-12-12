import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第二条（节选）　在省人民政府批准的东平湖生态保护和高质量发展规划范围内，从事规划建设、保护利用、生产生活以及监督管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_600ca6f4045e_2 : Rule := ⟨"在省人民政府批准的东平湖生态保护和高质量发展规划范围内，从事规划建设、保护利用、生产生活以及监督管理等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_600ca6f4045e_2 (e : Evidence) :
    review check_600ca6f4045e_2 e = .unmet ↔ gap check_600ca6f4045e_2 e :=
  gap_iff check_600ca6f4045e_2 e
example : tests check_600ca6f4045e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第二条（节选）　在本省行政区域内实施义务教育及从事相关活动，应当遵守本条例。
遵守执行核对
-/
def check_98ff8c4e68c3_2 : Rule := ⟨"在本省行政区域内实施义务教育及从事相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_98ff8c4e68c3_2 (e : Evidence) :
    review check_98ff8c4e68c3_2 e = .unmet ↔ gap check_98ff8c4e68c3_2 e :=
  gap_iff check_98ff8c4e68c3_2 e
example : tests check_98ff8c4e68c3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第三条（节选）　人力资源市场活动应当遵循合法、诚信、公开、平等的原则。
原则适用核对
-/
def check_f5bceec54f28_3 : Rule := ⟨"人力资源市场活动", none, .principle, "合法、诚信、公开、平等的原则",
    "合法、诚信、公开、平等的原则", [], none⟩
theorem rule_f5bceec54f28_3 (e : Evidence) :
    review check_f5bceec54f28_3 e = .unmet ↔ gap check_f5bceec54f28_3 e :=
  gap_iff check_f5bceec54f28_3 e
example : tests check_f5bceec54f28_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第二条（节选）　在本省行政区域内从事人工影响天气活动，应当遵守本条例。
遵守执行核对
-/
def check_15bfaf706842_2 : Rule := ⟨"在本省行政区域内从事人工影响天气活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_15bfaf706842_2 (e : Evidence) :
    review check_15bfaf706842_2 e = .unmet ↔ gap check_15bfaf706842_2 e :=
  gap_iff check_15bfaf706842_2 e
example : tests check_15bfaf706842_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第十三条（节选）　常务委员会组成人员在常务委员会的各种会议上，应当遵守议事规则和其他有关程序性规定。
遵守执行核对
-/
def check_5938445851bf_13 : Rule := ⟨"常务委员会组成人员在常务委员会的各种会议上，", none, .observe, "议事规则和其他有关程序性规定",
    "议事规则和其他有关程序性规定", [], none⟩
theorem rule_5938445851bf_13 (e : Evidence) :
    review check_5938445851bf_13 e = .unmet ↔ gap check_5938445851bf_13 e :=
  gap_iff check_5938445851bf_13 e
example : tests check_5938445851bf_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第三条（节选）　凡在本省行政区域内从事农业技术推广和应用活动的单位和个人都必须遵守本条例。
遵守执行核对
-/
def check_207bebde888f_3 : Rule := ⟨"凡在本省行政区域内从事农业技术推广和应用活动的单位和个人都", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_207bebde888f_3 (e : Evidence) :
    review check_207bebde888f_3 e = .unmet ↔ gap check_207bebde888f_3 e :=
  gap_iff check_207bebde888f_3 e
example : tests check_207bebde888f_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第二条（节选）　在本省行政区域内从事农业机械化促进工作及其他相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_5717aae8232a_2 : Rule := ⟨"在本省行政区域内从事农业机械化促进工作及其他相关活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5717aae8232a_2 (e : Evidence) :
    review check_5717aae8232a_2 e = .unmet ↔ gap check_5717aae8232a_2 e :=
  gap_iff check_5717aae8232a_2 e
example : tests check_5717aae8232a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第二十七条（节选）　解除和终止劳动合同应当符合法定的条件和程序。
符合要求核对
-/
def check_7912c8cb29ce_27 : Rule := ⟨"解除和终止劳动合同", none, .matchRule, "法定的条件和程序",
    "法定的条件和程序", [], none⟩
theorem rule_7912c8cb29ce_27 (e : Evidence) :
    review check_7912c8cb29ce_27 e = .unmet ↔ gap check_7912c8cb29ce_27 e :=
  gap_iff check_7912c8cb29ce_27 e
example : tests check_7912c8cb29ce_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第三条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_bd37acf5fbc1_3 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_bd37acf5fbc1_3 (e : Evidence) :
    review check_bd37acf5fbc1_3 e = .unmet ↔ gap check_bd37acf5fbc1_3 e :=
  gap_iff check_bd37acf5fbc1_3 e
example : tests check_bd37acf5fbc1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第二条（节选）　在南四湖流域开展污染防治、生态保护和修复，以及从事各类生产生活、开发建设等活动，应当遵守本条例。
遵守执行核对
-/
def check_00050e7e710a_2 : Rule := ⟨"在南四湖流域开展污染防治、生态保护和修复，以及从事各类生产生活、开发建设等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_00050e7e710a_2 (e : Evidence) :
    review check_00050e7e710a_2 e = .unmet ↔ gap check_00050e7e710a_2 e :=
  gap_iff check_00050e7e710a_2 e
example : tests check_00050e7e710a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障、监察、民政、安全生产监督管理、财政、审计、教育、卫生计划生育等有关部门和履行国有资产出资人职责的机构应当按照各自职责，做好本条例的实施工作。
依规办理核对
-/
def check_fedf9fe73e64_5 : Rule := ⟨"县级以上人民政府人力资源社会保障、监察、民政、安全生产监督管理、财政、审计、教育、卫生计划生育等有关部门和履行国有资产出资人职责的机构", none, .applyRule, "各自职责",
    "各自职责", [], some "做好本条例的实施工作"⟩
theorem rule_fedf9fe73e64_5 (e : Evidence) :
    review check_fedf9fe73e64_5 e = .unmet ↔ gap check_fedf9fe73e64_5 e :=
  gap_iff check_fedf9fe73e64_5 e
example : tests check_fedf9fe73e64_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第三条（节选）　凡在本省行政区域口岸从事交通运输、检查检验、对外贸易、船舶代理、货运代理、仓储转运、涉外服务、公证鉴定、对外索赔、装卸理货、宣传接待及出入境等活动的所有单位（简称口岸单位）和个人，均必须遵守本条例。
遵守执行核对
-/
def check_f9bad2dc8c42_3 : Rule := ⟨"凡在本省行政区域口岸从事交通运输、检查检验、对外贸易、船舶代理、货运代理、仓储转运、涉外服务、公证鉴定、对外索赔、装卸理货、宣传接待及出入境等活动的所有单位（简称口岸单位）和个人，均", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f9bad2dc8c42_3 (e : Evidence) :
    review check_f9bad2dc8c42_3 e = .unmet ↔ gap check_f9bad2dc8c42_3 e :=
  gap_iff check_f9bad2dc8c42_3 e
example : tests check_f9bad2dc8c42_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二条（节选）　在本省行政区域内从事商品房销售及商品房销售管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_7ee3cbba4920_2 : Rule := ⟨"在本省行政区域内从事商品房销售及商品房销售管理等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7ee3cbba4920_2 (e : Evidence) :
    review check_7ee3cbba4920_2 e = .unmet ↔ gap check_7ee3cbba4920_2 e :=
  gap_iff check_7ee3cbba4920_2 e
example : tests check_7ee3cbba4920_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第二条（节选）　在本省行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，应当遵守本条例。
遵守执行核对
-/
def check_7633544400d9_2 : Rule := ⟨"在本省行政区域内制定和实施城乡规划，在规划区内进行各项建设活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7633544400d9_2 (e : Evidence) :
    review check_7633544400d9_2 e = .unmet ↔ gap check_7633544400d9_2 e :=
  gap_iff check_7633544400d9_2 e
example : tests check_7633544400d9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十条（节选）　国有土地使用权划拨或者出让、转让应当符合城乡规划。
符合要求核对
-/
def check_7633544400d9_40 : Rule := ⟨"国有土地使用权划拨或者出让、转让", none, .matchRule, "城乡规划",
    "城乡规划", [], none⟩
theorem rule_7633544400d9_40 (e : Evidence) :
    review check_7633544400d9_40 e = .unmet ↔ gap check_7633544400d9_40 e :=
  gap_iff check_7633544400d9_40 e
example : tests check_7633544400d9_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第二条（节选）　在本省城市、县的城区城镇开发边界内进行城市建设和从事城市建设管理活动，应当遵守本条例。
遵守执行核对
-/
def check_64e2ab4459f9_2 : Rule := ⟨"在本省城市、县的城区城镇开发边界内进行城市建设和从事城市建设管理活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_64e2ab4459f9_2 (e : Evidence) :
    review check_64e2ab4459f9_2 e = .unmet ↔ gap check_64e2ab4459f9_2 e :=
  gap_iff check_64e2ab4459f9_2 e
example : tests check_64e2ab4459f9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第四十七条（节选）　对列入全省重点建设项目名单的大数据项目，省人民政府应当根据国土空间规划优先保障其建设用地。
办理依据核对
-/
def check_039a7bf182e0_47 : Rule := ⟨"对列入全省重点建设项目名单的大数据项目，省人民政府", none, .basedOn, "国土空间规划",
    "国土空间规划", [], some "优先保障其建设用地"⟩
theorem rule_039a7bf182e0_47 (e : Evidence) :
    review check_039a7bf182e0_47 e = .unmet ↔ gap check_039a7bf182e0_47 e :=
  gap_iff check_039a7bf182e0_47 e
example : tests check_039a7bf182e0_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十一条（节选）　大型宗教活动举办地的乡镇人民政府、街道办事处和县级以上人民政府有关部门，应当依据各自职责实施必要的管理和指导。
依规办理核对
-/
def check_7c497a7af6eb_41 : Rule := ⟨"大型宗教活动举办地的乡镇人民政府、街道办事处和县级以上人民政府有关部门，", none, .applyRule, "各自职责",
    "各自职责", [], some "实施必要的管理和指导"⟩
theorem rule_7c497a7af6eb_41 (e : Evidence) :
    review check_7c497a7af6eb_41 e = .unmet ↔ gap check_7c497a7af6eb_41 e :=
  gap_iff check_7c497a7af6eb_41 e
example : tests check_7c497a7af6eb_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位和个人，必须遵守本办法。
遵守执行核对
-/
def check_ff7f1656ee46_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位和个人，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_ff7f1656ee46_2 (e : Evidence) :
    review check_ff7f1656ee46_2 e = .unmet ↔ gap check_ff7f1656ee46_2 e :=
  gap_iff check_ff7f1656ee46_2 e
example : tests check_ff7f1656ee46_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第二条（节选）　在我省管辖范围内从事水产养殖、增殖和捕捞水生动物、水生植物等渔业活动及与渔业有关活动的单位和个人，必须遵守本办法。
遵守执行核对
-/
def check_18009cbf8e22_2 : Rule := ⟨"在我省管辖范围内从事水产养殖、增殖和捕捞水生动物、水生植物等渔业活动及与渔业有关活动的单位和个人，", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_18009cbf8e22_2 (e : Evidence) :
    review check_18009cbf8e22_2 e = .unmet ↔ gap check_18009cbf8e22_2 e :=
  gap_iff check_18009cbf8e22_2 e
example : tests check_18009cbf8e22_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第二条（节选）　在本省行政区域内从事煤炭生产、经营活动，必须遵守本办法。
遵守执行核对
-/
def check_f44f060c38a5_2 : Rule := ⟨"在本省行政区域内从事煤炭生产、经营活动，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_f44f060c38a5_2 (e : Evidence) :
    review check_f44f060c38a5_2 e = .unmet ↔ gap check_f44f060c38a5_2 e :=
  gap_iff check_f44f060c38a5_2 e
example : tests check_f44f060c38a5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第二条（节选）　凡在本省行政区域内从事矿产资源开采活动的单位和个人，必须遵守《矿山安全法》和本办法。
遵守执行核对
-/
def check_79f283f17670_2 : Rule := ⟨"凡在本省行政区域内从事矿产资源开采活动的单位和个人，", some "本省行政区域内", .observe, "《矿山安全法》和本办法",
    "《矿山安全法》和本办法", [], none⟩
theorem rule_79f283f17670_2 (e : Evidence) :
    review check_79f283f17670_2 e = .unmet ↔ gap check_79f283f17670_2 e :=
  gap_iff check_79f283f17670_2 e
example : tests check_79f283f17670_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二条（节选）　本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，都应当遵守本办法。
遵守执行核对
-/
def check_f8d99323e4e3_2 : Rule := ⟨"本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，都", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_f8d99323e4e3_2 (e : Evidence) :
    review check_f8d99323e4e3_2 e = .unmet ↔ gap check_f8d99323e4e3_2 e :=
  gap_iff check_f8d99323e4e3_2 e
example : tests check_f8d99323e4e3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第二十四条（节选）　居住建筑安装的用热计量装置应当满足分户计量的要求。
符合要求核对
-/
def check_0962f592862f_24 : Rule := ⟨"居住建筑安装的用热计量装置", none, .matchRule, "分户计量的要求",
    "分户计量的要求", [], none⟩
theorem rule_0962f592862f_24 (e : Evidence) :
    review check_0962f592862f_24 e = .unmet ↔ gap check_0962f592862f_24 e :=
  gap_iff check_0962f592862f_24 e
example : tests check_0962f592862f_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第四条（节选）　气象灾害防御工作，应当遵循预防为主、防治结合、统筹规划、分级负责的原则。
原则适用核对
-/
def check_be091daf549b_4 : Rule := ⟨"气象灾害防御工作，", none, .principle, "预防为主、防治结合、统筹规划、分级负责的原则",
    "预防为主、防治结合、统筹规划、分级负责的原则", [], none⟩
theorem rule_be091daf549b_4 (e : Evidence) :
    review check_be091daf549b_4 e = .unmet ↔ gap check_be091daf549b_4 e :=
  gap_iff check_be091daf549b_4 e
example : tests check_be091daf549b_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第三条（节选）　治理货物运输车辆超限超载工作应当坚持政府领导、部门联动、综合治理、源头管控与通行监管相结合的原则。
原则适用核对
-/
def check_766ff4c17d8e_3 : Rule := ⟨"治理货物运输车辆超限超载工作", none, .principle, "政府领导、部门联动、综合治理、源头管控与通行监管相结合的原则",
    "政府领导、部门联动、综合治理、源头管控与通行监管相结合的原则", [], none⟩
theorem rule_766ff4c17d8e_3 (e : Evidence) :
    review check_766ff4c17d8e_3 e = .unmet ↔ gap check_766ff4c17d8e_3 e :=
  gap_iff check_766ff4c17d8e_3 e
example : tests check_766ff4c17d8e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第二条（节选）　在本省行政区域内从事与测绘地理信息相关的活动，应当遵守本条例。
遵守执行核对
-/
def check_c01ec17fe3ce_2 : Rule := ⟨"在本省行政区域内从事与测绘地理信息相关的活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c01ec17fe3ce_2 (e : Evidence) :
    review check_c01ec17fe3ce_2 e = .unmet ↔ gap check_c01ec17fe3ce_2 e :=
  gap_iff check_c01ec17fe3ce_2 e
example : tests check_c01ec17fe3ce_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第二条（节选）　经营者为消费者提供商品或者服务，应当遵守本条例。
遵守执行核对
-/
def check_4ff885f9e29d_2 : Rule := ⟨"经营者为消费者提供商品或者服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4ff885f9e29d_2 (e : Evidence) :
    review check_4ff885f9e29d_2 e = .unmet ↔ gap check_4ff885f9e29d_2 e :=
  gap_iff check_4ff885f9e29d_2 e
example : tests check_4ff885f9e29d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第二十一条（节选）　高层住宅等建筑物应当按照消防技术标准配置火灾探测报警器以及必要的逃生缓降器、逃生梯、自救呼吸器等装置。
依规办理核对
-/
def check_ca9dd422bfcd_21 : Rule := ⟨"高层住宅等建筑物", none, .applyRule, "消防技术标准",
    "消防技术标准", [], some "配置火灾探测报警器以及必要的逃生缓降器、逃生梯、自救呼吸器等装置"⟩
theorem rule_ca9dd422bfcd_21 (e : Evidence) :
    review check_ca9dd422bfcd_21 e = .unmet ↔ gap check_ca9dd422bfcd_21 e :=
  gap_iff check_ca9dd422bfcd_21 e
example : tests check_ca9dd422bfcd_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第二十二条（节选）　直接从湖泊取水的单位和个人，应当按照取水许可管理权限依法办理取水许可。
依规办理核对
-/
def check_b88a6d440bb4_22 : Rule := ⟨"直接从湖泊取水的单位和个人，", none, .applyRule, "取水许可管理权限",
    "取水许可管理权限", [], some "依法办理取水许可"⟩
theorem rule_b88a6d440bb4_22 (e : Evidence) :
    review check_b88a6d440bb4_22 e = .unmet ↔ gap check_b88a6d440bb4_22 e :=
  gap_iff check_b88a6d440bb4_22 e
example : tests check_b88a6d440bb4_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第三条（节选）　老年教育应当坚持政府主导、社会参与、面向基层、规范发展的原则。
原则适用核对
-/
def check_eee2441a15a0_3 : Rule := ⟨"老年教育", none, .principle, "政府主导、社会参与、面向基层、规范发展的原则",
    "政府主导、社会参与、面向基层、规范发展的原则", [], none⟩
theorem rule_eee2441a15a0_3 (e : Evidence) :
    review check_eee2441a15a0_3 e = .unmet ↔ gap check_eee2441a15a0_3 e :=
  gap_iff check_eee2441a15a0_3 e
example : tests check_eee2441a15a0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第三条（节选）　在本省行政区域内开发、利用能源以及从事节能相关管理活动，应当遵守本条例。
遵守执行核对
-/
def check_62624f09fc8b_3 : Rule := ⟨"在本省行政区域内开发、利用能源以及从事节能相关管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_62624f09fc8b_3 (e : Evidence) :
    review check_62624f09fc8b_3 e = .unmet ↔ gap check_62624f09fc8b_3 e :=
  gap_iff check_62624f09fc8b_3 e
example : tests check_62624f09fc8b_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第二条（节选）　在本省行政区域内开展行政执法监督工作，应当遵守本条例。
遵守执行核对
-/
def check_127d0f78f220_2 : Rule := ⟨"在本省行政区域内开展行政执法监督工作，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_127d0f78f220_2 (e : Evidence) :
    review check_127d0f78f220_2 e = .unmet ↔ gap check_127d0f78f220_2 e :=
  gap_iff check_127d0f78f220_2 e
example : tests check_127d0f78f220_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第九条（节选）　制造、修理、销售的计量器具的计量性能，应当符合计量检定规程和计量技术规范的要求；
符合要求核对
-/
def check_aa7b921a7565_9 : Rule := ⟨"制造、修理、销售的计量器具的计量性能，", none, .matchRule, "计量检定规程和计量技术规范的要求",
    "计量检定规程和计量技术规范的要求", [], none⟩
theorem rule_aa7b921a7565_9 (e : Evidence) :
    review check_aa7b921a7565_9 e = .unmet ↔ gap check_aa7b921a7565_9 e :=
  gap_iff check_aa7b921a7565_9 e
example : tests check_aa7b921a7565_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第十二条（节选）　境内外企业及其他经济组织和个人在保税港区投资、设立企业，应当符合保税港区产业发展目录和布局要求。
符合要求核对
-/
def check_39e54b726faf_12 : Rule := ⟨"境内外企业及其他经济组织和个人在保税港区投资、设立企业，", none, .matchRule, "保税港区产业发展目录和布局要求",
    "保税港区产业发展目录和布局要求", [], none⟩
theorem rule_39e54b726faf_12 (e : Evidence) :
    review check_39e54b726faf_12 e = .unmet ↔ gap check_39e54b726faf_12 e :=
  gap_iff check_39e54b726faf_12 e
example : tests check_39e54b726faf_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依照本条例和上级人民政府确定的职责，做好食品小作坊、小餐饮和食品摊点的相关监督管理与服务工作。
依规办理核对
-/
def check_9ca261700e48_4 : Rule := ⟨"乡镇人民政府、街道办事处", none, .applyRule, "本条例和上级人民政府确定的职责",
    "本条例和上级人民政府确定的职责", [], some "做好食品小作坊、小餐饮和食品摊点的相关监督管理与服务工作"⟩
theorem rule_9ca261700e48_4 (e : Evidence) :
    review check_9ca261700e48_4 e = .unmet ↔ gap check_9ca261700e48_4 e :=
  gap_iff check_9ca261700e48_4 e
example : tests check_9ca261700e48_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第十五条（节选）　进入高新区的企业和项目应当符合发展高新技术产业的方向或者要求。
符合要求核对
-/
def check_320154dd1bad_15 : Rule := ⟨"进入高新区的企业和项目", none, .matchRule, "发展高新技术产业的方向或者要求",
    "发展高新技术产业的方向或者要求", [], none⟩
theorem rule_320154dd1bad_15 (e : Evidence) :
    review check_320154dd1bad_15 e = .unmet ↔ gap check_320154dd1bad_15 e :=
  gap_iff check_320154dd1bad_15 e
example : tests check_320154dd1bad_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

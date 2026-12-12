import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第四条（节选）　人事争议处理应当遵循合法、公正、及时的原则。
原则适用核对
-/
def check_5182caef76ce_4 : Rule := ⟨"人事争议处理", none, .principle, "合法、公正、及时的原则",
    "合法、公正、及时的原则", [], none⟩
theorem rule_5182caef76ce_4 (e : Evidence) :
    review check_5182caef76ce_4 e = .unmet ↔ gap check_5182caef76ce_4 e :=
  gap_iff check_5182caef76ce_4 e
example : tests check_5182caef76ce_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第二条（节选）　在本省行政区域内从事人工影响天气活动，应当遵守本条例。
遵守执行核对
-/
def check_a6343aa00a7a_2 : Rule := ⟨"在本省行政区域内从事人工影响天气活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a6343aa00a7a_2 (e : Evidence) :
    review check_a6343aa00a7a_2 e = .unmet ↔ gap check_a6343aa00a7a_2 e :=
  gap_iff check_a6343aa00a7a_2 e
example : tests check_a6343aa00a7a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第三条（节选）　人工影响天气工作应当遵循政府主导、统筹协调、以人为本、服务发展、科技引领、安全规范的原则。
原则适用核对
-/
def check_a6343aa00a7a_3 : Rule := ⟨"人工影响天气工作", none, .principle, "政府主导、统筹协调、以人为本、服务发展、科技引领、安全规范的原则",
    "政府主导、统筹协调、以人为本、服务发展、科技引领、安全规范的原则", [], none⟩
theorem rule_a6343aa00a7a_3 (e : Evidence) :
    review check_a6343aa00a7a_3 e = .unmet ↔ gap check_a6343aa00a7a_3 e :=
  gap_iff check_a6343aa00a7a_3 e
example : tests check_a6343aa00a7a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第十五条（节选）　新建水泥生产企业或者水泥生产线，应当按照散装水泥发放能力达百分之七十以上的要求，进行设计和同步建设。
依规办理核对
-/
def check_c40d9fef15ef_15 : Rule := ⟨"新建水泥生产企业或者水泥生产线，", none, .applyRule, "散装水泥发放能力达百分之七十以上的要求",
    "散装水泥发放能力达百分之七十以上的要求", [], some "进行设计和同步建设"⟩
theorem rule_c40d9fef15ef_15 (e : Evidence) :
    review check_c40d9fef15ef_15 e = .unmet ↔ gap check_c40d9fef15ef_15 e :=
  gap_iff check_c40d9fef15ef_15 e
example : tests check_c40d9fef15ef_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第六条（节选）　茶叶产区县级以上地方人民政府应当根据国家相关政策和本条例，制定促进茶产业发展的优惠政策和具体措施；
办理依据核对
-/
def check_f3dcf22360fa_6 : Rule := ⟨"茶叶产区县级以上地方人民政府", none, .basedOn, "国家相关政策和本条例",
    "国家相关政策和本条例", [], some "制定促进茶产业发展的优惠政策和具体措施"⟩
theorem rule_f3dcf22360fa_6 (e : Evidence) :
    review check_f3dcf22360fa_6 e = .unmet ↔ gap check_f3dcf22360fa_6 e :=
  gap_iff check_f3dcf22360fa_6 e
example : tests check_f3dcf22360fa_6 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第四条（节选）　华侨投资必须遵守国家的法律、法规。
遵守执行核对
-/
def check_00e72ec6a4c3_4 : Rule := ⟨"华侨投资", none, .observe, "国家的法律、法规",
    "国家的法律、法规", [], none⟩
theorem rule_00e72ec6a4c3_4 (e : Evidence) :
    review check_00e72ec6a4c3_4 e = .unmet ↔ gap check_00e72ec6a4c3_4 e :=
  gap_iff check_00e72ec6a4c3_4 e
example : tests check_00e72ec6a4c3_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第三条（节选）　农业机械管理应当坚持加强服务、严格管理、保障安全、促进生产、提高效益的原则。
原则适用核对
-/
def check_258f51bbffcd_3 : Rule := ⟨"农业机械管理", none, .principle, "加强服务、严格管理、保障安全、促进生产、提高效益的原则",
    "加强服务", ["严格管理", "保障安全", "促进生产", "提高效益"], none⟩
theorem rule_258f51bbffcd_3 (e : Evidence) :
    review check_258f51bbffcd_3 e = .unmet ↔ gap check_258f51bbffcd_3 e :=
  gap_iff check_258f51bbffcd_3 e
example : tests check_258f51bbffcd_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第二十五条（节选）　农业机械作业应当符合有关农业机械作业质量标准或者服务方与用户约定的标准。
符合要求核对
-/
def check_258f51bbffcd_25 : Rule := ⟨"农业机械作业", none, .matchRule, "有关农业机械作业质量标准或者服务方与用户约定的标准",
    "有关农业机械作业质量标准或者服务方与用户约定的标准", [], none⟩
theorem rule_258f51bbffcd_25 (e : Evidence) :
    review check_258f51bbffcd_25 e = .unmet ↔ gap check_258f51bbffcd_25 e :=
  gap_iff check_258f51bbffcd_25 e
example : tests check_258f51bbffcd_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第三条（节选）　在本省行政区域内从事与农业生态环境有关的生产、生活、经营、科研和其他活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_c793095b1b84_3 : Rule := ⟨"在本省行政区域内从事与农业生态环境有关的生产、生活、经营、科研和其他活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c793095b1b84_3 (e : Evidence) :
    review check_c793095b1b84_3 e = .unmet ↔ gap check_c793095b1b84_3 e :=
  gap_iff check_c793095b1b84_3 e
example : tests check_c793095b1b84_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第十四条（节选）　用作肥料或者土壤改良剂的污泥、城镇垃圾，必须符合国家有关控制标准。
符合要求核对
-/
def check_c793095b1b84_14 : Rule := ⟨"用作肥料或者土壤改良剂的污泥、城镇垃圾，", none, .matchRule, "国家有关控制标准",
    "国家有关控制标准", [], none⟩
theorem rule_c793095b1b84_14 (e : Evidence) :
    review check_c793095b1b84_14 e = .unmet ↔ gap check_c793095b1b84_14 e :=
  gap_iff check_c793095b1b84_14 e
example : tests check_c793095b1b84_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第三条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_adcfa1acd905_3 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_adcfa1acd905_3 (e : Evidence) :
    review check_adcfa1acd905_3 e = .unmet ↔ gap check_adcfa1acd905_3 e :=
  gap_iff check_adcfa1acd905_3 e
example : tests check_adcfa1acd905_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三条（节选）　土地权利的取得、设定、变更、终止等，必须依照本条例的规定进行登记。
依规办理核对
-/
def check_2e6325da2d62_3 : Rule := ⟨"土地权利的取得、设定、变更、终止等，", none, .applyRule, "本条例的规定",
    "本条例的规定", [], some "进行登记"⟩
theorem rule_2e6325da2d62_3 (e : Evidence) :
    review check_2e6325da2d62_3 e = .unmet ↔ gap check_2e6325da2d62_3 e :=
  gap_iff check_2e6325da2d62_3 e
example : tests check_2e6325da2d62_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三条（节选）　城乡生活垃圾管理应当遵循政府主导、全民参与、城乡统筹、属地管理、因地制宜、分类处理的原则。
原则适用核对
-/
def check_d29a035b8004_3 : Rule := ⟨"城乡生活垃圾管理", none, .principle, "政府主导、全民参与、城乡统筹、属地管理、因地制宜、分类处理的原则",
    "政府主导、全民参与、城乡统筹、属地管理、因地制宜、分类处理的原则", [], none⟩
theorem rule_d29a035b8004_3 (e : Evidence) :
    review check_d29a035b8004_3 e = .unmet ↔ gap check_d29a035b8004_3 e :=
  gap_iff check_d29a035b8004_3 e
example : tests check_d29a035b8004_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二条（节选）　在本省城市内，一切单位和个人都必须遵守本办法。
遵守执行核对
-/
def check_a67a2579b4a4_2 : Rule := ⟨"在本省城市内，一切单位和个人都", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_a67a2579b4a4_2 (e : Evidence) :
    review check_a67a2579b4a4_2 e = .unmet ↔ gap check_a67a2579b4a4_2 e :=
  gap_iff check_a67a2579b4a4_2 e
example : tests check_a67a2579b4a4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第三条（节选）　在本省城市规划区范围内国有土地上原有房屋和新建房屋产权的取得、设定、变更、终止，必须依照本条例的规定办理登记。
依规办理核对
-/
def check_ce545c71258e_3 : Rule := ⟨"在本省城市规划区范围内国有土地上原有房屋和新建房屋产权的取得、设定、变更、终止，", none, .applyRule, "本条例的规定",
    "本条例的规定", [], some "办理登记"⟩
theorem rule_ce545c71258e_3 (e : Evidence) :
    review check_ce545c71258e_3 e = .unmet ↔ gap check_ce545c71258e_3 e :=
  gap_iff check_ce545c71258e_3 e
example : tests check_ce545c71258e_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_6b6067f62677_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6b6067f62677_2 (e : Evidence) :
    review check_6b6067f62677_2 e = .unmet ↔ gap check_6b6067f62677_2 e :=
  gap_iff check_6b6067f62677_2 e
example : tests check_6b6067f62677_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第二十七条（节选）　地方各级人民政府规划和建设基础设施、开展城市更新、推进新城等重点区域建设，应当按照相关规定配建保护妇女隐私、满足妇女需要的公共厕所和母婴室等公共设施。
依规办理核对
-/
def check_6b6067f62677_27 : Rule := ⟨"地方各级人民政府规划和建设基础设施、开展城市更新、推进新城等重点区域建设，", none, .applyRule, "相关规定",
    "相关规定", [], some "配建保护妇女隐私、满足妇女需要的公共厕所和母婴室等公共设施"⟩
theorem rule_6b6067f62677_27 (e : Evidence) :
    review check_6b6067f62677_27 e = .unmet ↔ gap check_6b6067f62677_27 e :=
  gap_iff check_6b6067f62677_27 e
example : tests check_6b6067f62677_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第十七条（节选）　国家机关工作人员、教师、医务人员、编辑、记者、汉字字幕制作人员、校对人员、学生以及从事印章、牌匾、广告制作等工作的文案人员的汉字应用水平，应当符合国家相应的规定。
符合要求核对
-/
def check_7c0a4edf3beb_17 : Rule := ⟨"国家机关工作人员、教师、医务人员、编辑、记者、汉字字幕制作人员、校对人员、学生以及从事印章、牌匾、广告制作等工作的文案人员的汉字应用水平，", none, .matchRule, "国家相应的规定",
    "国家相应的规定", [], none⟩
theorem rule_7c0a4edf3beb_17 (e : Evidence) :
    review check_7c0a4edf3beb_17 e = .unmet ↔ gap check_7c0a4edf3beb_17 e :=
  gap_iff check_7c0a4edf3beb_17 e
example : tests check_7c0a4edf3beb_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第二条（节选）　在本省行政区域内制定和实施城乡规划，在规划区内进行建设活动，必须遵守《中华人民共和国城乡规划法》和本办法。
遵守执行核对
-/
def check_8bb9819fece5_2 : Rule := ⟨"在本省行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本省行政区域内", .observe, "《中华人民共和国城乡规划法》和本办法",
    "《中华人民共和国城乡规划法》和本办法", [], none⟩
theorem rule_8bb9819fece5_2 (e : Evidence) :
    review check_8bb9819fece5_2 e = .unmet ↔ gap check_8bb9819fece5_2 e :=
  gap_iff check_8bb9819fece5_2 e
example : tests check_8bb9819fece5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二条（节选）　经营者为消费者提供商品或者服务，应当遵守本办法。
遵守执行核对
-/
def check_daa5c4dc28a9_2 : Rule := ⟨"经营者为消费者提供商品或者服务，", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_daa5c4dc28a9_2 (e : Evidence) :
    review check_daa5c4dc28a9_2 e = .unmet ↔ gap check_daa5c4dc28a9_2 e :=
  gap_iff check_daa5c4dc28a9_2 e
example : tests check_daa5c4dc28a9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第二条（节选）　在本省行政区域内从事矿产资源开采活动，必须遵守矿山安全法和本办法。
遵守执行核对
-/
def check_536d3066d874_2 : Rule := ⟨"在本省行政区域内从事矿产资源开采活动，", some "本省行政区域内", .observe, "矿山安全法和本办法",
    "矿山安全法和本办法", [], none⟩
theorem rule_536d3066d874_2 (e : Evidence) :
    review check_536d3066d874_2 e = .unmet ↔ gap check_536d3066d874_2 e :=
  gap_iff check_536d3066d874_2 e
example : tests check_536d3066d874_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二条（节选）　在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本办法。
遵守执行核对
-/
def check_cfc84faa2a5f_2 : Rule := ⟨"在本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_cfc84faa2a5f_2 (e : Evidence) :
    review check_cfc84faa2a5f_2 e = .unmet ↔ gap check_cfc84faa2a5f_2 e :=
  gap_iff check_cfc84faa2a5f_2 e
example : tests check_cfc84faa2a5f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二条（节选）　在本省行政区域内举行的集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》及其实施条例和本实施办法。
遵守执行核对
-/
def check_1f0192212018_2 : Rule := ⟨"在本省行政区域内举行的集会、游行、示威，", some "本省行政区域内", .observe, "《中华人民共和国集会游行示威法》及其实施条例和本实施办法",
    "《中华人民共和国集会游行示威法》及其实施条例和本实施办法", [], none⟩
theorem rule_1f0192212018_2 (e : Evidence) :
    review check_1f0192212018_2 e = .unmet ↔ gap check_1f0192212018_2 e :=
  gap_iff check_1f0192212018_2 e
example : tests check_1f0192212018_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第三条（节选）　工会劳动法律监督应当遵循依法监督、客观公正、平等协商、依靠群众的原则。
原则适用核对
-/
def check_65c6174df4a3_3 : Rule := ⟨"工会劳动法律监督", none, .principle, "依法监督、客观公正、平等协商、依靠群众的原则",
    "依法监督、客观公正、平等协商、依靠群众的原则", [], none⟩
theorem rule_65c6174df4a3_3 (e : Evidence) :
    review check_65c6174df4a3_3 e = .unmet ↔ gap check_65c6174df4a3_3 e :=
  gap_iff check_65c6174df4a3_3 e
example : tests check_65c6174df4a3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第九条（节选）　处理涉及未成年人事项应当符合保护未成年人隐私权和个人信息的要求。
符合要求核对
-/
def check_db4030f7699c_9 : Rule := ⟨"处理涉及未成年人事项", none, .matchRule, "保护未成年人隐私权和个人信息的要求",
    "保护未成年人隐私权和个人信息的要求", [], none⟩
theorem rule_db4030f7699c_9 (e : Evidence) :
    review check_db4030f7699c_9 e = .unmet ↔ gap check_db4030f7699c_9 e :=
  gap_iff check_db4030f7699c_9 e
example : tests check_db4030f7699c_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第三条（节选）　林权登记应当遵循公开、及时、准确、便民的原则。
原则适用核对
-/
def check_b1c0ba6a5e92_3 : Rule := ⟨"林权登记", none, .principle, "公开、及时、准确、便民的原则",
    "公开、及时、准确、便民的原则", [], none⟩
theorem rule_b1c0ba6a5e92_3 (e : Evidence) :
    review check_b1c0ba6a5e92_3 e = .unmet ↔ gap check_b1c0ba6a5e92_3 e :=
  gap_iff check_b1c0ba6a5e92_3 e
example : tests check_b1c0ba6a5e92_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第二条（节选）　本省行政区域内的机关、团体、企业事业单位和其他组织以及公民，在档案管理活动中应当遵守本条例。
遵守执行核对
-/
def check_e1e500a7f7be_2 : Rule := ⟨"本省行政区域内的机关、团体、企业事业单位和其他组织以及公民，在档案管理活动中", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e1e500a7f7be_2 (e : Evidence) :
    review check_e1e500a7f7be_2 e = .unmet ↔ gap check_e1e500a7f7be_2 e :=
  gap_iff check_e1e500a7f7be_2 e
example : tests check_e1e500a7f7be_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第五条（节选）　武夷山世界遗产的保护，必须坚持依法保护、科学管理、加强监督、永续利用的原则。
原则适用核对
-/
def check_0bc4ca759e9e_5 : Rule := ⟨"武夷山世界遗产的保护，", none, .principle, "依法保护、科学管理、加强监督、永续利用的原则",
    "依法保护", ["科学管理", "加强监督", "永续利用"], none⟩
theorem rule_0bc4ca759e9e_5 (e : Evidence) :
    review check_0bc4ca759e9e_5 e = .unmet ↔ gap check_0bc4ca759e9e_5 e :=
  gap_iff check_0bc4ca759e9e_5 e
example : tests check_0bc4ca759e9e_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第二条（节选）　在本省行政区域及其毗邻海域从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究等活动，应当遵守本条例。
遵守执行核对
-/
def check_3ff2f7382de5_2 : Rule := ⟨"在本省行政区域及其毗邻海域从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3ff2f7382de5_2 (e : Evidence) :
    review check_3ff2f7382de5_2 e = .unmet ↔ gap check_3ff2f7382de5_2 e :=
  gap_iff check_3ff2f7382de5_2 e
example : tests check_3ff2f7382de5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第二条（节选）　在本省行政区域内开展水土保持工作，以及从事可能造成水土流失的自然资源开发利用、生产建设和其他活动，应当遵守本条例。
遵守执行核对
-/
def check_2b2492101078_2 : Rule := ⟨"在本省行政区域内开展水土保持工作，以及从事可能造成水土流失的自然资源开发利用、生产建设和其他活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2b2492101078_2 (e : Evidence) :
    review check_2b2492101078_2 e = .unmet ↔ gap check_2b2492101078_2 e :=
  gap_iff check_2b2492101078_2 e
example : tests check_2b2492101078_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第三条（节选）　水污染防治应当遵循预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
原则适用核对
-/
def check_b68f96ee18c7_3 : Rule := ⟨"水污染防治", none, .principle, "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则",
    "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", [], none⟩
theorem rule_b68f96ee18c7_3 (e : Evidence) :
    review check_b68f96ee18c7_3 e = .unmet ↔ gap check_b68f96ee18c7_3 e :=
  gap_iff check_b68f96ee18c7_3 e
example : tests check_b68f96ee18c7_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第二十二条（节选）　车辆路面动态检测技术监控设备应当符合相关国家标准或者行业标准。
符合要求核对
-/
def check_a068e8f87dec_22 : Rule := ⟨"车辆路面动态检测技术监控设备", none, .matchRule, "相关国家标准或者行业标准",
    "相关国家标准或者行业标准", [], none⟩
theorem rule_a068e8f87dec_22 (e : Evidence) :
    review check_a068e8f87dec_22 e = .unmet ↔ gap check_a068e8f87dec_22 e :=
  gap_iff check_a068e8f87dec_22 e
example : tests check_a068e8f87dec_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二条（节选）　在本省行政区域内从事测绘地理信息活动，应当遵守本条例。
遵守执行核对
-/
def check_5ca802163610_2 : Rule := ⟨"在本省行政区域内从事测绘地理信息活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5ca802163610_2 (e : Evidence) :
    review check_5ca802163610_2 e = .unmet ↔ gap check_5ca802163610_2 e :=
  gap_iff check_5ca802163610_2 e
example : tests check_5ca802163610_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二条（节选）　在本省行政区域毗邻海域内从事航行、勘探、开发、生产、旅游、科学研究及其他活动，或者在沿海陆域内从事影响本省行政区域毗邻海域的海洋环境活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_827a225daf50_2 : Rule := ⟨"在本省行政区域毗邻海域内从事航行、勘探、开发、生产、旅游、科学研究及其他活动，或者在沿海陆域内从事影响本省行政区域毗邻海域的海洋环境活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_827a225daf50_2 (e : Evidence) :
    review check_827a225daf50_2 e = .unmet ↔ gap check_827a225daf50_2 e :=
  gap_iff check_827a225daf50_2 e
example : tests check_827a225daf50_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第四十九条（节选）　生产和销售的燃气燃烧器具及配件、燃气泄漏报警和切断装置等相关产品，应当符合国家有关标准或者强制性产品认证要求。
符合要求核对
-/
def check_1289ae3a3fe4_49 : Rule := ⟨"生产和销售的燃气燃烧器具及配件、燃气泄漏报警和切断装置等相关产品，", none, .matchRule, "国家有关标准或者强制性产品认证要求",
    "国家有关标准或者强制性产品认证要求", [], none⟩
theorem rule_1289ae3a3fe4_49 (e : Evidence) :
    review check_1289ae3a3fe4_49 e = .unmet ↔ gap check_1289ae3a3fe4_49 e :=
  gap_iff check_1289ae3a3fe4_49 e
example : tests check_1289ae3a3fe4_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第十八条（节选）　已完成环境影响评价的规划中包含具体建设项目的，建设项目环境影响评价的内容应当根据规划的环境影响评价审查意见予以简化。
办理依据核对
-/
def check_476cf185ee3b_18 : Rule := ⟨"已完成环境影响评价的规划中包含具体建设项目的，建设项目环境影响评价的内容", none, .basedOn, "规划的环境影响评价审查意见",
    "规划的环境影响评价审查意见", [], some "予以简化"⟩
theorem rule_476cf185ee3b_18 (e : Evidence) :
    review check_476cf185ee3b_18 e = .unmet ↔ gap check_476cf185ee3b_18 e :=
  gap_iff check_476cf185ee3b_18 e
example : tests check_476cf185ee3b_18 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第二条（节选）　在本省行政区域及其毗邻海域内从事电力设施建设、保护以及供用电秩序维护等相关活动，应当遵守本条例。
遵守执行核对
-/
def check_e3195043a382_2 : Rule := ⟨"在本省行政区域及其毗邻海域内从事电力设施建设、保护以及供用电秩序维护等相关活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e3195043a382_2 (e : Evidence) :
    review check_e3195043a382_2 e = .unmet ↔ gap check_e3195043a382_2 e :=
  gap_iff check_e3195043a382_2 e
example : tests check_e3195043a382_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第三条（节选）　电梯安全工作应当遵循安全第一、预防为主、权责明确、多元共治、便民高效的原则。
原则适用核对
-/
def check_28cf3d04b0e9_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、多元共治、便民高效的原则",
    "安全第一、预防为主、权责明确、多元共治、便民高效的原则", [], none⟩
theorem rule_28cf3d04b0e9_3 (e : Evidence) :
    review check_28cf3d04b0e9_3 e = .unmet ↔ gap check_28cf3d04b0e9_3 e :=
  gap_iff check_28cf3d04b0e9_3 e
example : tests check_28cf3d04b0e9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第二条（节选）　在本省行政区域内从事勘查、开发矿产资源活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_db10386e0afb_2 : Rule := ⟨"在本省行政区域内从事勘查、开发矿产资源活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_db10386e0afb_2 (e : Evidence) :
    review check_db10386e0afb_2 e = .unmet ↔ gap check_db10386e0afb_2 e :=
  gap_iff check_db10386e0afb_2 e
example : tests check_db10386e0afb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第三十八条（节选）　矿山企业在采矿过程中，对矿产储量的圈定、计算和开采应当符合矿床的工业指标。
符合要求核对
-/
def check_db10386e0afb_38 : Rule := ⟨"矿山企业在采矿过程中，对矿产储量的圈定、计算和开采", none, .matchRule, "矿床的工业指标",
    "矿床的工业指标", [], none⟩
theorem rule_db10386e0afb_38 (e : Evidence) :
    review check_db10386e0afb_38 e = .unmet ↔ gap check_db10386e0afb_38 e :=
  gap_iff check_db10386e0afb_38 e
example : tests check_db10386e0afb_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第二十六条（节选）　建设用地面积二万平方米以上的新建民用建筑，应当按照国家和本省有关标准同步建设雨水利用设施。
依规办理核对
-/
def check_86fe564a3c5e_26 : Rule := ⟨"建设用地面积二万平方米以上的新建民用建筑，", none, .applyRule, "国家和本省有关标准",
    "国家和本省有关标准", [], some "同步建设雨水利用设施"⟩
theorem rule_86fe564a3c5e_26 (e : Evidence) :
    review check_86fe564a3c5e_26 e = .unmet ↔ gap check_86fe564a3c5e_26 e :=
  gap_iff check_86fe564a3c5e_26 e
example : tests check_86fe564a3c5e_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第三条（节选）　节能工作应当坚持政府引导、市场运作、科技推动和社会参与的原则。
原则适用核对
-/
def check_d3d7983851b4_3 : Rule := ⟨"节能工作", none, .principle, "政府引导、市场运作、科技推动和社会参与的原则",
    "政府引导、市场运作、科技推动和社会参与的原则", [], none⟩
theorem rule_d3d7983851b4_3 (e : Evidence) :
    review check_d3d7983851b4_3 e = .unmet ↔ gap check_d3d7983851b4_3 e :=
  gap_iff check_d3d7983851b4_3 e
example : tests check_d3d7983851b4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第二十三条（节选）　编制城市详细规划、镇详细规划时，建筑物的布局、形状、朝向、通风和采光等方面应当符合建筑节能的要求。
符合要求核对
-/
def check_d3d7983851b4_23 : Rule := ⟨"编制城市详细规划、镇详细规划时，建筑物的布局、形状、朝向、通风和采光等方面", none, .matchRule, "建筑节能的要求",
    "建筑节能的要求", [], none⟩
theorem rule_d3d7983851b4_23 (e : Evidence) :
    review check_d3d7983851b4_23 e = .unmet ↔ gap check_d3d7983851b4_23 e :=
  gap_iff check_d3d7983851b4_23 e
example : tests check_d3d7983851b4_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第四条（节选）　违法建设处置工作，应当坚持统一领导、属地为主、依法处置、疏堵结合的原则。
原则适用核对
-/
def check_bb9214469b24_4 : Rule := ⟨"违法建设处置工作，", none, .principle, "统一领导、属地为主、依法处置、疏堵结合的原则",
    "统一领导、属地为主、依法处置、疏堵结合的原则", [], none⟩
theorem rule_bb9214469b24_4 (e : Evidence) :
    review check_bb9214469b24_4 e = .unmet ↔ gap check_bb9214469b24_4 e :=
  gap_iff check_bb9214469b24_4 e
example : tests check_bb9214469b24_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第三条（节选）　预算审查监督应当遵循全面规范、聚焦重点、注重实效、公开透明的原则。
原则适用核对
-/
def check_d4eef2272051_3 : Rule := ⟨"预算审查监督", none, .principle, "全面规范、聚焦重点、注重实效、公开透明的原则",
    "全面规范", ["聚焦重点", "注重实效", "公开透明"], none⟩
theorem rule_d4eef2272051_3 (e : Evidence) :
    review check_d4eef2272051_3 e = .unmet ↔ gap check_d4eef2272051_3 e :=
  gap_iff check_d4eef2272051_3 e
example : tests check_d4eef2272051_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第二十七条（节选）　食品经营者贮存或者销售散装食品应当符合法定要求；
符合要求核对
-/
def check_13c31f72871c_27 : Rule := ⟨"食品经营者贮存或者销售散装食品", none, .matchRule, "法定要求",
    "法定要求", [], none⟩
theorem rule_13c31f72871c_27 (e : Evidence) :
    review check_13c31f72871c_27 e = .unmet ↔ gap check_13c31f72871c_27 e :=
  gap_iff check_13c31f72871c_27 e
example : tests check_13c31f72871c_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

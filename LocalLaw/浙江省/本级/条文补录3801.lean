import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第七条（节选）　义乌试验区管委会应当按照协同高效优化的原则综合设置职能机构。
依规办理核对
-/
def check_f257573178d3_7 : Rule := ⟨"义乌试验区管委会", none, .applyRule, "协同高效优化的原则",
    "协同高效优化的原则", [], some "综合设置职能机构"⟩
theorem rule_f257573178d3_7 (e : Evidence) :
    review check_f257573178d3_7 e = .unmet ↔ gap check_f257573178d3_7 e :=
  gap_iff check_f257573178d3_7 e
example : tests check_f257573178d3_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第十七条（节选）　县乡级国土空间总体规划应当根据人口规模变化、区位条件和发展趋势，合理确定集聚建设、整治提升、城郊融合、特色保护、搬迁撤并等村庄类型。
办理依据核对
-/
def check_d8a1775960fc_17 : Rule := ⟨"县乡级国土空间总体规划", none, .basedOn, "人口规模变化、区位条件和发展趋势",
    "人口规模变化、区位条件和发展趋势", [], some "合理确定集聚建设、整治提升、城郊融合、特色保护、搬迁撤并等村庄类型"⟩
theorem rule_d8a1775960fc_17 (e : Evidence) :
    review check_d8a1775960fc_17 e = .unmet ↔ gap check_d8a1775960fc_17 e :=
  gap_iff check_d8a1775960fc_17 e
example : tests check_d8a1775960fc_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第二条（节选）　在本省行政区域内从事产品生产、销售及相关活动和对产品质量实施监督，应当遵守本条例。
遵守执行核对
-/
def check_1987789056d3_2 : Rule := ⟨"在本省行政区域内从事产品生产、销售及相关活动和对产品质量实施监督，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1987789056d3_2 (e : Evidence) :
    review check_1987789056d3_2 e = .unmet ↔ gap check_1987789056d3_2 e :=
  gap_iff check_1987789056d3_2 e
example : tests check_1987789056d3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第十一条（节选）　从事劳务派遣的企业应当按照本条例规定实行民主管理。
依规办理核对
-/
def check_4bce3ffa604a_11 : Rule := ⟨"从事劳务派遣的企业", none, .applyRule, "本条例规定",
    "本条例规定", [], some "实行民主管理"⟩
theorem rule_4bce3ffa604a_11 (e : Evidence) :
    review check_4bce3ffa604a_11 e = .unmet ↔ gap check_4bce3ffa604a_11 e :=
  gap_iff check_4bce3ffa604a_11 e
example : tests check_4bce3ffa604a_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第三条（节选）　全民健身应当坚持因地制宜、形式多样、广泛参与、注重实效、科学文明的原则。
原则适用核对
-/
def check_b7d210d21da6_3 : Rule := ⟨"全民健身", none, .principle, "因地制宜、形式多样、广泛参与、注重实效、科学文明的原则",
    "因地制宜、形式多样、广泛参与、注重实效、科学文明的原则", [], none⟩
theorem rule_b7d210d21da6_3 (e : Evidence) :
    review check_b7d210d21da6_3 e = .unmet ↔ gap check_b7d210d21da6_3 e :=
  gap_iff check_b7d210d21da6_3 e
example : tests check_b7d210d21da6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第十九条（节选）　文化、新闻出版广电、体育等部门应当根据当地群众文化需求和公益性文化单位的实际，明确公益性文化单位向公众提供免费或者优惠的公共文化服务的具体内容、要求和相应激励措施。
办理依据核对
-/
def check_32640ccc1c9a_19 : Rule := ⟨"文化、新闻出版广电、体育等部门", none, .basedOn, "当地群众文化需求和公益性文化单位的实际",
    "当地群众文化需求和公益性文化单位的实际", [], some "明确公益性文化单位向公众提供免费或者优惠的公共文化服务的具体内容、要求和相应激励措施"⟩
theorem rule_32640ccc1c9a_19 (e : Evidence) :
    review check_32640ccc1c9a_19 e = .unmet ↔ gap check_32640ccc1c9a_19 e :=
  gap_iff check_32640ccc1c9a_19 e
example : tests check_32640ccc1c9a_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位和其他组织，应当依照本条例的规定，履行保障军人军属权益的职责和义务。
依规办理核对
-/
def check_bf0e4d708f81_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位和其他组织，", some "本省行政区域内", .applyRule, "本条例的规定",
    "本条例的规定", [], some "履行保障军人军属权益的职责和义务"⟩
theorem rule_bf0e4d708f81_2 (e : Evidence) :
    review check_bf0e4d708f81_2 e = .unmet ↔ gap check_bf0e4d708f81_2 e :=
  gap_iff check_bf0e4d708f81_2 e
example : tests check_bf0e4d708f81_2 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第二条（节选）　本省行政区域内农业机械化的扶持与农业机械的科研开发和推广、质量保障、安全管理、社会化服务等活动，应当遵守本条例。
遵守执行核对
-/
def check_a49a5e793ab8_2 : Rule := ⟨"本省行政区域内农业机械化的扶持与农业机械的科研开发和推广、质量保障、安全管理、社会化服务等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a49a5e793ab8_2 (e : Evidence) :
    review check_a49a5e793ab8_2 e = .unmet ↔ gap check_a49a5e793ab8_2 e :=
  gap_iff check_a49a5e793ab8_2 e
example : tests check_a49a5e793ab8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第二条（节选）　本省行政区域内农村集体资产管理活动，应当遵守本条例。
遵守执行核对
-/
def check_5d5bd3105c82_2 : Rule := ⟨"本省行政区域内农村集体资产管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_5d5bd3105c82_2 (e : Evidence) :
    review check_5d5bd3105c82_2 e = .unmet ↔ gap check_5d5bd3105c82_2 e :=
  gap_iff check_5d5bd3105c82_2 e
example : tests check_5d5bd3105c82_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第三条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_eeb3a9097f59_3 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_eeb3a9097f59_3 (e : Evidence) :
    review check_eeb3a9097f59_3 e = .unmet ↔ gap check_eeb3a9097f59_3 e :=
  gap_iff check_eeb3a9097f59_3 e
example : tests check_eeb3a9097f59_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三条（节选）　常务委员会行使监督职权，应当遵循监督法规定的原则。
原则适用核对
-/
def check_7dd7269b174e_3 : Rule := ⟨"常务委员会行使监督职权，", none, .principle, "监督法规定的原则",
    "监督法规定的原则", [], none⟩
theorem rule_7dd7269b174e_3 (e : Evidence) :
    review check_7dd7269b174e_3 e = .unmet ↔ gap check_7dd7269b174e_3 e :=
  gap_iff check_7dd7269b174e_3 e
example : tests check_7dd7269b174e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第二条（节选）　在本省行政区域内从事土地整治及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_0c33a0f57465_2 : Rule := ⟨"在本省行政区域内从事土地整治及其相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0c33a0f57465_2 (e : Evidence) :
    review check_0c33a0f57465_2 e = .unmet ↔ gap check_0c33a0f57465_2 e :=
  gap_iff check_0c33a0f57465_2 e
example : tests check_0c33a0f57465_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第三条（节选）　地方立法应当遵循《中华人民共和国立法法》确定的立法原则。
原则适用核对
-/
def check_c36d7bfedabb_3 : Rule := ⟨"地方立法", none, .principle, "《中华人民共和国立法法》确定的立法原则",
    "《中华人民共和国立法法》确定的立法原则", [], none⟩
theorem rule_c36d7bfedabb_3 (e : Evidence) :
    review check_c36d7bfedabb_3 e = .unmet ↔ gap check_c36d7bfedabb_3 e :=
  gap_iff check_c36d7bfedabb_3 e
example : tests check_c36d7bfedabb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第三条（节选）　地质灾害防治工作应当坚持预防为主、避让与治理相结合和全面规划、突出重点的原则。
原则适用核对
-/
def check_ae19cd47572f_3 : Rule := ⟨"地质灾害防治工作", none, .principle, "预防为主、避让与治理相结合和全面规划、突出重点的原则",
    "预防为主、避让与治理相结合和全面规划、突出重点的原则", [], none⟩
theorem rule_ae19cd47572f_3 (e : Evidence) :
    review check_ae19cd47572f_3 e = .unmet ↔ gap check_ae19cd47572f_3 e :=
  gap_iff check_ae19cd47572f_3 e
example : tests check_ae19cd47572f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第三条（节选）　市容和环境卫生管理应当遵循统一领导、分级管理、公众参与、社会监督的原则。
原则适用核对
-/
def check_6d2c6d399ac6_3 : Rule := ⟨"市容和环境卫生管理", none, .principle, "统一领导、分级管理、公众参与、社会监督的原则",
    "统一领导、分级管理、公众参与、社会监督的原则", [], none⟩
theorem rule_6d2c6d399ac6_3 (e : Evidence) :
    review check_6d2c6d399ac6_3 e = .unmet ↔ gap check_6d2c6d399ac6_3 e :=
  gap_iff check_6d2c6d399ac6_3 e
example : tests check_6d2c6d399ac6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第二条（节选）　在本省行政区域内的企业、事业单位、社会团体、民办非企业单位、有雇工的个体工商户及与其形成劳动关系的职工、雇工，应当依照本条例规定参加失业保险。
依规办理核对
-/
def check_42b2993ab379_2 : Rule := ⟨"在本省行政区域内的企业、事业单位、社会团体、民办非企业单位、有雇工的个体工商户及与其形成劳动关系的职工、雇工，", some "本省行政区域内", .applyRule, "本条例规定",
    "本条例规定", [], some "参加失业保险"⟩
theorem rule_42b2993ab379_2 (e : Evidence) :
    review check_42b2993ab379_2 e = .unmet ↔ gap check_42b2993ab379_2 e :=
  gap_iff check_42b2993ab379_2 e
example : tests check_42b2993ab379_2 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第二条（节选）　在本省境内从事矿产资源开采活动，必须遵守《矿山安全法》和本办法。
遵守执行核对
-/
def check_faaa796157c7_2 : Rule := ⟨"在本省境内从事矿产资源开采活动，", none, .observe, "《矿山安全法》和本办法",
    "《矿山安全法》和本办法", [], none⟩
theorem rule_faaa796157c7_2 (e : Evidence) :
    review check_faaa796157c7_2 e = .unmet ↔ gap check_faaa796157c7_2 e :=
  gap_iff check_faaa796157c7_2 e
example : tests check_faaa796157c7_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第三条（节选）　节能工作应当遵循节约优先、政府调控、市场引导、社会参与的原则。
原则适用核对
-/
def check_c8c53797ea94_3 : Rule := ⟨"节能工作", none, .principle, "节约优先、政府调控、市场引导、社会参与的原则",
    "节约优先、政府调控、市场引导、社会参与的原则", [], none⟩
theorem rule_c8c53797ea94_3 (e : Evidence) :
    review check_c8c53797ea94_3 e = .unmet ↔ gap check_c8c53797ea94_3 e :=
  gap_iff check_c8c53797ea94_3 e
example : tests check_c8c53797ea94_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第二条（节选）　本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守道路交通安全法、道路交通安全法实施条例和本办法。
遵守执行核对
-/
def check_8466f6c8c5a3_2 : Rule := ⟨"本省行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本省行政区域内", .observe, "道路交通安全法、道路交通安全法实施条例和本办法",
    "道路交通安全法、道路交通安全法实施条例和本办法", [], none⟩
theorem rule_8466f6c8c5a3_2 (e : Evidence) :
    review check_8466f6c8c5a3_2 e = .unmet ↔ gap check_8466f6c8c5a3_2 e :=
  gap_iff check_8466f6c8c5a3_2 e
example : tests check_8466f6c8c5a3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第二条（节选）　在本省行政区域内从事建设工程勘察设计活动的单位和个人必须遵守本条例。
遵守执行核对
-/
def check_9a4dde59e5ff_2 : Rule := ⟨"在本省行政区域内从事建设工程勘察设计活动的单位和个人", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9a4dde59e5ff_2 (e : Evidence) :
    review check_9a4dde59e5ff_2 e = .unmet ↔ gap check_9a4dde59e5ff_2 e :=
  gap_iff check_9a4dde59e5ff_2 e
example : tests check_9a4dde59e5ff_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二条（节选）　本省行政区域内从事建设工程（包括土木工程、线路管道、设备安装工程、建筑装饰工程）活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_8ef5f872e704_2 : Rule := ⟨"本省行政区域内从事建设工程（包括土木工程、线路管道、设备安装工程、建筑装饰工程）活动的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8ef5f872e704_2 (e : Evidence) :
    review check_8ef5f872e704_2 e = .unmet ↔ gap check_8ef5f872e704_2 e :=
  gap_iff check_8ef5f872e704_2 e
example : tests check_8ef5f872e704_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第三条（节选）　发展数字经济是本省经济社会发展的重要战略，应当遵循优先发展、应用先导、数据驱动、创新引领、人才支撑、包容审慎以及保障数据安全、保护个人信息的原则。
原则适用核对
-/
def check_8874c67ea657_3 : Rule := ⟨"发展数字经济是本省经济社会发展的重要战略，", none, .principle, "优先发展、应用先导、数据驱动、创新引领、人才支撑、包容审慎以及保障数据安全、保护个人信息的原则",
    "优先发展、应用先导、数据驱动、创新引领、人才支撑、包容审慎以及保障数据安全、保护个人信息的原则", [], none⟩
theorem rule_8874c67ea657_3 (e : Evidence) :
    review check_8874c67ea657_3 e = .unmet ↔ gap check_8874c67ea657_3 e :=
  gap_iff check_8874c67ea657_3 e
example : tests check_8874c67ea657_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第四十条（节选）　接到举报的部门应当按照规定职责给予处理。
依规办理核对
-/
def check_85e494e48f28_40 : Rule := ⟨"接到举报的部门", none, .applyRule, "规定职责",
    "规定职责", [], some "给予处理"⟩
theorem rule_85e494e48f28_40 (e : Evidence) :
    review check_85e494e48f28_40 e = .unmet ↔ gap check_85e494e48f28_40 e :=
  gap_iff check_85e494e48f28_40 e
example : tests check_85e494e48f28_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第三条（节选）　松材线虫病防治应当遵循属地管理、政府主导、社会参与、预防为主、分类施策、综合防治的原则。
原则适用核对
-/
def check_8c7969bfd8c5_3 : Rule := ⟨"松材线虫病防治", none, .principle, "属地管理、政府主导、社会参与、预防为主、分类施策、综合防治的原则",
    "属地管理、政府主导、社会参与、预防为主、分类施策、综合防治的原则", [], none⟩
theorem rule_8c7969bfd8c5_3 (e : Evidence) :
    review check_8c7969bfd8c5_3 e = .unmet ↔ gap check_8c7969bfd8c5_3 e :=
  gap_iff check_8c7969bfd8c5_3 e
example : tests check_8c7969bfd8c5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第三十三条（节选）　行政机关委托监督检验任务应当遵循公开、公平、公正原则。
原则适用核对
-/
def check_07db8d648960_33 : Rule := ⟨"行政机关委托监督检验任务", none, .principle, "公开、公平、公正原则",
    "公开、公平、公正原则", [], none⟩
theorem rule_07db8d648960_33 (e : Evidence) :
    review check_07db8d648960_33 e = .unmet ↔ gap check_07db8d648960_33 e :=
  gap_iff check_07db8d648960_33 e
example : tests check_07db8d648960_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第四十一条（节选）　各级森林消防指挥部应当按照规定的权限发布森林火灾信息。
依规办理核对
-/
def check_d5c92af4539d_41 : Rule := ⟨"各级森林消防指挥部", none, .applyRule, "规定的权限",
    "规定的权限", [], some "发布森林火灾信息"⟩
theorem rule_d5c92af4539d_41 (e : Evidence) :
    review check_d5c92af4539d_41 e = .unmet ↔ gap check_d5c92af4539d_41 e :=
  gap_iff check_d5c92af4539d_41 e
example : tests check_d5c92af4539d_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第二条（节选）　在本省行政区域内从事水土保持及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_db26658be02c_2 : Rule := ⟨"在本省行政区域内从事水土保持及其相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_db26658be02c_2 (e : Evidence) :
    review check_db26658be02c_2 e = .unmet ↔ gap check_db26658be02c_2 e :=
  gap_iff check_db26658be02c_2 e
example : tests check_db26658be02c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第二十二条（节选）　在河湖管理范围内建设跨河、穿河、穿堤、临河的桥梁、码头、渡口、管道、缆线、取水、排水等工程设施，或者临河、跨河的绿道、亲水平台、休憩亭台等设施，应当符合河湖防洪安全要求。
符合要求核对
-/
def check_0f4c5c2f849f_22 : Rule := ⟨"在河湖管理范围内建设跨河、穿河、穿堤、临河的桥梁、码头、渡口、管道、缆线、取水、排水等工程设施，或者临河、跨河的绿道、亲水平台、休憩亭台等设施，", none, .matchRule, "河湖防洪安全要求",
    "河湖防洪安全要求", [], none⟩
theorem rule_0f4c5c2f849f_22 (e : Evidence) :
    review check_0f4c5c2f849f_22 e = .unmet ↔ gap check_0f4c5c2f849f_22 e :=
  gap_iff check_0f4c5c2f849f_22 e
example : tests check_0f4c5c2f849f_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第二条（节选）　在本省行政区域内的水域、滩涂以及国家规定由本省实施渔业监督管理的水域从事养殖、捕捞等渔业生产活动，应当遵守本条例。
遵守执行核对
-/
def check_1ff1733f35b3_2 : Rule := ⟨"在本省行政区域内的水域、滩涂以及国家规定由本省实施渔业监督管理的水域从事养殖、捕捞等渔业生产活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1ff1733f35b3_2 (e : Evidence) :
    review check_1ff1733f35b3_2 e = .unmet ↔ gap check_1ff1733f35b3_2 e :=
  gap_iff check_1ff1733f35b3_2 e
example : tests check_1ff1733f35b3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第十二条（节选）　业主委员会委员应当符合国务院《物业管理条例》规定的条件。
符合要求核对
-/
def check_5c9164b4ade8_12 : Rule := ⟨"业主委员会委员", none, .matchRule, "国务院《物业管理条例》规定的条件",
    "国务院《物业管理条例》规定的条件", [], none⟩
theorem rule_5c9164b4ade8_12 (e : Evidence) :
    review check_5c9164b4ade8_12 e = .unmet ↔ gap check_5c9164b4ade8_12 e :=
  gap_iff check_5c9164b4ade8_12 e
example : tests check_5c9164b4ade8_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第四十八条（节选）　住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，应当按照国家和省的有关规定交纳专项维修资金。
依规办理核对
-/
def check_5c9164b4ade8_48 : Rule := ⟨"住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，", none, .applyRule, "国家和省的有关规定",
    "国家和省的有关规定", [], some "交纳专项维修资金"⟩
theorem rule_5c9164b4ade8_48 (e : Evidence) :
    review check_5c9164b4ade8_48 e = .unmet ↔ gap check_5c9164b4ade8_48 e :=
  gap_iff check_5c9164b4ade8_48 e
example : tests check_5c9164b4ade8_48 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第二十条（节选）　公路、城市道路、城市地下综合管廊、公用涵道、隧道、桥梁等公共基础设施的规划和建设，应当结合电力设施空间布局专项规划，设置或者预留相应的电缆通道。
结合因素核对
-/
def check_db3c70e51283_20 : Rule := ⟨"公路、城市道路、城市地下综合管廊、公用涵道、隧道、桥梁等公共基础设施的规划和建设，", none, .consider, "电力设施空间布局专项规划",
    "电力设施空间布局专项规划", [], some "设置或者预留相应的电缆通道"⟩
theorem rule_db3c70e51283_20 (e : Evidence) :
    review check_db3c70e51283_20 e = .unmet ↔ gap check_db3c70e51283_20 e :=
  gap_iff check_db3c70e51283_20 e
example : tests check_db3c70e51283_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第二条（节选）　在本省行政区域内勘查、开采矿产资源，必须遵守本条例。
遵守执行核对
-/
def check_92bb65534183_2 : Rule := ⟨"在本省行政区域内勘查、开采矿产资源，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_92bb65534183_2 (e : Evidence) :
    review check_92bb65534183_2 e = .unmet ↔ gap check_92bb65534183_2 e :=
  gap_iff check_92bb65534183_2 e
example : tests check_92bb65534183_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第二十九条（节选）　行政执法机关应当按照国家有关规定或者执法协作协议，参加长三角一体化执法协同及其他跨省域执法协同。
依规办理核对
-/
def check_b411474446e1_29 : Rule := ⟨"行政执法机关", none, .applyRule, "国家有关规定或者执法协作协议",
    "国家有关规定或者执法协作协议", [], some "参加长三角一体化执法协同及其他跨省域执法协同"⟩
theorem rule_b411474446e1_29 (e : Evidence) :
    review check_b411474446e1_29 e = .unmet ↔ gap check_b411474446e1_29 e :=
  gap_iff check_b411474446e1_29 e
example : tests check_b411474446e1_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第二十九条（节选）　建设用地面积二万平方米以上的新建民用建筑，应当按照国家和省有关标准同步建设雨水收集利用系统。
依规办理核对
-/
def check_1084ab218d70_29 : Rule := ⟨"建设用地面积二万平方米以上的新建民用建筑，", none, .applyRule, "国家和省有关标准",
    "国家和省有关标准", [], some "同步建设雨水收集利用系统"⟩
theorem rule_1084ab218d70_29 (e : Evidence) :
    review check_1084ab218d70_29 e = .unmet ↔ gap check_1084ab218d70_29 e :=
  gap_iff check_1084ab218d70_29 e
example : tests check_1084ab218d70_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第二条（节选）　本省行政区域内街道人大工作和建设，应当遵守本条例。
遵守执行核对
-/
def check_ce53aa3e66e1_2 : Rule := ⟨"本省行政区域内街道人大工作和建设，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ce53aa3e66e1_2 (e : Evidence) :
    review check_ce53aa3e66e1_2 e = .unmet ↔ gap check_ce53aa3e66e1_2 e :=
  gap_iff check_ce53aa3e66e1_2 e
example : tests check_ce53aa3e66e1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第四条（节选）　违法建筑处置工作，应当坚持统一领导、统筹兼顾、依法处置、属地为主、综合整治的原则。
原则适用核对
-/
def check_da4b94333363_4 : Rule := ⟨"违法建筑处置工作，", none, .principle, "统一领导、统筹兼顾、依法处置、属地为主、综合整治的原则",
    "统一领导、统筹兼顾、依法处置、属地为主、综合整治的原则", [], none⟩
theorem rule_da4b94333363_4 (e : Evidence) :
    review check_da4b94333363_4 e = .unmet ↔ gap check_da4b94333363_4 e :=
  gap_iff check_da4b94333363_4 e
example : tests check_da4b94333363_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第二十五条（节选）　中等职业教育机构，应当根据其教育特点，对学生进行爱国主义、社会主义、集体主义教育和法制教育、职业道德和职业纪律教育。
遵照依据核对
-/
def check_ab9b3469abc2_25 : Rule := ⟨"中等职业教育机构，", .source, "根据", "其教育特点", "对学生进行爱国主义、社会主义、集体主义教育和法制教育、职业道德和职业纪律教育"⟩
theorem rule_ab9b3469abc2_25 (e : Evidence) :
    review check_ab9b3469abc2_25 e = .met ↔ fulfilled check_ab9b3469abc2_25 e :=
  met_iff check_ab9b3469abc2_25 e
example : tests check_ab9b3469abc2_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四十条（节选）　集体合同的订立、变更、终止等应当依照有关法律、法规的规定办理。
遵照依据核对
-/
def check_fbb1087d55a0_40 : Rule := ⟨"集体合同的订立、变更、终止等", .source, "依照", "有关法律、法规的规定", "办理"⟩
theorem rule_fbb1087d55a0_40 (e : Evidence) :
    review check_fbb1087d55a0_40 e = .met ↔ fulfilled check_fbb1087d55a0_40 e :=
  met_iff check_fbb1087d55a0_40 e
example : tests check_fbb1087d55a0_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四十二条（节选）　职工董事、职工监事的选举、变更、罢免，应当依照法定程序进行。
遵照依据核对
-/
def check_fbb1087d55a0_42 : Rule := ⟨"职工董事、职工监事的选举、变更、罢免，", .source, "依照", "法定程序", "进行"⟩
theorem rule_fbb1087d55a0_42 (e : Evidence) :
    review check_fbb1087d55a0_42 e = .met ↔ fulfilled check_fbb1087d55a0_42 e :=
  met_iff check_fbb1087d55a0_42 e
example : tests check_fbb1087d55a0_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第二十条（节选）　市、区县人民政府应当结合资源优势和产业特点，培育品牌会展，
结合情形核对
-/
def check_e3e6db7db8c6_20 : Rule := ⟨"市、区县人民政府", .circumstance, "结合", "资源优势和产业特点", "培育品牌会展"⟩
theorem rule_e3e6db7db8c6_20 (e : Evidence) :
    review check_e3e6db7db8c6_20 e = .met ↔ fulfilled check_e3e6db7db8c6_20 e :=
  met_iff check_e3e6db7db8c6_20 e
example : tests check_e3e6db7db8c6_20 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第十条（节选）　编制公共汽车客运发展规划应当与城市发展布局、功能分区、用地配置和道路建设相衔接，
衔接关系核对
-/
def check_deb1de553f84_10 : Rule := ⟨"编制公共汽车客运发展规划", .relation, "与", "城市发展布局、功能分区、用地配置和道路建设", "相衔接"⟩
theorem rule_deb1de553f84_10 (e : Evidence) :
    review check_deb1de553f84_10 e = .met ↔ fulfilled check_deb1de553f84_10 e :=
  met_iff check_deb1de553f84_10 e
example : tests check_deb1de553f84_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第十三条（节选）　公园应当按照依法批准的土地用途和规划进行建设。
遵照依据核对
-/
def check_429505fb179b_13 : Rule := ⟨"公园", .source, "按照", "依法批准的土地用途和规划", "进行建设"⟩
theorem rule_429505fb179b_13 (e : Evidence) :
    review check_429505fb179b_13 e = .met ↔ fulfilled check_429505fb179b_13 e :=
  met_iff check_429505fb179b_13 e
example : tests check_429505fb179b_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第十二条（节选）　市、区县人民政府应当按照人均用地不少于0.1平方米的标准，分区分级规划设置养老服务设施。
遵照依据核对
-/
def check_9d9c457ca49c_12 : Rule := ⟨"市、区县人民政府", .source, "按照", "人均用地不少于0.1平方米的标准", "分区分级规划设置养老服务设施"⟩
theorem rule_9d9c457ca49c_12 (e : Evidence) :
    review check_9d9c457ca49c_12 e = .met ↔ fulfilled check_9d9c457ca49c_12 e :=
  met_iff check_9d9c457ca49c_12 e
example : tests check_9d9c457ca49c_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第五十六条（节选）　市、区县人民政府应当按照有关规定，对符合条件的养老机构、居家社区养老服务组织给予相应的建设补贴和运营补贴，
遵照依据核对
-/
def check_9d9c457ca49c_56 : Rule := ⟨"市、区县人民政府", .source, "按照", "有关规定", "对符合条件的养老机构、居家社区养老服务组织给予相应的建设补贴和运营补贴"⟩
theorem rule_9d9c457ca49c_56 (e : Evidence) :
    review check_9d9c457ca49c_56 e = .met ↔ fulfilled check_9d9c457ca49c_56 e :=
  met_iff check_9d9c457ca49c_56 e
example : tests check_9d9c457ca49c_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第十二条（节选）　国民经济和社会发展规划以及国土空间规划等相关规划的编制、重大建设项目的布局，应当与地下水资源条件和地下水保护要求相适应，
适应关系核对
-/
def check_c565a1d273ee_12 : Rule := ⟨"国民经济和社会发展规划以及国土空间规划等相关规划的编制、重大建设项目的布局，", .relation, "与", "地下水资源条件和地下水保护要求", "相适应"⟩
theorem rule_c565a1d273ee_12 (e : Evidence) :
    review check_c565a1d273ee_12 e = .met ↔ fulfilled check_c565a1d273ee_12 e :=
  met_iff check_c565a1d273ee_12 e
example : tests check_c565a1d273ee_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第十三条（节选）　市、区县人民政府应当根据地下水取水总量控制指标、地下水水位控制指标和国家相关技术标准，综合考虑区域地下水水位变化情况，
遵照依据核对
-/
def check_c565a1d273ee_13 : Rule := ⟨"市、区县人民政府", .source, "根据", "地下水取水总量控制指标、地下水水位控制指标和国家相关技术标准", "综合考虑区域地下水水位变化情况"⟩
theorem rule_c565a1d273ee_13 (e : Evidence) :
    review check_c565a1d273ee_13 e = .met ↔ fulfilled check_c565a1d273ee_13 e :=
  met_iff check_c565a1d273ee_13 e
example : tests check_c565a1d273ee_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第七十三条（节选）　市人民政府年度立法计划中涉及的地方性法规项目应当与市人民代表大会常务委员会立法规划、立法计划相衔接。
衔接关系核对
-/
def check_3c64ec771c33_73 : Rule := ⟨"市人民政府年度立法计划中涉及的地方性法规项目", .relation, "与", "市人民代表大会常务委员会立法规划、立法计划", "相衔接"⟩
theorem rule_3c64ec771c33_73 (e : Evidence) :
    review check_3c64ec771c33_73 e = .met ↔ fulfilled check_3c64ec771c33_73 e :=
  met_iff check_3c64ec771c33_73 e
example : tests check_3c64ec771c33_73 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第八十四条（节选）　市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_3c64ec771c33_84 : Rule := ⟨"市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_3c64ec771c33_84 (e : Evidence) :
    review check_3c64ec771c33_84 e = .met ↔ fulfilled check_3c64ec771c33_84 e :=
  met_iff check_3c64ec771c33_84 e
example : tests check_3c64ec771c33_84 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三十八条（节选）　利用未开放的城乡建设档案应当按照有关规定执行。
遵照依据核对
-/
def check_9c186aef0df5_38 : Rule := ⟨"利用未开放的城乡建设档案", .source, "按照", "有关规定", "执行"⟩
theorem rule_9c186aef0df5_38 (e : Evidence) :
    review check_9c186aef0df5_38 e = .met ↔ fulfilled check_9c186aef0df5_38 e :=
  met_iff check_9c186aef0df5_38 e
example : tests check_9c186aef0df5_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第十五条（节选）　综合管廊检修口、出入口等地上附属设施应当与周边风貌相协调。
协调关系核对
-/
def check_917b78c19c03_15 : Rule := ⟨"综合管廊检修口、出入口等地上附属设施", .relation, "与", "周边风貌", "相协调"⟩
theorem rule_917b78c19c03_15 (e : Evidence) :
    review check_917b78c19c03_15 e = .met ↔ fulfilled check_917b78c19c03_15 e :=
  met_iff check_917b78c19c03_15 e
example : tests check_917b78c19c03_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第二十三条（节选）　承租人必须按照房屋租赁合同的约定使用房屋，
遵照依据核对
-/
def check_43c3ff0b4ddb_23 : Rule := ⟨"承租人", .source, "按照", "房屋租赁合同的约定", "使用房屋"⟩
theorem rule_43c3ff0b4ddb_23 (e : Evidence) :
    review check_43c3ff0b4ddb_23 e = .met ↔ fulfilled check_43c3ff0b4ddb_23 e :=
  met_iff check_43c3ff0b4ddb_23 e
example : tests check_43c3ff0b4ddb_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第十八条（节选）　建设项目的污水处理设施、再生水利用设施应当与主体工程的规模、用途等相适应，
适应关系核对
-/
def check_c71cad8116bb_18 : Rule := ⟨"建设项目的污水处理设施、再生水利用设施", .relation, "与", "主体工程的规模、用途等", "相适应"⟩
theorem rule_c71cad8116bb_18 (e : Evidence) :
    review check_c71cad8116bb_18 e = .met ↔ fulfilled check_c71cad8116bb_18 e :=
  met_iff check_c71cad8116bb_18 e
example : tests check_c71cad8116bb_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第五十三条（节选）　城市轨道交通建设、运营发生安全事故，城市轨道交通建设、经营单位应当按照城市轨道交通突发事件应急处置方案，迅速采取有效措施，
遵照依据核对
-/
def check_8b2372de0ece_53 : Rule := ⟨"城市轨道交通建设、运营发生安全事故，城市轨道交通建设、经营单位", .source, "按照", "城市轨道交通突发事件应急处置方案", "迅速采取有效措施"⟩
theorem rule_8b2372de0ece_53 (e : Evidence) :
    review check_8b2372de0ece_53 e = .met ↔ fulfilled check_8b2372de0ece_53 e :=
  met_iff check_8b2372de0ece_53 e
example : tests check_8b2372de0ece_53 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第四十九条（节选）　加油加气站、储油储气库、油罐车和气罐车等挥发油气的场所、设施应当按照国家有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_cb6296618fdc_49 : Rule := ⟨"加油加气站、储油储气库、油罐车和气罐车等挥发油气的场所、设施", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_cb6296618fdc_49 (e : Evidence) :
    review check_cb6296618fdc_49 e = .met ↔ fulfilled check_cb6296618fdc_49 e :=
  met_iff check_cb6296618fdc_49 e
example : tests check_cb6296618fdc_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第十二条（节选）　城市供水、排水、燃气、热力、供电、通信、消防、道路绿化等依附于城市道路的各种管线、杆线等设施的建设，应当与城市道路发展规划和年度建设计划相协调，
协调关系核对
-/
def check_138cc67b1861_12 : Rule := ⟨"城市供水、排水、燃气、热力、供电、通信、消防、道路绿化等依附于城市道路的各种管线、杆线等设施的建设，", .relation, "与", "城市道路发展规划和年度建设计划", "相协调"⟩
theorem rule_138cc67b1861_12 (e : Evidence) :
    review check_138cc67b1861_12 e = .met ↔ fulfilled check_138cc67b1861_12 e :=
  met_iff check_138cc67b1861_12 e
example : tests check_138cc67b1861_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三十八条（节选）　新建、改建城市排水设施，建设单位应当按规划的管位、走向、管径和高程进行设计，资源规划主管部门在依法核发建设用地规划许可证时，
遵照依据核对
-/
def check_138cc67b1861_38 : Rule := ⟨"新建、改建城市排水设施，建设单位", .source, "按", "规划的管位、走向、管径和高程进行设计", "资源规划主管部门在依法核发建设用地规划许可证时"⟩
theorem rule_138cc67b1861_38 (e : Evidence) :
    review check_138cc67b1861_38 e = .met ↔ fulfilled check_138cc67b1861_38 e :=
  met_iff check_138cc67b1861_38 e
example : tests check_138cc67b1861_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第八条（节选）　编制户外广告设置规划应当依据城市总体规划，符合城市容貌标准，
遵照依据核对
-/
def check_99a294d7202d_8 : Rule := ⟨"编制户外广告设置规划", .source, "依据", "城市总体规划", "符合城市容貌标准"⟩
theorem rule_99a294d7202d_8 (e : Evidence) :
    review check_99a294d7202d_8 e = .met ↔ fulfilled check_99a294d7202d_8 e :=
  met_iff check_99a294d7202d_8 e
example : tests check_99a294d7202d_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第十一条（节选）　组织编制户外广告设置规划应当采取座谈会、论证会、听证会等形式，公开听取相关部门、有关专家和社会公众意见建议。
明示途径核对
-/
def check_99a294d7202d_11 : Rule := ⟨"组织编制户外广告设置规划", .means, "采取", "座谈会、论证会、听证会等形式", "公开听取相关部门、有关专家和社会公众意见建议"⟩
theorem rule_99a294d7202d_11 (e : Evidence) :
    review check_99a294d7202d_11 e = .met ↔ fulfilled check_99a294d7202d_11 e :=
  met_iff check_99a294d7202d_11 e
example : tests check_99a294d7202d_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第十三条（节选）　从事散装水泥生产、经营、运输、使用的单位和个人应当采取有效的环保措施，防止粉尘和噪声污染。
明示途径核对
-/
def check_dda4074896c1_13 : Rule := ⟨"从事散装水泥生产、经营、运输、使用的单位和个人", .means, "采取", "有效的环保措施", "防止粉尘和噪声污染"⟩
theorem rule_dda4074896c1_13 (e : Evidence) :
    review check_dda4074896c1_13 e = .met ↔ fulfilled check_dda4074896c1_13 e :=
  met_iff check_dda4074896c1_13 e
example : tests check_dda4074896c1_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第三十六条（节选）　旅游、农林、水务、环境保护等有关行政管理部门应当采取有效措施，加强日常监管，
明示途径核对
-/
def check_b941546247ee_36 : Rule := ⟨"旅游、农林、水务、环境保护等有关行政管理部门", .means, "采取", "有效措施", "加强日常监管"⟩
theorem rule_b941546247ee_36 (e : Evidence) :
    review check_b941546247ee_36 e = .met ↔ fulfilled check_b941546247ee_36 e :=
  met_iff check_b941546247ee_36 e
example : tests check_b941546247ee_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第三十七条（节选）　报刊杂志、广播电视、网络等新闻媒体和户外广告设施经营管理单位应当通过开办文明行为宣传栏目、专题节目和刊登、播出公益广告等形式，开展文明行为宣传教育，
明示途径核对
-/
def check_b941546247ee_37 : Rule := ⟨"报刊杂志、广播电视、网络等新闻媒体和户外广告设施经营管理单位", .means, "通过", "开办文明行为宣传栏目、专题节目和刊登、播出公益广告等形式", "开展文明行为宣传教育"⟩
theorem rule_b941546247ee_37 (e : Evidence) :
    review check_b941546247ee_37 e = .met ↔ fulfilled check_b941546247ee_37 e :=
  met_iff check_b941546247ee_37 e
example : tests check_b941546247ee_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第十条（节选）　旅游发展规划应当与土地利用总体规划、城乡规划、环境保护规划、风景名胜区规划等相衔接，
衔接关系核对
-/
def check_14146639e4df_10 : Rule := ⟨"旅游发展规划", .relation, "与", "土地利用总体规划、城乡规划、环境保护规划、风景名胜区规划等", "相衔接"⟩
theorem rule_14146639e4df_10 (e : Evidence) :
    review check_14146639e4df_10 e = .met ↔ fulfilled check_14146639e4df_10 e :=
  met_iff check_14146639e4df_10 e
example : tests check_14146639e4df_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第三十三条（节选）　未制定规划的村庄，区县人民政府应当根据当地经济社会发展的具体情况和村民住宅技术规范，对村民住宅的建筑总面积、层数等作出具体规定。
遵照依据核对
-/
def check_d93acc19c5bc_33 : Rule := ⟨"未制定规划的村庄，区县人民政府", .source, "根据", "当地经济社会发展的具体情况和村民住宅技术规范", "对村民住宅的建筑总面积、层数等作出具体规定"⟩
theorem rule_d93acc19c5bc_33 (e : Evidence) :
    review check_d93acc19c5bc_33 e = .met ↔ fulfilled check_d93acc19c5bc_33 e :=
  met_iff check_d93acc19c5bc_33 e
example : tests check_d93acc19c5bc_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第三十一条（节选）　档案馆必须按照国家有关规定和社会的需求，制定开放档案的计划和实施方案，
遵照依据核对
-/
def check_99e3e5a0c876_31 : Rule := ⟨"档案馆", .source, "按照", "国家有关规定和社会的需求", "制定开放档案的计划和实施方案"⟩
theorem rule_99e3e5a0c876_31 (e : Evidence) :
    review check_99e3e5a0c876_31 e = .met ↔ fulfilled check_99e3e5a0c876_31 e :=
  met_iff check_99e3e5a0c876_31 e
example : tests check_99e3e5a0c876_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十九条（节选）　申请绿色建筑标识，应当按照有关规定进行。
遵照依据核对
-/
def check_954c46650cc6_39 : Rule := ⟨"申请绿色建筑标识，", .source, "按照", "有关规定", "进行"⟩
theorem rule_954c46650cc6_39 (e : Evidence) :
    review check_954c46650cc6_39 e = .met ↔ fulfilled check_954c46650cc6_39 e :=
  met_iff check_954c46650cc6_39 e
example : tests check_954c46650cc6_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五十条（节选）　市、区县人民政府应当采取水资源合理配置、水环境治理、水生态系统修复等措施，组织开展河流、湖泊、湿地保护与修复，
明示途径核对
-/
def check_13c7196527c7_50 : Rule := ⟨"市、区县人民政府", .means, "采取", "水资源合理配置、水环境治理、水生态系统修复等措施", "组织开展河流、湖泊、湿地保护与修复"⟩
theorem rule_13c7196527c7_50 (e : Evidence) :
    review check_13c7196527c7_50 e = .met ↔ fulfilled check_13c7196527c7_50 e :=
  met_iff check_13c7196527c7_50 e
example : tests check_13c7196527c7_50 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第二十二条（节选）　市、区县人民政府应当采取建立湿地自然保护区、湿地公园、湿地保护小区和湿地保护点等方式，对湿地进行保护。
明示途径核对
-/
def check_216763adea20_22 : Rule := ⟨"市、区县人民政府", .means, "采取", "建立湿地自然保护区、湿地公园、湿地保护小区和湿地保护点等方式", "对湿地进行保护"⟩
theorem rule_216763adea20_22 (e : Evidence) :
    review check_216763adea20_22 e = .met ↔ fulfilled check_216763adea20_22 e :=
  met_iff check_216763adea20_22 e
example : tests check_216763adea20_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第二十七条（节选）　燃气价格及服务收费项目和标准，应当按照价格法律法规的有关规定执行。
遵照依据核对
-/
def check_4e370f67cd8c_27 : Rule := ⟨"燃气价格及服务收费项目和标准，", .source, "按照", "价格法律法规的有关规定", "执行"⟩
theorem rule_4e370f67cd8c_27 (e : Evidence) :
    review check_4e370f67cd8c_27 e = .met ↔ fulfilled check_4e370f67cd8c_27 e :=
  met_iff check_4e370f67cd8c_27 e
example : tests check_4e370f67cd8c_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第四十四条（节选）　市、区县燃气行政主管部门和开发区管理委员会应当按照职责分工，对燃气安全、燃气供应、燃气设施保护等进行监督管理，
遵照依据核对
-/
def check_4e370f67cd8c_44 : Rule := ⟨"市、区县燃气行政主管部门和开发区管理委员会", .source, "按照", "职责分工", "对燃气安全、燃气供应、燃气设施保护等进行监督管理"⟩
theorem rule_4e370f67cd8c_44 (e : Evidence) :
    review check_4e370f67cd8c_44 e = .met ↔ fulfilled check_4e370f67cd8c_44 e :=
  met_iff check_4e370f67cd8c_44 e
example : tests check_4e370f67cd8c_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第十三条（节选）　建筑物安装使用空调器、冷却塔、电梯、锅炉、水泵等公用设施，产生噪声、振动等干扰周围环境的，管理者应当采取措施进行治理。
明示途径核对
-/
def check_0ca721803c3d_13 : Rule := ⟨"建筑物安装使用空调器、冷却塔、电梯、锅炉、水泵等公用设施，产生噪声、振动等干扰周围环境的，管理者", .means, "采取", "措施", "进行治理"⟩
theorem rule_0ca721803c3d_13 (e : Evidence) :
    review check_0ca721803c3d_13 e = .met ↔ fulfilled check_0ca721803c3d_13 e :=
  met_iff check_0ca721803c3d_13 e
example : tests check_0ca721803c3d_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第二十条（节选）　负有秦岭生态环境保护监督管理职责的部门，应当按照国家有关规定，将有关违法信息记入社会诚信档案，
遵照依据核对
-/
def check_d3c2dd0ec7f5_20 : Rule := ⟨"负有秦岭生态环境保护监督管理职责的部门，", .source, "按照", "国家有关规定", "将有关违法信息记入社会诚信档案"⟩
theorem rule_d3c2dd0ec7f5_20 (e : Evidence) :
    review check_d3c2dd0ec7f5_20 e = .met ↔ fulfilled check_d3c2dd0ec7f5_20 e :=
  met_iff check_d3c2dd0ec7f5_20 e
example : tests check_d3c2dd0ec7f5_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第六条（节选）　税收收入预算的编制和调整，应当与税源实际相适应。
适应关系核对
-/
def check_a364d2d0eba5_6 : Rule := ⟨"税收收入预算的编制和调整，", .relation, "与", "税源实际", "相适应"⟩
theorem rule_a364d2d0eba5_6 (e : Evidence) :
    review check_a364d2d0eba5_6 e = .met ↔ fulfilled check_a364d2d0eba5_6 e :=
  met_iff check_a364d2d0eba5_6 e
example : tests check_a364d2d0eba5_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第十四条（节选）　统计调查必须按照批准的计划进行。
遵照依据核对
-/
def check_96b0e35bfeda_14 : Rule := ⟨"统计调查", .source, "按照", "批准的计划", "进行"⟩
theorem rule_96b0e35bfeda_14 (e : Evidence) :
    review check_96b0e35bfeda_14 e = .met ↔ fulfilled check_96b0e35bfeda_14 e :=
  met_iff check_96b0e35bfeda_14 e
example : tests check_96b0e35bfeda_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第十八条（节选）　市、区、县人民政府统计机构及其他部门组织的统计调查，必须与上级人民政府统计机构和其他部门的统计调查相衔接，
衔接关系核对
-/
def check_96b0e35bfeda_18 : Rule := ⟨"市、区、县人民政府统计机构及其他部门组织的统计调查，", .relation, "与", "上级人民政府统计机构和其他部门的统计调查", "相衔接"⟩
theorem rule_96b0e35bfeda_18 (e : Evidence) :
    review check_96b0e35bfeda_18 e = .met ↔ fulfilled check_96b0e35bfeda_18 e :=
  met_iff check_96b0e35bfeda_18 e
example : tests check_96b0e35bfeda_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第六条（节选）　市人民政府及其相关部门应当采取措施，培育中介服务市场，
明示途径核对
-/
def check_9e51e4e5653c_6 : Rule := ⟨"市人民政府及其相关部门", .means, "采取", "措施", "培育中介服务市场"⟩
theorem rule_9e51e4e5653c_6 (e : Evidence) :
    review check_9e51e4e5653c_6 e = .met ↔ fulfilled check_9e51e4e5653c_6 e :=
  met_iff check_9e51e4e5653c_6 e
example : tests check_9e51e4e5653c_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第十三条（节选）　审批部门、行业主管部门应当按照职责分工，将中介服务事项办理信息、中介服务机构执业信息、监管信息归集至网上中介服务平台，
遵照依据核对
-/
def check_9e51e4e5653c_13 : Rule := ⟨"审批部门、行业主管部门", .source, "按照", "职责分工", "将中介服务事项办理信息、中介服务机构执业信息、监管信息归集至网上中介服务平台"⟩
theorem rule_9e51e4e5653c_13 (e : Evidence) :
    review check_9e51e4e5653c_13 e = .met ↔ fulfilled check_9e51e4e5653c_13 e :=
  met_iff check_9e51e4e5653c_13 e
example : tests check_9e51e4e5653c_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第四十六条（节选）　在道路上发生交通事故应当依照法定程序处理。
遵照依据核对
-/
def check_7a974c3dd5b4_46 : Rule := ⟨"在道路上发生交通事故", .source, "依照", "法定程序", "处理"⟩
theorem rule_7a974c3dd5b4_46 (e : Evidence) :
    review check_7a974c3dd5b4_46 e = .met ↔ fulfilled check_7a974c3dd5b4_46 e :=
  met_iff check_7a974c3dd5b4_46 e
example : tests check_7a974c3dd5b4_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第十二条（节选）　市人大财经委员会在市人民代表大会会议期间，应当根据代表的审议意见，对上一年总预算执行情况和总预算草案进行审查，
遵照依据核对
-/
def check_e4794d8d1fb3_12 : Rule := ⟨"市人大财经委员会在市人民代表大会会议期间，", .source, "根据", "代表的审议意见", "对上一年总预算执行情况和总预算草案进行审查"⟩
theorem rule_e4794d8d1fb3_12 (e : Evidence) :
    review check_e4794d8d1fb3_12 e = .met ↔ fulfilled check_e4794d8d1fb3_12 e :=
  met_iff check_e4794d8d1fb3_12 e
example : tests check_e4794d8d1fb3_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

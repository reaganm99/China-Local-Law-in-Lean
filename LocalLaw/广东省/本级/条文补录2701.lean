import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第六条（节选）　流域综合规划和区域综合规划以及与土地利用关系密切的专业规划，应当与国民经济与社会发展规划以及土地利用总体规划、城乡总体规划和环境保护规划相协调。
协调关系核对
-/
def check_7ddfa9096da2_6 : Rule := ⟨"流域综合规划和区域综合规划以及与土地利用关系密切的专业规划，", .relation, "与", "国民经济与社会发展规划以及土地利用总体规划、城乡总体规划和环境保护规划", "相协调"⟩
theorem rule_7ddfa9096da2_6 (e : Evidence) :
    review check_7ddfa9096da2_6 e = .met ↔ fulfilled check_7ddfa9096da2_6 e :=
  met_iff check_7ddfa9096da2_6 e
example : tests check_7ddfa9096da2_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第七条（节选）　新建、改建、扩建居住区，必须按照国家城市居住区规划设计规范和城市公共体育运动设施用地定额指标的有关规定配套建设公共体育设施。
遵照依据核对
-/
def check_0000635c91b0_7 : Rule := ⟨"新建、改建、扩建居住区，", .source, "按照", "国家城市居住区规划设计", "规范和城市公共体育运动设施用地定额指标的有关规定配套建设公共体育设施"⟩
theorem rule_0000635c91b0_7 (e : Evidence) :
    review check_0000635c91b0_7 e = .met ↔ fulfilled check_0000635c91b0_7 e :=
  met_iff check_0000635c91b0_7 e
example : tests check_0000635c91b0_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第十条（节选）　轨道交通工程的规划、设计等应当按照国家和省有关公共安全、运营服务、安全生产、环境保护等方面的规定和标准开展。
遵照依据核对
-/
def check_aa3c24ee55fb_10 : Rule := ⟨"轨道交通工程的规划、设计等", .source, "按照", "国家和省有关公共安全、运营服务、安全生产、环境", "保护等方面的规定和标准开展"⟩
theorem rule_aa3c24ee55fb_10 (e : Evidence) :
    review check_aa3c24ee55fb_10 e = .met ↔ fulfilled check_aa3c24ee55fb_10 e :=
  met_iff check_aa3c24ee55fb_10 e
example : tests check_aa3c24ee55fb_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第九条（节选）　县级以上人民政府绿化委员会每年应当根据国家规定及义务植树规划和年度计划，将义务植树的任务以义务植树通知书的形式下达到本行政区域内的各单位。
遵照依据核对
-/
def check_e41fec5872eb_9 : Rule := ⟨"县级以上人民政府绿化委员会每年", .source, "根据", "国家规定及义务植树规划和年度计划", "将义务植树的任务以义务植树通知书的形式下达到本行政区域内的各单位"⟩
theorem rule_e41fec5872eb_9 (e : Evidence) :
    review check_e41fec5872eb_9 e = .met ↔ fulfilled check_e41fec5872eb_9 e :=
  met_iff check_e41fec5872eb_9 e
example : tests check_e41fec5872eb_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第十九条（节选）　各级体育总会和各类单项、行业、人群体育协会等体育社会组织应当依照章程，发挥专业优势，
遵照依据核对
-/
def check_38b348623363_19 : Rule := ⟨"各级体育总会和各类单项、行业、人群体育协会等体育社会组织", .source, "依照", "章程", "发挥专业优势"⟩
theorem rule_38b348623363_19 (e : Evidence) :
    review check_38b348623363_19 e = .met ↔ fulfilled check_38b348623363_19 e :=
  met_iff check_38b348623363_19 e
example : tests check_38b348623363_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第十九条（节选）　有条件的公共图书馆、文化馆、博物馆等公共文化服务场所应当根据未成年人特点提供阅读资源，
遵照依据核对
-/
def check_ef7378746420_19 : Rule := ⟨"有条件的公共图书馆、文化馆、博物馆等公共文化服务场所", .source, "根据", "未成年人特点", "提供阅读资源"⟩
theorem rule_ef7378746420_19 (e : Evidence) :
    review check_ef7378746420_19 e = .met ↔ fulfilled check_ef7378746420_19 e :=
  met_iff check_ef7378746420_19 e
example : tests check_ef7378746420_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第十三条（节选）　公共文化设施的设计和建设应当依照相关法律法规规定，符合安全实用、科学美观、环保节约、绿色发展的要求和国家规定的标准，
遵照依据核对
-/
def check_984b277318d8_13 : Rule := ⟨"公共文化设施的设计和建设", .source, "依照", "相关法律法规规定", "符合安全实用、科学美观、环保节约、绿色发展的要求和国家规定的标准"⟩
theorem rule_984b277318d8_13 (e : Evidence) :
    review check_984b277318d8_13 e = .met ↔ fulfilled check_984b277318d8_13 e :=
  met_iff check_984b277318d8_13 e
example : tests check_984b277318d8_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第五条（节选）　公路穿越城镇规划区的，其穿越路段的选线定位等应当与当地国土空间规划相协调，
协调关系核对
-/
def check_98c9515980b5_5 : Rule := ⟨"公路穿越城镇规划区的，其穿越路段的选线定位等", .relation, "与", "当地国土空间规划", "相协调"⟩
theorem rule_98c9515980b5_5 (e : Evidence) :
    review check_98c9515980b5_5 e = .met ↔ fulfilled check_98c9515980b5_5 e :=
  met_iff check_98c9515980b5_5 e
example : tests check_98c9515980b5_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第八条（节选）　公路建设使用土地应当按照有关法律、行政法规的规定办理。
遵照依据核对
-/
def check_98c9515980b5_8 : Rule := ⟨"公路建设使用土地", .source, "按照", "有关法律、行政法规的规定", "办理"⟩
theorem rule_98c9515980b5_8 (e : Evidence) :
    review check_98c9515980b5_8 e = .met ↔ fulfilled check_98c9515980b5_8 e :=
  met_iff check_98c9515980b5_8 e
example : tests check_98c9515980b5_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第十条（节选）　农村公路规划应当与国土空间规划以及环境保护、生态、林业、水利、旅游、绿道等规划相衔接，
衔接关系核对
-/
def check_03304b9e1c24_10 : Rule := ⟨"农村公路规划", .relation, "与", "国土空间规划以及环境保护、生态、林业、水利、旅游、绿道等规划", "相衔接"⟩
theorem rule_03304b9e1c24_10 (e : Evidence) :
    review check_03304b9e1c24_10 e = .met ↔ fulfilled check_03304b9e1c24_10 e :=
  met_iff check_03304b9e1c24_10 e
example : tests check_03304b9e1c24_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第六条（节选）　县级以上人民政府卫生行政主管部门、环境保护行政主管部门应当按职责分工，对医疗卫生机构和医疗废物集中处置单位从事医疗废物集中处置活动的疾病防治和环境污染防治工作进行定期监督检查或不定期抽查，
遵照依据核对
-/
def check_2ea226a6781a_6 : Rule := ⟨"县级以上人民政府卫生行政主管部门、环境保护行政主管部门", .source, "按", "职责分工", "对医疗卫生机构和医疗废物集中处置单位从事医疗废物集中处置活动的疾病防治和环境污染防治工作进行定期监督检查或不定期抽查"⟩
theorem rule_2ea226a6781a_6 (e : Evidence) :
    review check_2ea226a6781a_6 e = .met ↔ fulfilled check_2ea226a6781a_6 e :=
  met_iff check_2ea226a6781a_6 e
example : tests check_2ea226a6781a_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第十四条（节选）　华侨子女有本省户籍的，其参加高考，教育、招生等部门应当按照国家和本省有关规定执行。
遵照依据核对
-/
def check_09e86461a432_14 : Rule := ⟨"华侨子女有本省户籍的，其参加高考，教育、招生等部门", .source, "按照", "国家和本省有关规定", "执行"⟩
theorem rule_09e86461a432_14 (e : Evidence) :
    review check_09e86461a432_14 e = .met ↔ fulfilled check_09e86461a432_14 e :=
  met_iff check_09e86461a432_14 e
example : tests check_09e86461a432_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十条（节选）　省历史文化名城以及历史文化名镇、历史文化名村、历史文化街区、历史地段、历史建筑的保护规划应当与相应的国土空间规划相衔接。
衔接关系核对
-/
def check_4d2c208bd80d_20 : Rule := ⟨"省历史文化名城以及历史文化名镇、历史文化名村、历史文化街区、历史地段、历史建筑的保护规划", .relation, "与", "相应的国土空间规划", "相衔接"⟩
theorem rule_4d2c208bd80d_20 (e : Evidence) :
    review check_4d2c208bd80d_20 e = .met ↔ fulfilled check_4d2c208bd80d_20 e :=
  met_iff check_4d2c208bd80d_20 e
example : tests check_4d2c208bd80d_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第五条（节选）　地名规划应当与城乡规划相协调。
协调关系核对
-/
def check_de589094c9ee_5 : Rule := ⟨"地名规划", .relation, "与", "城乡规划", "相协调"⟩
theorem rule_de589094c9ee_5 (e : Evidence) :
    review check_de589094c9ee_5 e = .met ↔ fulfilled check_de589094c9ee_5 e :=
  met_iff check_de589094c9ee_5 e
example : tests check_de589094c9ee_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八十九条（节选）　省人民代表大会常务委员会附修改意见批准的地方性法规、自治条例和单行条例，报请批准的机关应当依照修改意见进行修改后才能公布实施。
遵照依据核对
-/
def check_a9ef6a47ad76_89 : Rule := ⟨"省人民代表大会常务委员会附修改意见批准的地方性法规、自治条例和单行条例，报请批准的机关", .source, "依照", "修改意见", "进行修改后才能公布实施"⟩
theorem rule_a9ef6a47ad76_89 (e : Evidence) :
    review check_a9ef6a47ad76_89 e = .met ↔ fulfilled check_a9ef6a47ad76_89 e :=
  met_iff check_a9ef6a47ad76_89 e
example : tests check_a9ef6a47ad76_89 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第二十六条（节选）　已经分类投放的生活垃圾，应当按照规定分类收集、分类运输、分类处理。
遵照依据核对
-/
def check_f58a6e422c0b_26 : Rule := ⟨"已经分类投放的生活垃圾，", .source, "按照", "规定分类", "收集、分类运输、分类处理"⟩
theorem rule_f58a6e422c0b_26 (e : Evidence) :
    review check_f58a6e422c0b_26 e = .met ↔ fulfilled check_f58a6e422c0b_26 e :=
  met_iff check_f58a6e422c0b_26 e
example : tests check_f58a6e422c0b_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第二十七条（节选）　从事生活垃圾清扫、收集、运输和处理的单位应当按照合同约定履行工作职责，
遵照依据核对
-/
def check_f58a6e422c0b_27 : Rule := ⟨"从事生活垃圾清扫、收集、运输和处理的单位", .source, "按照", "合同约定", "履行工作职责"⟩
theorem rule_f58a6e422c0b_27 (e : Evidence) :
    review check_f58a6e422c0b_27 e = .met ↔ fulfilled check_f58a6e422c0b_27 e :=
  met_iff check_f58a6e422c0b_27 e
example : tests check_f58a6e422c0b_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第三十五条（节选）　县级人民政府环境卫生主管部门和生活垃圾分类投放管理责任人应当按照相关规划、国家和省的有关技术标准和要求，综合考虑居民数量、产生垃圾总量等因素，
遵照依据核对
-/
def check_f58a6e422c0b_35 : Rule := ⟨"县级人民政府环境卫生主管部门和生活垃圾分类投放管理责任人", .source, "按照", "相关规划、国家和省的有关技术标准和要求", "综合考虑居民数量、产生垃圾总量等因素"⟩
theorem rule_f58a6e422c0b_35 (e : Evidence) :
    review check_f58a6e422c0b_35 e = .met ↔ fulfilled check_f58a6e422c0b_35 e :=
  met_iff check_f58a6e422c0b_35 e
example : tests check_f58a6e422c0b_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第三十六条（节选）　县级人民政府环境卫生主管部门、乡镇人民政府、街道办事处应当按照相关规划、国家和省的有关技术标准和要求建设、改造生活垃圾转运站，
遵照依据核对
-/
def check_f58a6e422c0b_36 : Rule := ⟨"县级人民政府环境卫生主管部门、乡镇人民政府、街道办事处", .source, "按照", "相关规划、国家和省的有关技术标准和要求", "建设、改造生活垃圾转运站"⟩
theorem rule_f58a6e422c0b_36 (e : Evidence) :
    review check_f58a6e422c0b_36 e = .met ↔ fulfilled check_f58a6e422c0b_36 e :=
  met_iff check_f58a6e422c0b_36 e
example : tests check_f58a6e422c0b_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第三十五条（节选）　城市、县土地储备年度计划和土地供应年度计划应当与城乡规划相衔接。
衔接关系核对
-/
def check_af315c3996bd_35 : Rule := ⟨"城市、县土地储备年度计划和土地供应年度计划", .relation, "与", "城乡规划", "相衔接"⟩
theorem rule_af315c3996bd_35 (e : Evidence) :
    review check_af315c3996bd_35 e = .met ↔ fulfilled check_af315c3996bd_35 e :=
  met_iff check_af315c3996bd_35 e
example : tests check_af315c3996bd_35 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第十一条（节选）　控制性详细规划的编制，应当根据城市总体规划和分区规划要求，综合考虑自然环境、人文因素、公众意愿和经济社会发展需要，
遵照依据核对
-/
def check_dca7ece526e2_11 : Rule := ⟨"控制性详细规划的编制，", .source, "根据", "城市总体规划和分区规划要求", "综合考虑自然环境、人文因素、公众意愿和经济社会发展需要"⟩
theorem rule_dca7ece526e2_11 (e : Evidence) :
    review check_dca7ece526e2_11 e = .met ↔ fulfilled check_dca7ece526e2_11 e :=
  met_iff check_dca7ece526e2_11 e
example : tests check_dca7ece526e2_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第十六条（节选）　出租人应当按照租赁合同提供房屋；
遵照依据核对
-/
def check_82befb60cb79_16 : Rule := ⟨"出租人", .source, "按照", "租赁合同", "提供房屋"⟩
theorem rule_82befb60cb79_16 (e : Evidence) :
    review check_82befb60cb79_16 e = .met ↔ fulfilled check_82befb60cb79_16 e :=
  met_iff check_82befb60cb79_16 e
example : tests check_82befb60cb79_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第二十六条（节选）　石油、化工、有机医药及其他生产和使用有机溶剂的企业，应当根据国家和省的标准、技术规范建立泄漏检测与修复制度，对管道、设备进行日常维护、维修，
遵照依据核对
-/
def check_2365ca7868c5_26 : Rule := ⟨"石油、化工、有机医药及其他生产和使用有机溶剂的企业，", .source, "根据", "国家和省的标准、技术规范建立泄漏检测与修复制度", "对管道、设备进行日常维护、维修"⟩
theorem rule_2365ca7868c5_26 (e : Evidence) :
    review check_2365ca7868c5_26 e = .met ↔ fulfilled check_2365ca7868c5_26 e :=
  met_iff check_2365ca7868c5_26 e
example : tests check_2365ca7868c5_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第二十七条（节选）　储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，应当按照国家有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_2365ca7868c5_27 : Rule := ⟨"储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_2365ca7868c5_27 (e : Evidence) :
    review check_2365ca7868c5_27 e = .met ↔ fulfilled check_2365ca7868c5_27 e :=
  met_iff check_2365ca7868c5_27 e
example : tests check_2365ca7868c5_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第三十三条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当通过报刊、广播、电视、网络等多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_50cc24033005_33 : Rule := ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .means, "通过", "报刊、广播、电视、网络等多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_50cc24033005_33 (e : Evidence) :
    review check_50cc24033005_33 e = .met ↔ fulfilled check_50cc24033005_33 e :=
  met_iff check_50cc24033005_33 e
example : tests check_50cc24033005_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二十三条（节选）　台湾同胞投资企业应当按照有关法律、法规，保障其员工的合法权益。
遵照依据核对
-/
def check_96c1fcec6903_23 : Rule := ⟨"台湾同胞投资企业", .source, "按照", "有关法律、法规", "保障其员工的合法权益"⟩
theorem rule_96c1fcec6903_23 (e : Evidence) :
    review check_96c1fcec6903_23 e = .met ↔ fulfilled check_96c1fcec6903_23 e :=
  met_iff check_96c1fcec6903_23 e
example : tests check_96c1fcec6903_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五十六条（节选）　县级以上人民政府民政、人力资源社会保障、卫生健康等部门和残疾人联合会应当采取必要措施，加强低收入妇女、老龄妇女、残疾妇女等困难妇女的权益保障，
明示途径核对
-/
def check_085a7ebd5578_56 : Rule := ⟨"县级以上人民政府民政、人力资源社会保障、卫生健康等部门和残疾人联合会", .means, "采取", "必要措施", "加强低收入妇女、老龄妇女、残疾妇女等困难妇女的权益保障"⟩
theorem rule_085a7ebd5578_56 (e : Evidence) :
    review check_085a7ebd5578_56 e = .met ↔ fulfilled check_085a7ebd5578_56 e :=
  met_iff check_085a7ebd5578_56 e
example : tests check_085a7ebd5578_56 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第二十五条（节选）　从事工艺、设备、产品及包装物设计，应当按照减少资源消耗和废物产生的要求，优先采用无毒、无害、易降解、易拆解、易回收利用的材料和设计方案，
遵照依据核对
-/
def check_c16cb11b4deb_25 : Rule := ⟨"从事工艺、设备、产品及包装物设计，", .source, "按照", "减少资源消耗和废物产生的要求", "优先采用无毒、无害、易降解、易拆解、易回收利用的材料和设计方案"⟩
theorem rule_c16cb11b4deb_25 (e : Evidence) :
    review check_c16cb11b4deb_25 e = .met ↔ fulfilled check_c16cb11b4deb_25 e :=
  met_iff check_c16cb11b4deb_25 e
example : tests check_c16cb11b4deb_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第六十三条（节选）　新建的无障碍设施应当与周边的无障碍设施相衔接。
衔接关系核对
-/
def check_effc2d126e0f_63 : Rule := ⟨"新建的无障碍设施", .relation, "与", "周边的无障碍设施", "相衔接"⟩
theorem rule_effc2d126e0f_63 (e : Evidence) :
    review check_effc2d126e0f_63 e = .met ↔ fulfilled check_effc2d126e0f_63 e :=
  met_iff check_effc2d126e0f_63 e
example : tests check_effc2d126e0f_63 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第八条（节选）　编制和修改其他规划，涉及珠江三角洲地区的，应当与规划纲要相衔接。
衔接关系核对
-/
def check_7ac62ae1d96d_8 : Rule := ⟨"编制和修改其他规划，涉及珠江三角洲地区的，", .relation, "与", "规划纲要", "相衔接"⟩
theorem rule_7ac62ae1d96d_8 (e : Evidence) :
    review check_7ac62ae1d96d_8 e = .met ↔ fulfilled check_7ac62ae1d96d_8 e :=
  met_iff check_7ac62ae1d96d_8 e
example : tests check_7ac62ae1d96d_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第二十六条（节选）　封山育林期满，县级以上林业行政主管部门应当按照国家封山育林技术规程组织验收，
遵照依据核对
-/
def check_5507fd7bc510_26 : Rule := ⟨"封山育林期满，县级以上林业行政主管部门", .source, "按照", "国家封山育林技术规程", "组织验收"⟩
theorem rule_5507fd7bc510_26 (e : Evidence) :
    review check_5507fd7bc510_26 e = .met ↔ fulfilled check_5507fd7bc510_26 e :=
  met_iff check_5507fd7bc510_26 e
example : tests check_5507fd7bc510_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第九条（节选）　公共文化设施建设应当与经济社会发展和文化发展需要相适应，
适应关系核对
-/
def check_296539ecca20_9 : Rule := ⟨"公共文化设施建设", .relation, "与", "经济社会发展和文化发展需要", "相适应"⟩
theorem rule_296539ecca20_9 (e : Evidence) :
    review check_296539ecca20_9 e = .met ↔ fulfilled check_296539ecca20_9 e :=
  met_iff check_296539ecca20_9 e
example : tests check_296539ecca20_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第二十一条（节选）　各级人民政府应当根据旅游发展规划和专项规划，加强对民宿经营管理的引导，
遵照依据核对
-/
def check_42272f657f0e_21 : Rule := ⟨"各级人民政府", .source, "根据", "旅游发展规划和专项规划", "加强对民宿经营管理的引导"⟩
theorem rule_42272f657f0e_21 (e : Evidence) :
    review check_42272f657f0e_21 e = .met ↔ fulfilled check_42272f657f0e_21 e :=
  met_iff check_42272f657f0e_21 e
example : tests check_42272f657f0e_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第二十六条（节选）　编制旅游规划应当与国土空间规划、生态红线区域保护规划、环境保护规划、水土保持规划、海洋功能区划以及风景名胜区、自然保护区、文物保护区、饮用水源地、森林公园、地质公园、湿地等保护和利用规划相衔接，
衔接关系核对
-/
def check_42272f657f0e_26 : Rule := ⟨"编制旅游规划", .relation, "与", "国土空间规划、生态红线区域保护规划、环境保护规划、水土保持规划、海洋功能区划以及风景名胜区、自然保护区、文物保护区、饮用水源地、森林公园、地质公园、湿地等保护和利用规划", "相衔接"⟩
theorem rule_42272f657f0e_26 (e : Evidence) :
    review check_42272f657f0e_26 e = .met ↔ fulfilled check_42272f657f0e_26 e :=
  met_iff check_42272f657f0e_26 e
example : tests check_42272f657f0e_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第十五条（节选）　学校应当采取有效措施，协调各门课程的作业量，
明示途径核对
-/
def check_a2efe1393b67_15 : Rule := ⟨"学校", .means, "采取", "有效措施", "协调各门课程的作业量"⟩
theorem rule_a2efe1393b67_15 (e : Evidence) :
    review check_a2efe1393b67_15 e = .met ↔ fulfilled check_a2efe1393b67_15 e :=
  met_iff check_a2efe1393b67_15 e
example : tests check_a2efe1393b67_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第四条（节选）　任届期间，具体职数需调整的，村民委员会应当按照规定程序报批备案后组织实施。
遵照依据核对
-/
def check_d7af62f10d57_4 : Rule := ⟨"任届期间，具体职数需调整的，村民委员会", .source, "按照", "规定程序", "报批备案后组织实施"⟩
theorem rule_d7af62f10d57_4 (e : Evidence) :
    review check_d7af62f10d57_4 e = .met ↔ fulfilled check_d7af62f10d57_4 e :=
  met_iff check_d7af62f10d57_4 e
example : tests check_d7af62f10d57_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第六条（节选）　发生林权争议，人民政府应当采取有效措施防止争议升级和事态扩大。
明示途径核对
-/
def check_49b213a3db02_6 : Rule := ⟨"发生林权争议，人民政府", .means, "采取", "有效措施", "防止争议升级和事态扩大"⟩
theorem rule_49b213a3db02_6 (e : Evidence) :
    review check_49b213a3db02_6 e = .met ↔ fulfilled check_49b213a3db02_6 e :=
  met_iff check_49b213a3db02_6 e
example : tests check_49b213a3db02_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第三十四条（节选）　省、地级以上市人民政府应当采取措施，建立和完善信息系统，
明示途径核对
-/
def check_cc1bc7fc310f_34 : Rule := ⟨"省、地级以上市人民政府", .means, "采取", "措施", "建立和完善信息系统"⟩
theorem rule_cc1bc7fc310f_34 (e : Evidence) :
    review check_cc1bc7fc310f_34 e = .met ↔ fulfilled check_cc1bc7fc310f_34 e :=
  met_iff check_cc1bc7fc310f_34 e
example : tests check_cc1bc7fc310f_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第二十条（节选）　在核事故应急响应过程中，省人民政府指定的部门应当按照国家和省的有关规定，将事故处置基本情况、需要采取的防护措施以及公众关注的其他突出问题及时告知当地公众，
遵照依据核对
-/
def check_c7da45bb7b2d_20 : Rule := ⟨"在核事故应急响应过程中，省人民政府指定的部门", .source, "按照", "国家和省的有关规定", "将事故处置基本情况、需要采取的防护措施以及公众关注的其他突出问题及时告知当地公众"⟩
theorem rule_c7da45bb7b2d_20 (e : Evidence) :
    review check_c7da45bb7b2d_20 e = .met ↔ fulfilled check_c7da45bb7b2d_20 e :=
  met_iff check_c7da45bb7b2d_20 e
example : tests check_c7da45bb7b2d_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第五十五条（节选）　水生态环境质量未达到控制目标要求的，责任方应当采取有效措施，限期达标。
明示途径核对
-/
def check_fa0ffd2b5a0f_55 : Rule := ⟨"水生态环境质量未达到控制目标要求的，责任方", .means, "采取", "有效措施", "限期达标"⟩
theorem rule_fa0ffd2b5a0f_55 (e : Evidence) :
    review check_fa0ffd2b5a0f_55 e = .met ↔ fulfilled check_fa0ffd2b5a0f_55 e :=
  met_iff check_fa0ffd2b5a0f_55 e
example : tests check_fa0ffd2b5a0f_55 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第二十八条（节选）　县级以上人民政府应当采取措施，保护具有重要历史文化价值的河道水域及水陂、堤防、闸坝等水利工程建筑物、构筑物和文化遗址，
明示途径核对
-/
def check_0a4d2fb00dff_28 : Rule := ⟨"县级以上人民政府", .means, "采取", "措施", "保护具有重要历史文化价值的河道水域及水陂、堤防、闸坝等水利工程建筑物、构筑物和文化遗址"⟩
theorem rule_0a4d2fb00dff_28 (e : Evidence) :
    review check_0a4d2fb00dff_28 e = .met ↔ fulfilled check_0a4d2fb00dff_28 e :=
  met_iff check_0a4d2fb00dff_28 e
example : tests check_0a4d2fb00dff_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第十三条（节选）　同一项目用海，应当依据总体设计，整体提出申请，
遵照依据核对
-/
def check_fc170a2f30e4_13 : Rule := ⟨"同一项目用海，", .source, "依据", "总体设计", "整体提出申请"⟩
theorem rule_fc170a2f30e4_13 (e : Evidence) :
    review check_fc170a2f30e4_13 e = .met ↔ fulfilled check_fc170a2f30e4_13 e :=
  met_iff check_fc170a2f30e4_13 e
example : tests check_fc170a2f30e4_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十八条（节选）　合作区应当采取多元化措施，营造贸易投资便利、行政审批高效、政务服务规范、制度机制完善的营商环境，
明示途径核对
-/
def check_4b047e1ff6a9_38 : Rule := ⟨"合作区", .means, "采取", "多元化措施", "营造贸易投资便利、行政审批高效、政务服务规范、制度机制完善的营商环境"⟩
theorem rule_4b047e1ff6a9_38 (e : Evidence) :
    review check_4b047e1ff6a9_38 e = .met ↔ fulfilled check_4b047e1ff6a9_38 e :=
  met_iff check_4b047e1ff6a9_38 e
example : tests check_4b047e1ff6a9_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第三十一条（节选）　对外开放港口设施经营人和管理人，应当按照国家有关规定，对港口设施进行保安评估，
遵照依据核对
-/
def check_5cb5fa1f73a2_31 : Rule := ⟨"对外开放港口设施经营人和管理人，", .source, "按照", "国家有关规定", "对港口设施进行保安评估"⟩
theorem rule_5cb5fa1f73a2_31 (e : Evidence) :
    review check_5cb5fa1f73a2_31 e = .met ↔ fulfilled check_5cb5fa1f73a2_31 e :=
  met_iff check_5cb5fa1f73a2_31 e
example : tests check_5cb5fa1f73a2_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第三十五条（节选）　业主委员会应当按季度在物业管理区域的显著位置公布工作经费的使用情况，接受业主监督。
遵照依据核对
-/
def check_ed8512bba398_35 : Rule := ⟨"业主委员会", .source, "按", "季度在物业管理区域的显著位置公布工作经费的使用情况", "接受业主监督"⟩
theorem rule_ed8512bba398_35 (e : Evidence) :
    review check_ed8512bba398_35 e = .met ↔ fulfilled check_ed8512bba398_35 e :=
  met_iff check_ed8512bba398_35 e
example : tests check_ed8512bba398_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第三十七条（节选）　实行政府指导价的前期物业服务费标准，应当按照政府指导价的有关规定执行。
遵照依据核对
-/
def check_ed8512bba398_37 : Rule := ⟨"实行政府指导价的前期物业服务费标准，", .source, "按照", "政府指导价的有关规定", "执行"⟩
theorem rule_ed8512bba398_37 (e : Evidence) :
    review check_ed8512bba398_37 e = .met ↔ fulfilled check_ed8512bba398_37 e :=
  met_iff check_ed8512bba398_37 e
example : tests check_ed8512bba398_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第十四条（节选）　填海工程应当采取先围后填的方式进行。
明示途径核对
-/
def check_64dad8361302_14 : Rule := ⟨"填海工程", .means, "采取", "先围后填的方式", "进行"⟩
theorem rule_64dad8361302_14 (e : Evidence) :
    review check_64dad8361302_14 e = .met ↔ fulfilled check_64dad8361302_14 e :=
  met_iff check_64dad8361302_14 e
example : tests check_64dad8361302_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第十六条（节选）　船舶依法航经海洋自然保护区的，应当采取限制航行速度等措施，防止对海洋保护动物的伤害。
明示途径核对
-/
def check_64dad8361302_16 : Rule := ⟨"船舶依法航经海洋自然保护区的，", .means, "采取", "限制航行速度等措施", "防止对海洋保护动物的伤害"⟩
theorem rule_64dad8361302_16 (e : Evidence) :
    review check_64dad8361302_16 e = .met ↔ fulfilled check_64dad8361302_16 e :=
  met_iff check_64dad8361302_16 e
example : tests check_64dad8361302_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第十条（节选）　报刊、广播、电视、互联网等媒体应当通过多种形式宣传社会救助活动和有关社会救助的法律、法规、政策。
明示途径核对
-/
def check_8df9b92c80c1_10 : Rule := ⟨"报刊、广播、电视、互联网等媒体", .means, "通过", "多种形式", "宣传社会救助活动和有关社会救助的法律、法规、政策"⟩
theorem rule_8df9b92c80c1_10 (e : Evidence) :
    review check_8df9b92c80c1_10 e = .met ↔ fulfilled check_8df9b92c80c1_10 e :=
  met_iff check_8df9b92c80c1_10 e
example : tests check_8df9b92c80c1_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第五十条（节选）　最低生活保障家庭有劳动能力的成员均处于失业状态的，县级以上人民政府应当采取有针对性的措施，确保该家庭至少有一人就业。
明示途径核对
-/
def check_8df9b92c80c1_50 : Rule := ⟨"最低生活保障家庭有劳动能力的成员均处于失业状态的，县级以上人民政府", .means, "采取", "有针对性的措施", "确保该家庭至少有一人就业"⟩
theorem rule_8df9b92c80c1_50 (e : Evidence) :
    review check_8df9b92c80c1_50 e = .met ↔ fulfilled check_8df9b92c80c1_50 e :=
  met_iff check_8df9b92c80c1_50 e
example : tests check_8df9b92c80c1_50 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第十八条（节选）　图书馆、博物馆、文化馆、体育馆等公共文化体育设施管理单位应当通过举办社会科学知识讲座、报告、座谈会、交流会、研讨会及各类知识展览和竞赛等形式，开展社会科学普及活动。
明示途径核对
-/
def check_c2e25f8bfe74_18 : Rule := ⟨"图书馆、博物馆、文化馆、体育馆等公共文化体育设施管理单位", .means, "通过", "举办社会科学知识讲座、报告、座谈会、交流会、研讨会及各类知识展览和竞赛等形式", "开展社会科学普及活动"⟩
theorem rule_c2e25f8bfe74_18 (e : Evidence) :
    review check_c2e25f8bfe74_18 e = .met ↔ fulfilled check_c2e25f8bfe74_18 e :=
  met_iff check_c2e25f8bfe74_18 e
example : tests check_c2e25f8bfe74_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十条（节选）　广场、公园、机场、车站、码头、影剧院、风景名胜区等公共场所经营管理单位，应当通过在其公共场所设立社会科学普及宣传栏、橱窗、画廊以及摆放社会科学普及读物等形式，开展社会科学普及活动。
明示途径核对
-/
def check_c2e25f8bfe74_20 : Rule := ⟨"广场、公园、机场、车站、码头、影剧院、风景名胜区等公共场所经营管理单位，", .means, "通过", "在其公共场所设立社会科学普及宣传栏、橱窗、画廊以及摆放社会科学普及读物等形式", "开展社会科学普及活动"⟩
theorem rule_c2e25f8bfe74_20 (e : Evidence) :
    review check_c2e25f8bfe74_20 e = .met ↔ fulfilled check_c2e25f8bfe74_20 e :=
  met_iff check_c2e25f8bfe74_20 e
example : tests check_c2e25f8bfe74_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第二十二条（节选）　政府粮食储备的采购和销售应当按照国家规定的方式进行。
遵照依据核对
-/
def check_456221371312_22 : Rule := ⟨"政府粮食储备的采购和销售", .source, "按照", "国家规定的方式", "进行"⟩
theorem rule_456221371312_22 (e : Evidence) :
    review check_456221371312_22 e = .met ↔ fulfilled check_456221371312_22 e :=
  met_iff check_456221371312_22 e
example : tests check_456221371312_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第三十四条（节选）　地级以上市人民政府应当根据省人民政府的决定，统筹本行政区域粮食应急预案的制定工作。
遵照依据核对
-/
def check_456221371312_34 : Rule := ⟨"地级以上市人民政府", .source, "根据", "省人民政府的决定", "统筹本行政区域粮食应急预案的制定工作"⟩
theorem rule_456221371312_34 (e : Evidence) :
    review check_456221371312_34 e = .met ↔ fulfilled check_456221371312_34 e :=
  met_iff check_456221371312_34 e
example : tests check_456221371312_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第八条（节选）　县级以上红十字会应当按照国家有关规定，对为红十字事业做出突出贡献的单位和个人给予表彰奖励，
遵照依据核对
-/
def check_fc2036c8f60a_8 : Rule := ⟨"县级以上红十字会", .source, "按照", "国家有关规定", "对为红十字事业做出突出贡献的单位和个人给予表彰奖励"⟩
theorem rule_fc2036c8f60a_8 (e : Evidence) :
    review check_fc2036c8f60a_8 e = .met ↔ fulfilled check_fc2036c8f60a_8 e :=
  met_iff check_fc2036c8f60a_8 e
example : tests check_fc2036c8f60a_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第十七条（节选）　统计调查应当按照统计调查制度组织实施。
遵照依据核对
-/
def check_61ad0282761c_17 : Rule := ⟨"统计调查", .source, "按照", "统计调查制度", "组织实施"⟩
theorem rule_61ad0282761c_17 (e : Evidence) :
    review check_61ad0282761c_17 e = .met ↔ fulfilled check_61ad0282761c_17 e :=
  met_iff check_61ad0282761c_17 e
example : tests check_61ad0282761c_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第十七条（节选）　职业学校、职业培训机构的设立、变更和终止，应当按照国家和省有关规定执行。
遵照依据核对
-/
def check_dcad5e46f835_17 : Rule := ⟨"职业学校、职业培训机构的设立、变更和终止，", .source, "按照", "国家和省有关规定", "执行"⟩
theorem rule_dcad5e46f835_17 (e : Evidence) :
    review check_dcad5e46f835_17 e = .met ↔ fulfilled check_dcad5e46f835_17 e :=
  met_iff check_dcad5e46f835_17 e
example : tests check_dcad5e46f835_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第三条（节选）　行政机构设置和编制管理工作，应当按照经济社会全面协调可持续发展的要求，适应全面履行职能的需要，
遵照依据核对
-/
def check_1606ed57b61b_3 : Rule := ⟨"行政机构设置和编制管理工作，", .source, "按照", "经济社会全面协调可持续发展的要求", "适应全面履行职能的需要"⟩
theorem rule_1606ed57b61b_3 (e : Evidence) :
    review check_1606ed57b61b_3 e = .met ↔ fulfilled check_1606ed57b61b_3 e :=
  met_iff check_1606ed57b61b_3 e
example : tests check_1606ed57b61b_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第十一条（节选）　地方各级人民政府应当采取措施，预防、控制野生动物可能造成的危害，
明示途径核对
-/
def check_325032f06bc0_11 : Rule := ⟨"地方各级人民政府", .means, "采取", "措施", "预防、控制野生动物可能造成的危害"⟩
theorem rule_325032f06bc0_11 (e : Evidence) :
    review check_325032f06bc0_11 e = .met ↔ fulfilled check_325032f06bc0_11 e :=
  met_iff check_325032f06bc0_11 e
example : tests check_325032f06bc0_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十五条（节选）　铁路监督管理机构、铁路运输企业制定突发事件应急预案，应当与地方人民政府相关应急预案相衔接，
衔接关系核对
-/
def check_e0da50bc38ba_15 : Rule := ⟨"铁路监督管理机构、铁路运输企业制定突发事件应急预案，", .relation, "与", "地方人民政府相关应急预案", "相衔接"⟩
theorem rule_e0da50bc38ba_15 (e : Evidence) :
    review check_e0da50bc38ba_15 e = .met ↔ fulfilled check_e0da50bc38ba_15 e :=
  met_iff check_e0da50bc38ba_15 e
example : tests check_e0da50bc38ba_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三十五条（节选）　海事管理机构应当根据商船的抗风能力实行分类管理。
遵照依据核对
-/
def check_86217c80e785_35 : Rule := ⟨"海事管理机构", .source, "根据", "商船的抗风能力实行分类", "管理"⟩
theorem rule_86217c80e785_35 (e : Evidence) :
    review check_86217c80e785_35 e = .met ↔ fulfilled check_86217c80e785_35 e :=
  met_iff check_86217c80e785_35 e
example : tests check_86217c80e785_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第四十条（节选）　地震临震预报发布后，预报区内各级人民政府及其有关部门应当按照地震应急预案的要求，动员组织社会力量，
遵照依据核对
-/
def check_eb38f7e91d65_40 : Rule := ⟨"地震临震预报发布后，预报区内各级人民政府及其有关部门", .source, "按照", "地震应急预案的要求", "动员组织社会力量"⟩
theorem rule_eb38f7e91d65_40 (e : Evidence) :
    review check_eb38f7e91d65_40 e = .met ↔ fulfilled check_eb38f7e91d65_40 e :=
  met_iff check_eb38f7e91d65_40 e
example : tests check_eb38f7e91d65_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第三十八条（节选）　县级以上人民政府及其文化主管部门和报刊、广播、电视、互联网等媒体，应当通过非物质文化遗产代表性项目专题展示、专栏介绍等方式，普及非物质文化遗产知识，
明示途径核对
-/
def check_f545c813c3d9_38 : Rule := ⟨"县级以上人民政府及其文化主管部门和报刊、广播、电视、互联网等媒体，", .means, "通过", "非物质文化遗产代表性项目专题展示、专栏介绍等方式", "普及非物质文化遗产知识"⟩
theorem rule_f545c813c3d9_38 (e : Evidence) :
    review check_f545c813c3d9_38 e = .met ↔ fulfilled check_f545c813c3d9_38 e :=
  met_iff check_f545c813c3d9_38 e
example : tests check_f545c813c3d9_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第四十条（节选）　各级人民代表大会常务委员会应当结合本级人民政府提出的上一年度预算执行和其他财政收支的审计工作报告，对本级决算草案进行审查。
结合情形核对
-/
def check_591612901918_40 : Rule := ⟨"各级人民代表大会常务委员会", .circumstance, "结合", "本级人民政府提出的上一年度预算执行和其他财政收支的审计工作报告", "对本级决算草案进行审查"⟩
theorem rule_591612901918_40 (e : Evidence) :
    review check_591612901918_40 e = .met ↔ fulfilled check_591612901918_40 e :=
  met_iff check_591612901918_40 e
example : tests check_591612901918_40 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第十七条（节选）　散装食品标注的生产日期应当与食品出厂时标注的生产日期相一致。
一致关系核对
-/
def check_963e732d8d37_17 : Rule := ⟨"散装食品标注的生产日期", .relation, "与", "食品出厂时标注的生产日期", "相一致"⟩
theorem rule_963e732d8d37_17 (e : Evidence) :
    review check_963e732d8d37_17 e = .met ↔ fulfilled check_963e732d8d37_17 e :=
  met_iff check_963e732d8d37_17 e
example : tests check_963e732d8d37_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第四十一条（节选）　食品小作坊和食品摊贩在生产经营过程中产生的废弃物应当按照国家和省有关规定处理，
遵照依据核对
-/
def check_3a2b557dc59b_41 : Rule := ⟨"食品小作坊和食品摊贩在生产经营过程中产生的废弃物", .source, "按照", "国家和省有关规定", "处理"⟩
theorem rule_3a2b557dc59b_41 (e : Evidence) :
    review check_3a2b557dc59b_41 e = .met ↔ fulfilled check_3a2b557dc59b_41 e :=
  met_iff check_3a2b557dc59b_41 e
example : tests check_3a2b557dc59b_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第六条（节选）　经营高危险性体育项目依法需要办理环保、消防、卫生、安全等其他审批手续的，经营者应当按照有关规定办理。
遵照依据核对
-/
def check_85a933f48918_6 : Rule := ⟨"经营高危险性体育项目依法需要办理环保、消防、卫生、安全等其他审批手续的，经营者", .source, "按照", "有关规定", "办理"⟩
theorem rule_85a933f48918_6 (e : Evidence) :
    review check_85a933f48918_6 e = .met ↔ fulfilled check_85a933f48918_6 e :=
  met_iff check_85a933f48918_6 e
example : tests check_85a933f48918_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

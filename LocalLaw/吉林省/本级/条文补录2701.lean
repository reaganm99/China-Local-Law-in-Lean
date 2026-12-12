import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第五十九条（节选）　县级以上人民政府应当通过出资新设、增资扩股、引入社会资本等方式，发展政府性融资担保机构，
明示途径核对
-/
def check_f3f86511181f_59 : Rule := ⟨"县级以上人民政府", .means, "通过", "出资新设、增资扩股、引入社会资本等方式", "发展政府性融资担保机构"⟩
theorem rule_f3f86511181f_59 (e : Evidence) :
    review check_f3f86511181f_59 e = .met ↔ fulfilled check_f3f86511181f_59 e :=
  met_iff check_f3f86511181f_59 e
example : tests check_f3f86511181f_59 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第十四条（节选）　具有资质认定的检测机构从事保健用品检测时，应当按照保健用品检测与评价技术规范，对保健用品进行安全性、保健功能学和卫生学检测。
遵照依据核对
-/
def check_ab354f853351_14 : Rule := ⟨"具有资质认定的检测机构从事保健用品检测时，", .source, "按照", "保健用品检测与评价技术规范", "对保健用品进行安全性、保健功能学和卫生学检测"⟩
theorem rule_ab354f853351_14 (e : Evidence) :
    review check_ab354f853351_14 e = .met ↔ fulfilled check_ab354f853351_14 e :=
  met_iff check_ab354f853351_14 e
example : tests check_ab354f853351_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第八条（节选）　建设单位应当按照有关法律、法规以及国家和省有关规定，对公路水运工程项目勘察、设计、施工、监理、试验检测进行招标，
遵照依据核对
-/
def check_67bb7440d11e_8 : Rule := ⟨"建设单位", .source, "按照", "有关法律、法规以及国家和省有关规定", "对公路水运工程项目勘察、设计、施工、监理、试验检测进行招标"⟩
theorem rule_67bb7440d11e_8 (e : Evidence) :
    review check_67bb7440d11e_8 e = .met ↔ fulfilled check_67bb7440d11e_8 e :=
  met_iff check_67bb7440d11e_8 e
example : tests check_67bb7440d11e_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第二十五条（节选）　监理单位应当按照有关法律、法规和工程建设强制性标准以及监理规范、设计文件和监理合同，代表建设单位对公路水运工程实施监理，
遵照依据核对
-/
def check_67bb7440d11e_25 : Rule := ⟨"监理单位", .source, "按照", "有关法律、法规和工程建设强制性标准以及监理规范、设计文件和监理合同", "代表建设单位对公路水运工程实施监理"⟩
theorem rule_67bb7440d11e_25 (e : Evidence) :
    review check_67bb7440d11e_25 e = .met ↔ fulfilled check_67bb7440d11e_25 e :=
  met_iff check_67bb7440d11e_25 e
example : tests check_67bb7440d11e_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第三条（节选）　养老服务发展应当与经济社会发展水平相适应，
适应关系核对
-/
def check_7b8e5a0b6768_3 : Rule := ⟨"养老服务发展", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_7b8e5a0b6768_3 (e : Evidence) :
    review check_7b8e5a0b6768_3 e = .met ↔ fulfilled check_7b8e5a0b6768_3 e :=
  met_iff check_7b8e5a0b6768_3 e
example : tests check_7b8e5a0b6768_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第三十三条（节选）　受种子生产经营企业委托代销其种子的单位和个人，应当按照委托代销协议确定的经营范围、品种、数量从事代销活动，
遵照依据核对
-/
def check_77ac511e913e_33 : Rule := ⟨"受种子生产经营企业委托代销其种子的单位和个人，", .source, "按照", "委托代销协议", "确定的经营范围、品种、数量从事代销活动"⟩
theorem rule_77ac511e913e_33 (e : Evidence) :
    review check_77ac511e913e_33 e = .met ↔ fulfilled check_77ac511e913e_33 e :=
  met_iff check_77ac511e913e_33 e
example : tests check_77ac511e913e_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第六条（节选）　农村公路规划应当依据国民经济和社会发展规划，符合国土空间规划，
遵照依据核对
-/
def check_2bc483dbde76_6 : Rule := ⟨"农村公路规划", .source, "依据", "国民经济和社会发展规划", "符合国土空间规划"⟩
theorem rule_2bc483dbde76_6 (e : Evidence) :
    review check_2bc483dbde76_6 e = .met ↔ fulfilled check_2bc483dbde76_6 e :=
  met_iff check_2bc483dbde76_6 e
example : tests check_2bc483dbde76_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第三十四条（节选）　财政专项扶贫资金应当按照贫困人口数量、地方人均财力、农民人均纯收入、国家和省农村扶贫开发政策、扶贫工作绩效考评结果等因素进行分配。
遵照依据核对
-/
def check_60469e0e59da_34 : Rule := ⟨"财政专项扶贫资金", .source, "按照", "贫困人口数量、地方人均财力、农民人均纯收入、国家和省农村扶贫开发政策、扶贫工作绩效考评结果等因素", "进行分配"⟩
theorem rule_60469e0e59da_34 (e : Evidence) :
    review check_60469e0e59da_34 e = .met ↔ fulfilled check_60469e0e59da_34 e :=
  met_iff check_60469e0e59da_34 e
example : tests check_60469e0e59da_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第十五条（节选）　农村水利工程的资金投放，应当按照农村水利工程建设规划，本着先重后轻，
遵照依据核对
-/
def check_0499cfb75e65_15 : Rule := ⟨"农村水利工程的资金投放，", .source, "按照", "农村水利工程建设规划", "本着先重后轻"⟩
theorem rule_0499cfb75e65_15 (e : Evidence) :
    review check_0499cfb75e65_15 e = .met ↔ fulfilled check_0499cfb75e65_15 e :=
  met_iff check_0499cfb75e65_15 e
example : tests check_0499cfb75e65_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三十二条（节选）　农村水利工程应当根据工程类别划定不同的管理和保护范围，树立界标。
遵照依据核对
-/
def check_0499cfb75e65_32 : Rule := ⟨"农村水利工程", .source, "根据", "工程类别划定不同的管理和保护范围", "树立界标"⟩
theorem rule_0499cfb75e65_32 (e : Evidence) :
    review check_0499cfb75e65_32 e = .met ↔ fulfilled check_0499cfb75e65_32 e :=
  met_iff check_0499cfb75e65_32 e
example : tests check_0499cfb75e65_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第十八条（节选）　农民专业合作社应当按照有关法律、法规履行黑土地保护相关义务，
遵照依据核对
-/
def check_9b3e29d2d188_18 : Rule := ⟨"农民专业合作社", .source, "按照", "有关法律、法规", "履行黑土地保护相关义务"⟩
theorem rule_9b3e29d2d188_18 (e : Evidence) :
    review check_9b3e29d2d188_18 e = .met ↔ fulfilled check_9b3e29d2d188_18 e :=
  met_iff check_9b3e29d2d188_18 e
example : tests check_9b3e29d2d188_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第二十二条（节选）　依法订立的劳动合同具有约束力，用人单位与劳动者应当按照劳动合同的约定，全面履行各自的义务。
遵照依据核对
-/
def check_3d8c3a79e706_22 : Rule := ⟨"依法订立的劳动合同具有约束力，用人单位与劳动者", .source, "按照", "劳动合同的约定", "全面履行各自的义务"⟩
theorem rule_3d8c3a79e706_22 (e : Evidence) :
    review check_3d8c3a79e706_22 e = .met ↔ fulfilled check_3d8c3a79e706_22 e :=
  met_iff check_3d8c3a79e706_22 e
example : tests check_3d8c3a79e706_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第二十七条（节选）　历史文化名城、名镇、名村所在地市（州）、县（市、区）人民政府应当根据当地经济社会发展水平，调控人口数量，
遵照依据核对
-/
def check_cb72b751a051_27 : Rule := ⟨"历史文化名城、名镇、名村所在地市（州）、县（市、区）人民政府", .source, "根据", "当地经济社会发展水平", "调控人口数量"⟩
theorem rule_cb72b751a051_27 (e : Evidence) :
    review check_cb72b751a051_27 e = .met ↔ fulfilled check_cb72b751a051_27 e :=
  met_iff check_cb72b751a051_27 e
example : tests check_cb72b751a051_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十九条（节选）　历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑所在地城市、县人民政府应当立足白山松水、黑土地等地方特色，加强对当地风物特产、民间文学、传统技艺、民风民俗、传统医药等非物质文化遗产和历史文化资源的搜集、整理、研究，
结合情形核对
-/
def check_cb72b751a051_39 : Rule := ⟨"历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑所在地城市、县人民政府", .circumstance, "立足", "白山松水、黑土地等地方特色", "加强对当地风物特产、民间文学、传统技艺、民风民俗、传统医药等非物质文化遗产和历史文化资源的搜集、整理、研究"⟩
theorem rule_cb72b751a051_39 (e : Evidence) :
    review check_cb72b751a051_39 e = .met ↔ fulfilled check_cb72b751a051_39 e :=
  met_iff check_cb72b751a051_39 e
example : tests check_cb72b751a051_39 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第十六条（节选）　市（州）、县（市）人民政府应当按照国家规定的城市容貌标准进行市容管理。
遵照依据核对
-/
def check_fc175734a1ee_16 : Rule := ⟨"市（州）、县（市）人民政府", .source, "按照", "国家规定的城市容貌标准", "进行市容管理"⟩
theorem rule_fc175734a1ee_16 (e : Evidence) :
    review check_fc175734a1ee_16 e = .met ↔ fulfilled check_fc175734a1ee_16 e :=
  met_iff check_fc175734a1ee_16 e
example : tests check_fc175734a1ee_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第十条（节选）　城镇饮用水水源的保护活动应当按批准的规划实施。
遵照依据核对
-/
def check_38d11e89674b_10 : Rule := ⟨"城镇饮用水水源的保护活动", .source, "按", "批准的规划", "实施"⟩
theorem rule_38d11e89674b_10 (e : Evidence) :
    review check_38d11e89674b_10 e = .met ↔ fulfilled check_38d11e89674b_10 e :=
  met_iff check_38d11e89674b_10 e
example : tests check_38d11e89674b_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第二十八条（节选）　省人民政府应当按照国家下达的总量控制目标和大气环境质量改善工作的需要，将重点大气污染物排放总量控制指标分解到市（州）、县（市）人民政府。
遵照依据核对
-/
def check_0ca52f429a69_28 : Rule := ⟨"省人民政府", .source, "按照", "国家下达的总量控制目标和大气环境质量改善工作的需要", "将重点大气污染物排放总量控制指标分解到市（州）、县（市）人民政府"⟩
theorem rule_0ca52f429a69_28 (e : Evidence) :
    review check_0ca52f429a69_28 e = .met ↔ fulfilled check_0ca52f429a69_28 e :=
  met_iff check_0ca52f429a69_28 e
example : tests check_0ca52f429a69_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第三十三条（节选）　大气污染防治规划应当与国土空间规划等相衔接。
衔接关系核对
-/
def check_0ca52f429a69_33 : Rule := ⟨"大气污染防治规划", .relation, "与", "国土空间规划等", "相衔接"⟩
theorem rule_0ca52f429a69_33 (e : Evidence) :
    review check_0ca52f429a69_33 e = .met ↔ fulfilled check_0ca52f429a69_33 e :=
  met_iff check_0ca52f429a69_33 e
example : tests check_0ca52f429a69_33 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第十二条（节选）　企业职工代表大会和工会委员会中女代表、女委员的比例，应当与女职工所占的比例相适应。
适应关系核对
-/
def check_f642563e0525_12 : Rule := ⟨"企业职工代表大会和工会委员会中女代表、女委员的比例，", .relation, "与", "女职工所占的比例", "相适应"⟩
theorem rule_f642563e0525_12 (e : Evidence) :
    review check_f642563e0525_12 e = .met ↔ fulfilled check_f642563e0525_12 e :=
  met_iff check_f642563e0525_12 e
example : tests check_f642563e0525_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第十六条（节选）　政府、社会、学校应当采取有效措施，解决适龄女性儿童少年就学存在的实际困难，
明示途径核对
-/
def check_f642563e0525_16 : Rule := ⟨"政府、社会、学校", .means, "采取", "有效措施", "解决适龄女性儿童少年就学存在的实际困难"⟩
theorem rule_f642563e0525_16 (e : Evidence) :
    review check_f642563e0525_16 e = .met ↔ fulfilled check_f642563e0525_16 e :=
  met_iff check_f642563e0525_16 e
example : tests check_f642563e0525_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第二十一条（节选）　女职工在经期、孕期、产期、哺乳期受特殊保护，用人单位应当按照有关规定减少劳动定额、缩短劳动时间、降低劳动强度，
遵照依据核对
-/
def check_f642563e0525_21 : Rule := ⟨"女职工在经期、孕期、产期、哺乳期受特殊保护，用人单位", .source, "按照", "有关规定", "减少劳动定额、缩短劳动时间、降低劳动强度"⟩
theorem rule_f642563e0525_21 (e : Evidence) :
    review check_f642563e0525_21 e = .met ↔ fulfilled check_f642563e0525_21 e :=
  met_iff check_f642563e0525_21 e
example : tests check_f642563e0525_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十三条（节选）　矿山井下巷道和采掘工作面必须根据地质条件和顶板状况按规程要求进行支护，
遵照依据核对
-/
def check_6661b50fcd3a_13 : Rule := ⟨"矿山井下巷道和采掘工作面", .source, "根据", "地质条件和顶板状况按规程要求", "进行支护"⟩
theorem rule_6661b50fcd3a_13 (e : Evidence) :
    review check_6661b50fcd3a_13 e = .met ↔ fulfilled check_6661b50fcd3a_13 e :=
  met_iff check_6661b50fcd3a_13 e
example : tests check_6661b50fcd3a_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第十五条（节选）　机动车应当按照规定期限进行安全技术检验。
遵照依据核对
-/
def check_cf489207f45e_15 : Rule := ⟨"机动车", .source, "按照", "规定期限", "进行安全技术检验"⟩
theorem rule_cf489207f45e_15 (e : Evidence) :
    review check_cf489207f45e_15 e = .met ↔ fulfilled check_cf489207f45e_15 e :=
  met_iff check_cf489207f45e_15 e
example : tests check_cf489207f45e_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二十一条（节选）　本省注册登记的用于公路营运的载客汽车、重型载货汽车、半挂牵引车应当按照规定安装、使用符合国家标准的行驶记录仪。
遵照依据核对
-/
def check_cf489207f45e_21 : Rule := ⟨"本省注册登记的用于公路营运的载客汽车、重型载货汽车、半挂牵引车", .source, "按照", "规定", "安装、使用符合国家标准的行驶记录仪"⟩
theorem rule_cf489207f45e_21 (e : Evidence) :
    review check_cf489207f45e_21 e = .met ↔ fulfilled check_cf489207f45e_21 e :=
  met_iff check_cf489207f45e_21 e
example : tests check_cf489207f45e_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第四十九条（节选）　人力资源和社会保障部门、农业等部门应当按照各自职责范围，组织和引导返乡创业的农村劳动者参加技能、创业培训，
遵照依据核对
-/
def check_e90f7417c287_49 : Rule := ⟨"人力资源和社会保障部门、农业等部门", .source, "按照", "各自职责范围", "组织和引导返乡创业的农村劳动者参加技能、创业培训"⟩
theorem rule_e90f7417c287_49 (e : Evidence) :
    review check_e90f7417c287_49 e = .met ↔ fulfilled check_e90f7417c287_49 e :=
  met_iff check_e90f7417c287_49 e
example : tests check_e90f7417c287_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第七条（节选）　新建、改建、扩建住宅小区、办公楼及其他建筑，建设单位应当按照规划要求和广播电视设施的工程建设标准，为广播电视线路设施预留管道。
遵照依据核对
-/
def check_68763c07e918_7 : Rule := ⟨"新建、改建、扩建住宅小区、办公楼及其他建筑，建设单位", .source, "按照", "规划要求和广播电视设施的工程建设标准", "为广播电视线路设施预留管道"⟩
theorem rule_68763c07e918_7 (e : Evidence) :
    review check_68763c07e918_7 e = .met ↔ fulfilled check_68763c07e918_7 e :=
  met_iff check_68763c07e918_7 e
example : tests check_68763c07e918_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三十五条（节选）　接受志愿服务的国家机关、社会团体和企业事业单位应当根据实际情况和自身条件，为参加志愿服务的志愿者提供必要保障。
遵照依据核对
-/
def check_00447b73b3b8_35 : Rule := ⟨"接受志愿服务的国家机关、社会团体和企业事业单位", .source, "根据", "实际情况和自身条件", "为参加志愿服务的志愿者提供必要保障"⟩
theorem rule_00447b73b3b8_35 (e : Evidence) :
    review check_00447b73b3b8_35 e = .met ↔ fulfilled check_00447b73b3b8_35 e :=
  met_iff check_00447b73b3b8_35 e
example : tests check_00447b73b3b8_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第四十条（节选）　慈善组织招募志愿者参与慈善服务，应当按照有关法律、法规的规定，遵守慈善服务信息公示、服务协议签订、意外风险告知、志愿者实名登记、志愿服务记录、专门技能培训、人身意外伤害保险等制度。
遵照依据核对
-/
def check_5fa4f7e55716_40 : Rule := ⟨"慈善组织招募志愿者参与慈善服务，", .source, "按照", "有关法律、法规的规定", "遵守慈善服务信息公示、服务协议签订、意外风险告知、志愿者实名登记、志愿服务记录、专门技能培训、人身意外伤害保险等制度"⟩
theorem rule_5fa4f7e55716_40 (e : Evidence) :
    review check_5fa4f7e55716_40 e = .met ↔ fulfilled check_5fa4f7e55716_40 e :=
  met_iff check_5fa4f7e55716_40 e
example : tests check_5fa4f7e55716_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十二条（节选）　罚款、没收财物必须依照法律、法规和国务院各部、委及省人民政府的规定执行。
遵照依据核对
-/
def check_bc76a49b776c_12 : Rule := ⟨"罚款、没收财物", .source, "依照", "法律、法规和国务院各部、委及省人民政府的规定", "执行"⟩
theorem rule_bc76a49b776c_12 (e : Evidence) :
    review check_bc76a49b776c_12 e = .met ↔ fulfilled check_bc76a49b776c_12 e :=
  met_iff check_bc76a49b776c_12 e
example : tests check_bc76a49b776c_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二十八条（节选）　城市人民政府应当按照国家有关规定，为保持伊斯兰教丧葬习俗的散居少数民族统一安排土葬墓地。
遵照依据核对
-/
def check_510bd08061f5_28 : Rule := ⟨"城市人民政府", .source, "按照", "国家有关规定", "为保持伊斯兰教丧葬习俗的散居少数民族统一安排土葬墓地"⟩
theorem rule_510bd08061f5_28 (e : Evidence) :
    review check_510bd08061f5_28 e = .met ↔ fulfilled check_510bd08061f5_28 e :=
  met_iff check_510bd08061f5_28 e
example : tests check_510bd08061f5_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第十四条（节选）　使用不可移动文物的单位和个人，应当根据文物的保护级别与相应的文物行政部门签订使用协议，严格遵守不改变文物原状的原则，
遵照依据核对
-/
def check_79b0a8d5c013_14 : Rule := ⟨"使用不可移动文物的单位和个人，", .source, "根据", "文物的保护级别与相应的文物行政部门签订使用协议", "严格遵守不改变文物原状的原则"⟩
theorem rule_79b0a8d5c013_14 (e : Evidence) :
    review check_79b0a8d5c013_14 e = .met ↔ fulfilled check_79b0a8d5c013_14 e :=
  met_iff check_79b0a8d5c013_14 e
example : tests check_79b0a8d5c013_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第十一条（节选）　取得无线电频率使用权的单位和个人，应当按照国家规定的收费标准缴纳无线电频率资源占用费。
遵照依据核对
-/
def check_f7d5f7ad694b_11 : Rule := ⟨"取得无线电频率使用权的单位和个人，", .source, "按照", "国家规定的收费标准", "缴纳无线电频率资源占用费"⟩
theorem rule_f7d5f7ad694b_11 (e : Evidence) :
    review check_f7d5f7ad694b_11 e = .met ↔ fulfilled check_f7d5f7ad694b_11 e :=
  met_iff check_f7d5f7ad694b_11 e
example : tests check_f7d5f7ad694b_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第十条（节选）　国民经济和社会发展规划、国土空间规划的编制以及重大产业政策的制定，应当与松花江流域内生态系统和水资源承载能力相适应。
适应关系核对
-/
def check_d30df981da4e_10 : Rule := ⟨"国民经济和社会发展规划、国土空间规划的编制以及重大产业政策的制定，", .relation, "与", "松花江流域内生态系统和水资源承载能力", "相适应"⟩
theorem rule_d30df981da4e_10 (e : Evidence) :
    review check_d30df981da4e_10 e = .met ↔ fulfilled check_d30df981da4e_10 e :=
  met_iff check_d30df981da4e_10 e
example : tests check_d30df981da4e_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第十三条（节选）　生态环境分区管控方案和生态环境准入清单应当与国土空间规划相衔接。
衔接关系核对
-/
def check_d30df981da4e_13 : Rule := ⟨"生态环境分区管控方案和生态环境准入清单", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_d30df981da4e_13 (e : Evidence) :
    review check_d30df981da4e_13 e = .met ↔ fulfilled check_d30df981da4e_13 e :=
  met_iff check_d30df981da4e_13 e
example : tests check_d30df981da4e_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四十三条（节选）　当地人民政府应当根据调查报告，确定森林火灾责任单位和责任人，
遵照依据核对
-/
def check_016e878c4211_43 : Rule := ⟨"当地人民政府", .source, "根据", "调查报告", "确定森林火灾责任单位和责任人"⟩
theorem rule_016e878c4211_43 (e : Evidence) :
    review check_016e878c4211_43 e = .met ↔ fulfilled check_016e878c4211_43 e :=
  met_iff check_016e878c4211_43 e
example : tests check_016e878c4211_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第四十二条（节选）　计划生育技术服务机构在其职责范围内开展技术服务，围绕生育、不育、节育开展有关的妇幼保健工作，应当依照法律、法规和国务院的有关规定执行。
遵照依据核对
-/
def check_ef929c25537b_42 : Rule := ⟨"计划生育技术服务机构在其职责范围内开展技术服务，围绕生育、不育、节育开展有关的妇幼保健工作，", .source, "依照", "法律、法规和国务院的有关规定", "执行"⟩
theorem rule_ef929c25537b_42 (e : Evidence) :
    review check_ef929c25537b_42 e = .met ↔ fulfilled check_ef929c25537b_42 e :=
  met_iff check_ef929c25537b_42 e
example : tests check_ef929c25537b_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第二十一条（节选）　新建建筑和进行节能改造的既有建筑应当按照规定安装供热计量装置、室内温度与供热系统调控装置。
遵照依据核对
-/
def check_c31abd5f85ef_21 : Rule := ⟨"新建建筑和进行节能改造的既有建筑", .source, "按照", "规定", "安装供热计量装置、室内温度与供热系统调控装置"⟩
theorem rule_c31abd5f85ef_21 (e : Evidence) :
    review check_c31abd5f85ef_21 e = .met ↔ fulfilled check_c31abd5f85ef_21 e :=
  met_iff check_c31abd5f85ef_21 e
example : tests check_c31abd5f85ef_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第三十三条（节选）　机场管理机构应当按照国务院民用航空主管部门的规定与取得经营权的企业签订协议，明确服务标准、收费水平、安全规范和责任等事项。
遵照依据核对
-/
def check_91b31d7a41ce_33 : Rule := ⟨"机场管理机构", .source, "按照", "国务院民用航空主管部门的规定与取得经营权的企业签订协议", "明确服务标准、收费水平、安全规范和责任等事项"⟩
theorem rule_91b31d7a41ce_33 (e : Evidence) :
    review check_91b31d7a41ce_33 e = .met ↔ fulfilled check_91b31d7a41ce_33 e :=
  met_iff check_91b31d7a41ce_33 e
example : tests check_91b31d7a41ce_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第十条（节选）　县级以上气象主管机构及其所属气象台站，应当按照监测精密、预报精准、服务精细的要求，充分利用气象数据和科学技术，
遵照依据核对
-/
def check_948b9a0cbd3d_10 : Rule := ⟨"县级以上气象主管机构及其所属气象台站，", .source, "按照", "监测精密、预报精准、服务精细的要求", "充分利用气象数据和科学技术"⟩
theorem rule_948b9a0cbd3d_10 (e : Evidence) :
    review check_948b9a0cbd3d_10 e = .met ↔ fulfilled check_948b9a0cbd3d_10 e :=
  met_iff check_948b9a0cbd3d_10 e
example : tests check_948b9a0cbd3d_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第十二条（节选）　水土保持规划应当与土地利用总体规划、水资源规划、城乡规划和环境保护规划等相协调。
协调关系核对
-/
def check_090c60e210c8_12 : Rule := ⟨"水土保持规划", .relation, "与", "土地利用总体规划、水资源规划、城乡规划和环境保护规划等", "相协调"⟩
theorem rule_090c60e210c8_12 (e : Evidence) :
    review check_090c60e210c8_12 e = .met ↔ fulfilled check_090c60e210c8_12 e :=
  met_iff check_090c60e210c8_12 e
example : tests check_090c60e210c8_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第三十三条（节选）　水土流失治理应当根据不同地貌类型区的水土流失特点，因地制宜、因害设防、突出重点，
遵照依据核对
-/
def check_090c60e210c8_33 : Rule := ⟨"水土流失治理", .source, "根据", "不同地貌类型区的水土流失特点", "因地制宜、因害设防、突出重点"⟩
theorem rule_090c60e210c8_33 (e : Evidence) :
    review check_090c60e210c8_33 e = .met ↔ fulfilled check_090c60e210c8_33 e :=
  met_iff check_090c60e210c8_33 e
example : tests check_090c60e210c8_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第二十条（节选）　受水地区的市（州）、县（市、区）人民政府应当结合本地区实际，合理利用水网工程供水。
结合情形核对
-/
def check_c24229e3dc52_20 : Rule := ⟨"受水地区的市（州）、县（市、区）人民政府", .circumstance, "结合", "本地区实际", "合理利用水网工程供水"⟩
theorem rule_c24229e3dc52_20 (e : Evidence) :
    review check_c24229e3dc52_20 e = .met ↔ fulfilled check_c24229e3dc52_20 e :=
  met_iff check_c24229e3dc52_20 e
example : tests check_c24229e3dc52_20 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第三十二条（节选）　县级以上河长制办公室应当根据工作需要，对下一级河湖长制工作落实情况、重点任务推进情况和事项处理情况、河湖管理保护突出问题解决进展情况等进行通报，
遵照依据核对
-/
def check_9a0e18412545_32 : Rule := ⟨"县级以上河长制办公室", .source, "根据", "工作需要", "对下一级河湖长制工作落实情况、重点任务推进情况和事项处理情况、河湖管理保护突出问题解决进展情况等进行通报"⟩
theorem rule_9a0e18412545_32 (e : Evidence) :
    review check_9a0e18412545_32 e = .met ↔ fulfilled check_9a0e18412545_32 e :=
  met_iff check_9a0e18412545_32 e
example : tests check_9a0e18412545_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第十七条（节选）　清真用畜禽屠宰点应当根据具有清真饮食习惯的民族居住分布情况，合理确定。
遵照依据核对
-/
def check_218f4dce1bfa_17 : Rule := ⟨"清真用畜禽屠宰点", .source, "根据", "具有清真饮食习惯的民族居住分布情况", "合理确定"⟩
theorem rule_218f4dce1bfa_17 (e : Evidence) :
    review check_218f4dce1bfa_17 e = .met ↔ fulfilled check_218f4dce1bfa_17 e :=
  met_iff check_218f4dce1bfa_17 e
example : tests check_218f4dce1bfa_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第十二条（节选）　县级以上人民政府物业主管部门、街道办事处、乡镇人民政府应当通过报刊、广播、电视、互联网、在物业管理区域内显著位置长期公开等多种方式，组织开展物业管理法律、法规的宣传工作。
明示途径核对
-/
def check_98bb4f2a7df6_12 : Rule := ⟨"县级以上人民政府物业主管部门、街道办事处、乡镇人民政府", .means, "通过", "报刊、广播、电视、互联网、在物业管理区域内显著位置长期公开等多种方式", "组织开展物业管理法律、法规的宣传工作"⟩
theorem rule_98bb4f2a7df6_12 (e : Evidence) :
    review check_98bb4f2a7df6_12 e = .met ↔ fulfilled check_98bb4f2a7df6_12 e :=
  met_iff check_98bb4f2a7df6_12 e
example : tests check_98bb4f2a7df6_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第十九条（节选）　采矿权人登记占用矿产资源储量的规模必须与矿山建设规模相适应，
适应关系核对
-/
def check_958672ca2485_19 : Rule := ⟨"采矿权人登记占用矿产资源储量的规模", .relation, "与", "矿山建设规模", "相适应"⟩
theorem rule_958672ca2485_19 (e : Evidence) :
    review check_958672ca2485_19 e = .met ↔ fulfilled check_958672ca2485_19 e :=
  met_iff check_958672ca2485_19 e
example : tests check_958672ca2485_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第九条（节选）　企业、事业单位和乡（镇）、街道应当根据需要建立科协，
遵照依据核对
-/
def check_574836463789_9 : Rule := ⟨"企业、事业单位和乡（镇）、街道", .source, "根据", "需要", "建立科协"⟩
theorem rule_574836463789_9 (e : Evidence) :
    review check_574836463789_9 e = .met ↔ fulfilled check_574836463789_9 e :=
  met_iff check_574836463789_9 e
example : tests check_574836463789_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第三十六条（节选）　党校（行政学院）、干部教育培训机构应当结合本地实际，将红色教育纳入教学内容，
结合情形核对
-/
def check_72d025b3457e_36 : Rule := ⟨"党校（行政学院）、干部教育培训机构", .circumstance, "结合", "本地实际", "将红色教育纳入教学内容"⟩
theorem rule_72d025b3457e_36 (e : Evidence) :
    review check_72d025b3457e_36 e = .met ↔ fulfilled check_72d025b3457e_36 e :=
  met_iff check_72d025b3457e_36 e
example : tests check_72d025b3457e_36 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第十条（节选）　城市绿化规划应当根据当地的特点，利用原有的地形、地貌、水体、植被和历史文化遗址等自然人文条件，
遵照依据核对
-/
def check_7d0bac280339_10 : Rule := ⟨"城市绿化规划", .source, "根据", "当地的特点", "利用原有的地形、地貌、水体、植被和历史文化遗址等自然人文条件"⟩
theorem rule_7d0bac280339_10 (e : Evidence) :
    review check_7d0bac280339_10 e = .met ↔ fulfilled check_7d0bac280339_10 e :=
  met_iff check_7d0bac280339_10 e
example : tests check_7d0bac280339_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第二十四条（节选）　县级以上人民政府应当按照有关规定，对享受城乡最低生活保障的老年人适当增发补助金；
遵照依据核对
-/
def check_d20e77ef9e0b_24 : Rule := ⟨"县级以上人民政府", .source, "按照", "有关规定", "对享受城乡最低生活保障的老年人适当增发补助金"⟩
theorem rule_d20e77ef9e0b_24 (e : Evidence) :
    review check_d20e77ef9e0b_24 e = .met ↔ fulfilled check_d20e77ef9e0b_24 e :=
  met_iff check_d20e77ef9e0b_24 e
example : tests check_d20e77ef9e0b_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第四十四条（节选）　商业、金融、供电、供水、供气、供热、电信等各类服务行业应当根据行业特点，为老年人提供优先、便利服务。
遵照依据核对
-/
def check_d20e77ef9e0b_44 : Rule := ⟨"商业、金融、供电、供水、供气、供热、电信等各类服务行业", .source, "根据", "行业特点", "为老年人提供优先、便利服务"⟩
theorem rule_d20e77ef9e0b_44 (e : Evidence) :
    review check_d20e77ef9e0b_44 e = .met ↔ fulfilled check_d20e77ef9e0b_44 e :=
  met_iff check_d20e77ef9e0b_44 e
example : tests check_d20e77ef9e0b_44 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二十二条（节选）　职业学校的举办者应当按照国家和省人民政府制定的有关职业学校学生人数平均经费标准，足额拨付职业教育经费。
遵照依据核对
-/
def check_828c7e744b38_22 : Rule := ⟨"职业学校的举办者", .source, "按照", "国家和省人民政府制定的有关职业学校学生人数平均经费标准", "足额拨付职业教育经费"⟩
theorem rule_828c7e744b38_22 (e : Evidence) :
    review check_828c7e744b38_22 e = .met ↔ fulfilled check_828c7e744b38_22 e :=
  met_iff check_828c7e744b38_22 e
example : tests check_828c7e744b38_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第三十二条（节选）　生产纯净水、矿泉水、饮料、酒类等企业应当采取节水措施，采用先进制水工艺、技术，
明示途径核对
-/
def check_79cf5b887d7a_32 : Rule := ⟨"生产纯净水、矿泉水、饮料、酒类等企业", .means, "采取", "节水措施", "采用先进制水工艺、技术"⟩
theorem rule_79cf5b887d7a_32 (e : Evidence) :
    review check_79cf5b887d7a_32 e = .met ↔ fulfilled check_79cf5b887d7a_32 e :=
  met_iff check_79cf5b887d7a_32 e
example : tests check_79cf5b887d7a_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第四十条（节选）　各级人民政府应当根据情况，对农业节水项目贷款安排财政贴息。
遵照依据核对
-/
def check_79cf5b887d7a_40 : Rule := ⟨"各级人民政府", .source, "根据", "情况", "对农业节水项目贷款安排财政贴息"⟩
theorem rule_79cf5b887d7a_40 (e : Evidence) :
    review check_79cf5b887d7a_40 e = .met ↔ fulfilled check_79cf5b887d7a_40 e :=
  met_iff check_79cf5b887d7a_40 e
example : tests check_79cf5b887d7a_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第十九条（节选）　县级人民政府草原主管部门每三年核定一次草原载畜量，地方各级人民政府应当采取措施，防止超载过牧。
明示途径核对
-/
def check_85509be71e2d_19 : Rule := ⟨"县级人民政府草原主管部门每三年核定一次草原载畜量，地方各级人民政府", .means, "采取", "措施", "防止超载过牧"⟩
theorem rule_85509be71e2d_19 (e : Evidence) :
    review check_85509be71e2d_19 e = .met ↔ fulfilled check_85509be71e2d_19 e :=
  met_iff check_85509be71e2d_19 e
example : tests check_85509be71e2d_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第二十四条（节选）　禁牧期间，各级人民政府应当结合本地实际情况，对养畜户制定切实可行的扶持政策。
结合情形核对
-/
def check_2aea0b61f66b_24 : Rule := ⟨"禁牧期间，各级人民政府", .circumstance, "结合", "本地实际情况", "对养畜户制定切实可行的扶持政策"⟩
theorem rule_2aea0b61f66b_24 (e : Evidence) :
    review check_2aea0b61f66b_24 e = .met ↔ fulfilled check_2aea0b61f66b_24 e :=
  met_iff check_2aea0b61f66b_24 e
example : tests check_2aea0b61f66b_24 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第二十六条（节选）　草原承包者应当采取人工种草、浅翻更新、探秘补播、建造围栏等综合技术措施，改良建设草原。
明示途径核对
-/
def check_2aea0b61f66b_26 : Rule := ⟨"草原承包者", .means, "采取", "人工种草、浅翻更新、探秘补播、建造围栏等综合技术措施", "改良建设草原"⟩
theorem rule_2aea0b61f66b_26 (e : Evidence) :
    review check_2aea0b61f66b_26 e = .met ↔ fulfilled check_2aea0b61f66b_26 e :=
  met_iff check_2aea0b61f66b_26 e
example : tests check_2aea0b61f66b_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第二十四条（节选）　在边境前沿地带进行测绘、勘探、电影电视拍摄和水利交通工程建设、水文监测等活动，应当按照国家有关规定执行。
遵照依据核对
-/
def check_002ece5ef011_24 : Rule := ⟨"在边境前沿地带进行测绘、勘探、电影电视拍摄和水利交通工程建设、水文监测等活动，", .source, "按照", "国家有关规定", "执行"⟩
theorem rule_002ece5ef011_24 (e : Evidence) :
    review check_002ece5ef011_24 e = .met ↔ fulfilled check_002ece5ef011_24 e :=
  met_iff check_002ece5ef011_24 e
example : tests check_002ece5ef011_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第二十二条（节选）　电信业务经营者在建筑物上附挂通信线路、设置小型天线、基站等通信设施，应当与城市和周围的景观相协调，
协调关系核对
-/
def check_f9868d94c22d_22 : Rule := ⟨"电信业务经营者在建筑物上附挂通信线路、设置小型天线、基站等通信设施，", .relation, "与", "城市和周围的景观", "相协调"⟩
theorem rule_f9868d94c22d_22 (e : Evidence) :
    review check_f9868d94c22d_22 e = .met ↔ fulfilled check_f9868d94c22d_22 e :=
  met_iff check_f9868d94c22d_22 e
example : tests check_f9868d94c22d_22 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第二十四条（节选）　铁路、公路、水路、航空等运输单位应当采取措施，保证邮政普遍服务邮件优先发运。
明示途径核对
-/
def check_efd5e265efff_24 : Rule := ⟨"铁路、公路、水路、航空等运输单位", .means, "采取", "措施", "保证邮政普遍服务邮件优先发运"⟩
theorem rule_efd5e265efff_24 (e : Evidence) :
    review check_efd5e265efff_24 e = .met ↔ fulfilled check_efd5e265efff_24 e :=
  met_iff check_efd5e265efff_24 e
example : tests check_efd5e265efff_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第四十一条（节选）　县级以上人民政府及其有关部门、铁路运输企业应当依照国家有关自然灾害防治法律、法规，加强铁路沿线灾害隐患的排查、治理、通报、预防和应急处置等工作。
遵照依据核对
-/
def check_72b5d14dd88c_41 : Rule := ⟨"县级以上人民政府及其有关部门、铁路运输企业", .source, "依照", "国家有关自然灾害防治法律、法规", "加强铁路沿线灾害隐患的排查、治理、通报、预防和应急处置等工作"⟩
theorem rule_72b5d14dd88c_41 (e : Evidence) :
    review check_72b5d14dd88c_41 e = .met ↔ fulfilled check_72b5d14dd88c_41 e :=
  met_iff check_72b5d14dd88c_41 e
example : tests check_72b5d14dd88c_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第十二条（节选）　各级防震减灾规划应当与国民经济和社会发展总体规划、城乡规划等相关规划相衔接，
衔接关系核对
-/
def check_2d817a16367d_12 : Rule := ⟨"各级防震减灾规划", .relation, "与", "国民经济和社会发展总体规划、城乡规划等相关规划", "相衔接"⟩
theorem rule_2d817a16367d_12 (e : Evidence) :
    review check_2d817a16367d_12 e = .met ↔ fulfilled check_2d817a16367d_12 e :=
  met_iff check_2d817a16367d_12 e
example : tests check_2d817a16367d_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第二十二条（节选）　从境外引进的陆生野生动物物种，应当采取安全可靠的防范措施，防止其进入野外环境，
明示途径核对
-/
def check_47e0ed5558c2_22 : Rule := ⟨"从境外引进的陆生野生动物物种，", .means, "采取", "安全可靠的防范措施", "防止其进入野外环境"⟩
theorem rule_47e0ed5558c2_22 (e : Evidence) :
    review check_47e0ed5558c2_22 e = .met ↔ fulfilled check_47e0ed5558c2_22 e :=
  met_iff check_47e0ed5558c2_22 e
example : tests check_47e0ed5558c2_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第十三条（节选）　高句丽王城、王陵及贵族墓葬的保护、管理经费和维修、建设资金，应当按照有关法律、法规的规定，严格管理，
遵照依据核对
-/
def check_37f9f0266aea_13 : Rule := ⟨"高句丽王城、王陵及贵族墓葬的保护、管理经费和维修、建设资金，", .source, "按照", "有关法律、法规的规定", "严格管理"⟩
theorem rule_37f9f0266aea_13 (e : Evidence) :
    review check_37f9f0266aea_13 e = .met ↔ fulfilled check_37f9f0266aea_13 e :=
  met_iff check_37f9f0266aea_13 e
example : tests check_37f9f0266aea_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第三十二条（节选）　在本省行政区域内开展秸秆离田作业的，应当采取有效措施，减少黑土损失。
明示途径核对
-/
def check_39b7b0810824_32 : Rule := ⟨"在本省行政区域内开展秸秆离田作业的，", .means, "采取", "有效措施", "减少黑土损失"⟩
theorem rule_39b7b0810824_32 (e : Evidence) :
    review check_39b7b0810824_32 e = .met ↔ fulfilled check_39b7b0810824_32 e :=
  met_iff check_39b7b0810824_32 e
example : tests check_39b7b0810824_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

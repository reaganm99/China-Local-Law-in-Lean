import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第三十二条（节选）　从事经营性犬只寄养、美容等活动的，经营者应当采取措施，防止犬只扰民、破坏环境卫生。
明示途径核对
-/
def check_9dc1ad2a1490_32 : Rule := ⟨"从事经营性犬只寄养、美容等活动的，经营者", .means, "采取", "措施", "防止犬只扰民、破坏环境卫生"⟩
theorem rule_9dc1ad2a1490_32 (e : Evidence) :
    review check_9dc1ad2a1490_32 e = .met ↔ fulfilled check_9dc1ad2a1490_32 e :=
  met_iff check_9dc1ad2a1490_32 e
example : tests check_9dc1ad2a1490_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四十三条（节选）　市、县（区）人民政府应当按照国家和省有关规定，对符合条件的养老服务组织给予相应的建设补助和运营补贴。
遵照依据核对
-/
def check_2a31c16b0e0b_43 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "国家和省有关规定", "对符合条件的养老服务组织给予相应的建设补助和运营补贴"⟩
theorem rule_2a31c16b0e0b_43 (e : Evidence) :
    review check_2a31c16b0e0b_43 e = .met ↔ fulfilled check_2a31c16b0e0b_43 e :=
  met_iff check_2a31c16b0e0b_43 e
example : tests check_2a31c16b0e0b_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第十六条（节选）　市、县人民政府应当按照国家湿地公园总体规划，因地制宜采取水体治理、土地整治、植被恢复、动物保护等措施，
遵照依据核对
-/
def check_812771473c87_16 : Rule := ⟨"市、县人民政府", .source, "按照", "国家湿地公园总体规划", "因地制宜采取水体治理、土地整治、植被恢复、动物保护等措施"⟩
theorem rule_812771473c87_16 (e : Evidence) :
    review check_812771473c87_16 e = .met ↔ fulfilled check_812771473c87_16 e :=
  met_iff check_812771473c87_16 e
example : tests check_812771473c87_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第十六条（节选）　与主体工程配套建设的功能照明设施和重点区域的景观照明设施，应当按照城市照明专项规划建设，
遵照依据核对
-/
def check_d4a65dce4aa6_16 : Rule := ⟨"与主体工程配套建设的功能照明设施和重点区域的景观照明设施，", .source, "按照", "城市照明专项规划", "建设"⟩
theorem rule_d4a65dce4aa6_16 (e : Evidence) :
    review check_d4a65dce4aa6_16 e = .met ↔ fulfilled check_d4a65dce4aa6_16 e :=
  met_iff check_d4a65dce4aa6_16 e
example : tests check_d4a65dce4aa6_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第七条（节选）　企业事业单位和其他生产经营者承担大气污染防治的主体责任，应当采取措施防止和减少大气污染，
明示途径核对
-/
def check_7d1c0d672e3e_7 : Rule := ⟨"企业事业单位和其他生产经营者承担大气污染防治的主体责任，", .means, "采取", "措施", "防止和减少大气污染"⟩
theorem rule_7d1c0d672e3e_7 (e : Evidence) :
    review check_7d1c0d672e3e_7 e = .met ↔ fulfilled check_7d1c0d672e3e_7 e :=
  met_iff check_7d1c0d672e3e_7 e
example : tests check_7d1c0d672e3e_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四十八条（节选）　市、县（区）人民政府和有关部门应当采取措施，为外来务工人员提供劳动就业、子女入学、法律援助等服务，
明示途径核对
-/
def check_44829883b391_48 : Rule := ⟨"市、县（区）人民政府和有关部门", .means, "采取", "措施", "为外来务工人员提供劳动就业、子女入学、法律援助等服务"⟩
theorem rule_44829883b391_48 (e : Evidence) :
    review check_44829883b391_48 e = .met ↔ fulfilled check_44829883b391_48 e :=
  met_iff check_44829883b391_48 e
example : tests check_44829883b391_48 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第十五条（节选）　市、县（区）人民政府应当按照海绵城市专项规划、年度建设计划和相关技术标准要求，对老旧城区分期分批进行改造，
遵照依据核对
-/
def check_f0ec535b201b_15 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "海绵城市专项规划、年度建设计划和相关技术标准要求", "对老旧城区分期分批进行改造"⟩
theorem rule_f0ec535b201b_15 (e : Evidence) :
    review check_f0ec535b201b_15 e = .met ↔ fulfilled check_f0ec535b201b_15 e :=
  met_iff check_f0ec535b201b_15 e
example : tests check_f0ec535b201b_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第二十五条（节选）　市、县（区）人民政府应当按照流域生态修复与保护规划和流域城镇发展实际，建设城镇污水收集和处理设施，
遵照依据核对
-/
def check_c4f8107887d8_25 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "流域生态修复与保护规划和流域城镇发展实际", "建设城镇污水收集和处理设施"⟩
theorem rule_c4f8107887d8_25 (e : Evidence) :
    review check_c4f8107887d8_25 e = .met ↔ fulfilled check_c4f8107887d8_25 e :=
  met_iff check_c4f8107887d8_25 e
example : tests check_c4f8107887d8_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第十七条（节选）　市、县级人民政府应当采取调水引流、清淤疏浚、河湖连通等措施，对漳泽湖保护区以及主要径流区域进行治理，
明示途径核对
-/
def check_a782ba9ca328_17 : Rule := ⟨"市、县级人民政府", .means, "采取", "调水引流、清淤疏浚、河湖连通等措施", "对漳泽湖保护区以及主要径流区域进行治理"⟩
theorem rule_a782ba9ca328_17 (e : Evidence) :
    review check_a782ba9ca328_17 e = .met ↔ fulfilled check_a782ba9ca328_17 e :=
  met_iff check_a782ba9ca328_17 e
example : tests check_a782ba9ca328_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第三十七条（节选）　车站、医院、商场、学校、展览馆、影剧院、体育场馆、公园等公共建筑、公共场所建设单位应当按照有关规定和标准，配套规划、建设电动车停车设施。
遵照依据核对
-/
def check_f3ddab4cf500_37 : Rule := ⟨"车站、医院、商场、学校、展览馆、影剧院、体育场馆、公园等公共建筑、公共场所建设单位", .source, "按照", "有关规定和标准", "配套规划、建设电动车停车设施"⟩
theorem rule_f3ddab4cf500_37 (e : Evidence) :
    review check_f3ddab4cf500_37 e = .met ↔ fulfilled check_f3ddab4cf500_37 e :=
  met_iff check_f3ddab4cf500_37 e
example : tests check_f3ddab4cf500_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十六条（节选）　因见义勇为致残不能适应原工作岗位的人员，用人单位应当根据实际情况调整其工作岗位，
遵照依据核对
-/
def check_510a1c28f8af_36 : Rule := ⟨"因见义勇为致残不能适应原工作岗位的人员，用人单位", .source, "根据", "实际情况", "调整其工作岗位"⟩
theorem rule_510a1c28f8af_36 (e : Evidence) :
    review check_510a1c28f8af_36 e = .met ↔ fulfilled check_510a1c28f8af_36 e :=
  met_iff check_510a1c28f8af_36 e
example : tests check_510a1c28f8af_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

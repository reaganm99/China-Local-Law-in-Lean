import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第三十六条（节选）　市、县级市（区）人民政府及其有关部门应当采取措施，围绕机器人、工业母机、新能源、智能网联汽车、集成电路和工业设计等领域，
明示途径核对
-/
def check_d736eb92c986_36 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .means, "采取", "措施", "围绕机器人、工业母机、新能源、智能网联汽车、集成电路和工业设计等领域"⟩
theorem rule_d736eb92c986_36 (e : Evidence) :
    review check_d736eb92c986_36 e = .met ↔ fulfilled check_d736eb92c986_36 e :=
  met_iff check_d736eb92c986_36 e
example : tests check_d736eb92c986_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第十七条（节选）　市、县级市（区）人民政府应当结合儿童特征和成长需求，加强儿童公共服务设施建设。
结合情形核对
-/
def check_d3c245e3de8e_17 : Rule := ⟨"市、县级市（区）人民政府", .circumstance, "结合", "儿童特征和成长需求", "加强儿童公共服务设施建设"⟩
theorem rule_d3c245e3de8e_17 (e : Evidence) :
    review check_d3c245e3de8e_17 e = .met ↔ fulfilled check_d3c245e3de8e_17 e :=
  met_iff check_d3c245e3de8e_17 e
example : tests check_d3c245e3de8e_17 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第十八条（节选）　郊野公园应当结合生态体验和自然教育等特色，适当配置休闲游步道、自行车道、自然体验点等游憩设施。
结合情形核对
-/
def check_d3c245e3de8e_18 : Rule := ⟨"郊野公园", .circumstance, "结合", "生态体验和自然教育等特色", "适当配置休闲游步道、自行车道、自然体验点等游憩设施"⟩
theorem rule_d3c245e3de8e_18 (e : Evidence) :
    review check_d3c245e3de8e_18 e = .met ↔ fulfilled check_d3c245e3de8e_18 e :=
  met_iff check_d3c245e3de8e_18 e
example : tests check_d3c245e3de8e_18 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第七条（节选）　市、辖市（区）人民代表大会常务委员会应当通过组织执法检查、听取和审议专项工作报告等方式，加强对同级人民政府历史文化名城保护工作的监督。
明示途径核对
-/
def check_b939f66f4944_7 : Rule := ⟨"市、辖市（区）人民代表大会常务委员会", .means, "通过", "组织执法检查、听取和审议专项工作报告等方式", "加强对同级人民政府历史文化名城保护工作的监督"⟩
theorem rule_b939f66f4944_7 (e : Evidence) :
    review check_b939f66f4944_7 e = .met ↔ fulfilled check_b939f66f4944_7 e :=
  met_iff check_b939f66f4944_7 e
example : tests check_b939f66f4944_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五十二条（节选）　历史文化名城保护利用应当与其历史价值、艺术价值、科学价值、社会价值和文化价值相适应，
适应关系核对
-/
def check_b939f66f4944_52 : Rule := ⟨"历史文化名城保护利用", .relation, "与", "其历史价值、艺术价值、科学价值、社会价值和文化价值", "相适应"⟩
theorem rule_b939f66f4944_52 (e : Evidence) :
    review check_b939f66f4944_52 e = .met ↔ fulfilled check_b939f66f4944_52 e :=
  met_iff check_b939f66f4944_52 e
example : tests check_b939f66f4944_52 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第十一条（节选）　地下管线的综合规划和专业规划应当与地下空间、道路、河道、人防、绿化、轨道交通等专项规划相衔接。
衔接关系核对
-/
def check_365cc74902ec_11 : Rule := ⟨"地下管线的综合规划和专业规划", .relation, "与", "地下空间、道路、河道、人防、绿化、轨道交通等专项规划", "相衔接"⟩
theorem rule_365cc74902ec_11 (e : Evidence) :
    review check_365cc74902ec_11 e = .met ↔ fulfilled check_365cc74902ec_11 e :=
  met_iff check_365cc74902ec_11 e
example : tests check_365cc74902ec_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第二十六条（节选）　抽水蓄能电站应当采取措施，减少其造成的水质污染和生态破坏，
明示途径核对
-/
def check_766cd8f4d8c7_26 : Rule := ⟨"抽水蓄能电站", .means, "采取", "措施", "减少其造成的水质污染和生态破坏"⟩
theorem rule_766cd8f4d8c7_26 (e : Evidence) :
    review check_766cd8f4d8c7_26 e = .met ↔ fulfilled check_766cd8f4d8c7_26 e :=
  met_iff check_766cd8f4d8c7_26 e
example : tests check_766cd8f4d8c7_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第二十七条（节选）　各级人民政府及相关部门、精神文明建设指导机构应当通过组织开展时代新风行动、移风易俗行动、群众性主题宣传实践活动等方式，推动公民文明行为养成。
明示途径核对
-/
def check_7972025b1b45_27 : Rule := ⟨"各级人民政府及相关部门、精神文明建设指导机构", .means, "通过", "组织开展时代新风行动、移风易俗行动、群众性主题宣传实践活动等方式", "推动公民文明行为养成"⟩
theorem rule_7972025b1b45_27 (e : Evidence) :
    review check_7972025b1b45_27 e = .met ↔ fulfilled check_7972025b1b45_27 e :=
  met_iff check_7972025b1b45_27 e
example : tests check_7972025b1b45_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第四十六条（节选）　市、县级市（区）人民政府及有关部门应当通过投资补助、购买服务等方式，鼓励和支持各类市场主体参与生活垃圾源头减量、分类处理以及资源化利用等工作。
明示途径核对
-/
def check_677d81819e91_46 : Rule := ⟨"市、县级市（区）人民政府及有关部门", .means, "通过", "投资补助、购买服务等方式", "鼓励和支持各类市场主体参与生活垃圾源头减量、分类处理以及资源化利用等工作"⟩
theorem rule_677d81819e91_46 (e : Evidence) :
    review check_677d81819e91_46 e = .met ↔ fulfilled check_677d81819e91_46 e :=
  met_iff check_677d81819e91_46 e
example : tests check_677d81819e91_46 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第十五条（节选）　市、县级市（区）人民政府应当根据产业和区域发展需要，布局和建设公共研究开发服务平台，
遵照依据核对
-/
def check_b13862ed2e0b_15 : Rule := ⟨"市、县级市（区）人民政府", .source, "根据", "产业和区域发展需要", "布局和建设公共研究开发服务平台"⟩
theorem rule_b13862ed2e0b_15 (e : Evidence) :
    review check_b13862ed2e0b_15 e = .met ↔ fulfilled check_b13862ed2e0b_15 e :=
  met_iff check_b13862ed2e0b_15 e
example : tests check_b13862ed2e0b_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十七条（节选）　市、县级市（区）人民政府应当按照长三角区域一体化发展规划、苏南国家自主创新示范区建设要求，积极参与区域创新共同体建设，
遵照依据核对
-/
def check_b13862ed2e0b_47 : Rule := ⟨"市、县级市（区）人民政府", .source, "按照", "长三角区域一体化发展规划、苏南国家自主创新示范区建设要求", "积极参与区域创新共同体建设"⟩
theorem rule_b13862ed2e0b_47 (e : Evidence) :
    review check_b13862ed2e0b_47 e = .met ↔ fulfilled check_b13862ed2e0b_47 e :=
  met_iff check_b13862ed2e0b_47 e
example : tests check_b13862ed2e0b_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文节选
第七条（节选）　入网餐饮服务提供者应当按照国家、省有关规定和食品安全标准使用、管理食品添加剂，
遵照依据核对
-/
def check_83b57a8ffa29_7 : Rule := ⟨"入网餐饮服务提供者", .source, "按照", "国家、省有关规定和食品安全标准", "使用、管理食品添加剂"⟩
theorem rule_83b57a8ffa29_7 (e : Evidence) :
    review check_83b57a8ffa29_7 e = .met ↔ fulfilled check_83b57a8ffa29_7 e :=
  met_iff check_83b57a8ffa29_7 e
example : tests check_83b57a8ffa29_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第八条（节选）　轨道交通规划应当与铁路、道路、水路、航空、管道等交通专项规划相衔接，
衔接关系核对
-/
def check_29712bb6cde3_8 : Rule := ⟨"轨道交通规划", .relation, "与", "铁路、道路、水路、航空、管道等交通专项规划", "相衔接"⟩
theorem rule_29712bb6cde3_8 (e : Evidence) :
    review check_29712bb6cde3_8 e = .met ↔ fulfilled check_29712bb6cde3_8 e :=
  met_iff check_29712bb6cde3_8 e
example : tests check_29712bb6cde3_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

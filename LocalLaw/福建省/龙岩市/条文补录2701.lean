import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第十七条（节选）　市、县（市、区）人民政府应当根据布局专项规划和控制性详细规划，有计划地建设中小学校、幼儿园，
遵照依据核对
-/
def check_7629b2acbbe3_17 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "布局专项规划和控制性详细规划", "有计划地建设中小学校、幼儿园"⟩
theorem rule_7629b2acbbe3_17 (e : Evidence) :
    review check_7629b2acbbe3_17 e = .met ↔ fulfilled check_7629b2acbbe3_17 e :=
  met_iff check_7629b2acbbe3_17 e
example : tests check_7629b2acbbe3_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第十七条（节选）　市、县两级有关主管部门应当按照职责分工，对农村人居环境治理基础设施建设、运行、管护进行技术指导和监督检查。
遵照依据核对
-/
def check_3599a8bb4526_17 : Rule := ⟨"市、县两级有关主管部门", .source, "按照", "职责分工", "对农村人居环境治理基础设施建设、运行、管护进行技术指导和监督检查"⟩
theorem rule_3599a8bb4526_17 (e : Evidence) :
    review check_3599a8bb4526_17 e = .met ↔ fulfilled check_3599a8bb4526_17 e :=
  met_iff check_3599a8bb4526_17 e
example : tests check_3599a8bb4526_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第四十八条（节选）　市、县两级有关主管部门和乡镇人民政府、街道办事处应当按照农村人居环境治理方案要求开展村庄整治和庭院整治，
遵照依据核对
-/
def check_3599a8bb4526_48 : Rule := ⟨"市、县两级有关主管部门和乡镇人民政府、街道办事处", .source, "按照", "农村人居环境治理方案要求", "开展村庄整治和庭院整治"⟩
theorem rule_3599a8bb4526_48 (e : Evidence) :
    review check_3599a8bb4526_48 e = .met ↔ fulfilled check_3599a8bb4526_48 e :=
  met_iff check_3599a8bb4526_48 e
example : tests check_3599a8bb4526_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第十八条（节选）　新建、改建、扩建建设项目的附属绿化工程，应当按照审定的绿地指标进行建设，
遵照依据核对
-/
def check_27b322dc3cb1_18 : Rule := ⟨"新建、改建、扩建建设项目的附属绿化工程，", .source, "按照", "审定的绿地指标", "进行建设"⟩
theorem rule_27b322dc3cb1_18 (e : Evidence) :
    review check_27b322dc3cb1_18 e = .met ↔ fulfilled check_27b322dc3cb1_18 e :=
  met_iff check_27b322dc3cb1_18 e
example : tests check_27b322dc3cb1_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第二十一条（节选）　市、县（市、区）人民代表大会常务委员会应当通过听取专项工作报告、开展专题询问和执法检查等方式，加强对本行政区域内林长制工作的监督。
明示途径核对
-/
def check_76674ea6bbe2_21 : Rule := ⟨"市、县（市、区）人民代表大会常务委员会", .means, "通过", "听取专项工作报告、开展专题询问和执法检查等方式", "加强对本行政区域内林长制工作的监督"⟩
theorem rule_76674ea6bbe2_21 (e : Evidence) :
    review check_76674ea6bbe2_21 e = .met ↔ fulfilled check_76674ea6bbe2_21 e :=
  met_iff check_76674ea6bbe2_21 e
example : tests check_76674ea6bbe2_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第十条（节选）　编制专项规划应当与相关的生态保护、环境治理、土地利用、旅游发展、文化产业等专门性规划和国家文化公园、自然保护区、风景名胜区等规划相衔接。
衔接关系核对
-/
def check_c731c0733e39_10 : Rule := ⟨"编制专项规划", .relation, "与", "相关的生态保护、环境治理、土地利用、旅游发展、文化产业等专门性规划和国家文化公园、自然保护区、风景名胜区等规划", "相衔接"⟩
theorem rule_c731c0733e39_10 (e : Evidence) :
    review check_c731c0733e39_10 e = .met ↔ fulfilled check_c731c0733e39_10 e :=
  met_iff check_c731c0733e39_10 e
example : tests check_c731c0733e39_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第二十四条（节选）　新建、改建、扩建城市道路应当按照城市道路建设标准和规范，规划和建设非机动车道；
遵照依据核对
-/
def check_0d4b833aeb67_24 : Rule := ⟨"新建、改建、扩建城市道路", .source, "按照", "城市道路建设标准和规范", "规划和建设非机动车道"⟩
theorem rule_0d4b833aeb67_24 (e : Evidence) :
    review check_0d4b833aeb67_24 e = .met ↔ fulfilled check_0d4b833aeb67_24 e :=
  met_iff check_0d4b833aeb67_24 e
example : tests check_0d4b833aeb67_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第二十五条（节选）　在地下水饮用水水源保护范围内，从事开发建设、生产经营和其他活动，应当采取防护措施，防止地下水体污染。
明示途径核对
-/
def check_c2062644816b_25 : Rule := ⟨"在地下水饮用水水源保护范围内，从事开发建设、生产经营和其他活动，", .means, "采取", "防护措施", "防止地下水体污染"⟩
theorem rule_c2062644816b_25 (e : Evidence) :
    review check_c2062644816b_25 e = .met ↔ fulfilled check_c2062644816b_25 e :=
  met_iff check_c2062644816b_25 e
example : tests check_c2062644816b_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第六条（节选）　广播、电视、报刊、网络等信息传播媒体，应当通过多种形式开展宣传教育，
明示途径核对
-/
def check_95e45d76a4ab_6 : Rule := ⟨"广播、电视、报刊、网络等信息传播媒体，", .means, "通过", "多种形式", "开展宣传教育"⟩
theorem rule_95e45d76a4ab_6 (e : Evidence) :
    review check_95e45d76a4ab_6 e = .met ↔ fulfilled check_95e45d76a4ab_6 e :=
  met_iff check_95e45d76a4ab_6 e
example : tests check_95e45d76a4ab_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第二十七条（节选）　畜禽养殖户应当采取粪肥还田、制取沼气、制造有机肥等方式，对畜禽养殖废弃物进行综合利用。
明示途径核对
-/
def check_1b4b68a579c9_27 : Rule := ⟨"畜禽养殖户", .means, "采取", "粪肥还田、制取沼气、制造有机肥等方式", "对畜禽养殖废弃物进行综合利用"⟩
theorem rule_1b4b68a579c9_27 (e : Evidence) :
    review check_1b4b68a579c9_27 e = .met ↔ fulfilled check_1b4b68a579c9_27 e :=
  met_iff check_1b4b68a579c9_27 e
example : tests check_1b4b68a579c9_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第二十条（节选）　市、县（市、区）人民政府应当根据区域面积、人口数量、执法任务等因素，合理配置城市管理行政执法力量。
遵照依据核对
-/
def check_081176c8c6fd_20 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "区域面积、人口数量、执法任务等因素", "合理配置城市管理行政执法力量"⟩
theorem rule_081176c8c6fd_20 (e : Evidence) :
    review check_081176c8c6fd_20 e = .met ↔ fulfilled check_081176c8c6fd_20 e :=
  met_iff check_081176c8c6fd_20 e
example : tests check_081176c8c6fd_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第十七条（节选）　依附于城市道路的各种管线、杆线等设施的建设计划，应当与城市道路发展规划和年度建设计划相协调，
协调关系核对
-/
def check_d42ab9f75bbe_17 : Rule := ⟨"依附于城市道路的各种管线、杆线等设施的建设计划，", .relation, "与", "城市道路发展规划和年度建设计划", "相协调"⟩
theorem rule_d42ab9f75bbe_17 (e : Evidence) :
    review check_d42ab9f75bbe_17 e = .met ↔ fulfilled check_d42ab9f75bbe_17 e :=
  met_iff check_d42ab9f75bbe_17 e
example : tests check_d42ab9f75bbe_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第十五条（节选）　建设控制地带内的建筑规模、体量、功能、风格、色调等应当与杨靖宇将军殉国地整体环境相协调，
协调关系核对
-/
def check_a37af1cb31b6_15 : Rule := ⟨"建设控制地带内的建筑规模、体量、功能、风格、色调等", .relation, "与", "杨靖宇将军殉国地整体环境", "相协调"⟩
theorem rule_a37af1cb31b6_15 (e : Evidence) :
    review check_a37af1cb31b6_15 e = .met ↔ fulfilled check_a37af1cb31b6_15 e :=
  met_iff check_a37af1cb31b6_15 e
example : tests check_a37af1cb31b6_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第十三条（节选）　在水源二级保护区内从事网箱养殖、旅游等活动的，应当采取措施，避免污染生态环境和饮用水水体。
明示途径核对
-/
def check_4c3cfbd4396d_13 : Rule := ⟨"在水源二级保护区内从事网箱养殖、旅游等活动的，", .means, "采取", "措施", "避免污染生态环境和饮用水水体"⟩
theorem rule_4c3cfbd4396d_13 (e : Evidence) :
    review check_4c3cfbd4396d_13 e = .met ↔ fulfilled check_4c3cfbd4396d_13 e :=
  met_iff check_4c3cfbd4396d_13 e
example : tests check_4c3cfbd4396d_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第二十二条（节选）　市、江源区人民政府林业部门、依法享有水源保护区内林木管理权的各类组织、个人应当采取生态保护措施，加强水源保护区内涵养林及植被的保护工作，
明示途径核对
-/
def check_4c3cfbd4396d_22 : Rule := ⟨"市、江源区人民政府林业部门、依法享有水源保护区内林木管理权的各类组织、个人", .means, "采取", "生态保护措施", "加强水源保护区内涵养林及植被的保护工作"⟩
theorem rule_4c3cfbd4396d_22 (e : Evidence) :
    review check_4c3cfbd4396d_22 e = .met ↔ fulfilled check_4c3cfbd4396d_22 e :=
  met_iff check_4c3cfbd4396d_22 e
example : tests check_4c3cfbd4396d_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

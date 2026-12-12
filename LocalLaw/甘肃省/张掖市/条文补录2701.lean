import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第九条（节选）　七彩丹霞保护管理专项规划应当与国民经济和社会发展规划、国土空间规划等相关规划相衔接，
衔接关系核对
-/
def check_b7e42252e9a9_9 : Rule := ⟨"七彩丹霞保护管理专项规划", .relation, "与", "国民经济和社会发展规划、国土空间规划等相关规划", "相衔接"⟩
theorem rule_b7e42252e9a9_9 (e : Evidence) :
    review check_b7e42252e9a9_9 e = .met ↔ fulfilled check_b7e42252e9a9_9 e :=
  met_iff check_b7e42252e9a9_9 e
example : tests check_b7e42252e9a9_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第九条（节选）　国民经济和社会发展规划以及国土空间规划等相关规划的编制、重大项目的布局，应当与地下水资源的禀赋特征、承载水平、利用现状和保护要求相适应，
适应关系核对
-/
def check_1df3539796b1_9 : Rule := ⟨"国民经济和社会发展规划以及国土空间规划等相关规划的编制、重大项目的布局，", .relation, "与", "地下水资源的禀赋特征、承载水平、利用现状和保护要求", "相适应"⟩
theorem rule_1df3539796b1_9 (e : Evidence) :
    review check_1df3539796b1_9 e = .met ↔ fulfilled check_1df3539796b1_9 e :=
  met_iff check_1df3539796b1_9 e
example : tests check_1df3539796b1_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第七条（节选）　城市建筑外立面造型、色调、风格应当与城市风貌、周边景观相协调。
协调关系核对
-/
def check_bdbdb847ecdf_7 : Rule := ⟨"城市建筑外立面造型、色调、风格", .relation, "与", "城市风貌、周边景观", "相协调"⟩
theorem rule_bdbdb847ecdf_7 (e : Evidence) :
    review check_bdbdb847ecdf_7 e = .met ↔ fulfilled check_bdbdb847ecdf_7 e :=
  met_iff check_bdbdb847ecdf_7 e
example : tests check_bdbdb847ecdf_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第三十二条（节选）　新建、改扩建的公共建筑、商业街区、居住区、大（中）型建筑等，应当按照配建标准、设计规范和安全技术标准建设停车场（库），
遵照依据核对
-/
def check_36941edfa4e5_32 : Rule := ⟨"新建、改扩建的公共建筑、商业街区、居住区、大（中）型建筑等，", .source, "按照", "配建标准、设计", "规范和安全技术标准建设停车场（库）"⟩
theorem rule_36941edfa4e5_32 (e : Evidence) :
    review check_36941edfa4e5_32 e = .met ↔ fulfilled check_36941edfa4e5_32 e :=
  met_iff check_36941edfa4e5_32 e
example : tests check_36941edfa4e5_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第二十六条（节选）　城市道路、广场、单位、居住小区等公共场所卫生保洁作业应当按照清扫保洁作业标准和错峰作业要求，推行机械化清扫清洗为主、人工清扫保洁为辅的作业方式，
遵照依据核对
-/
def check_6f8457095d3f_26 : Rule := ⟨"城市道路、广场、单位、居住小区等公共场所卫生保洁作业", .source, "按照", "清扫保洁作业标准和错峰作业要求", "推行机械化清扫清洗为主、人工清扫保洁为辅的作业方式"⟩
theorem rule_6f8457095d3f_26 (e : Evidence) :
    review check_6f8457095d3f_26 e = .met ↔ fulfilled check_6f8457095d3f_26 e :=
  met_iff check_6f8457095d3f_26 e
example : tests check_6f8457095d3f_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第三十七条（节选）　市、县（区）人民政府应当按照国土空间规划和环境保护要求合理规划工业园区布局，严格产业准入、淘汰落后产能，
遵照依据核对
-/
def check_6f8457095d3f_37 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "国土空间规划和环境保护要求合理规划工业园区布局", "严格产业准入、淘汰落后产能"⟩
theorem rule_6f8457095d3f_37 (e : Evidence) :
    review check_6f8457095d3f_37 e = .met ↔ fulfilled check_6f8457095d3f_37 e :=
  met_iff check_6f8457095d3f_37 e
example : tests check_6f8457095d3f_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第三十八条（节选）　工业生产企业应当采取密闭、围挡、遮盖、清扫、洒水等措施，减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放。
明示途径核对
-/
def check_6f8457095d3f_38 : Rule := ⟨"工业生产企业", .means, "采取", "密闭、围挡、遮盖、清扫、洒水等措施", "减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放"⟩
theorem rule_6f8457095d3f_38 (e : Evidence) :
    review check_6f8457095d3f_38 e = .met ↔ fulfilled check_6f8457095d3f_38 e :=
  met_iff check_6f8457095d3f_38 e
example : tests check_6f8457095d3f_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第二十条（节选）　执法、司法应当依照法定程序，做到用语规范、礼貌周到、公正文明。
遵照依据核对
-/
def check_f91168fe104d_20 : Rule := ⟨"执法、司法", .source, "依照", "法定程序", "做到用语规范、礼貌周到、公正文明"⟩
theorem rule_f91168fe104d_20 (e : Evidence) :
    review check_f91168fe104d_20 e = .met ↔ fulfilled check_f91168fe104d_20 e :=
  met_iff check_f91168fe104d_20 e
example : tests check_f91168fe104d_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

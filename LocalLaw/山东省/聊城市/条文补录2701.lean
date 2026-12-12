import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第二十七条（节选）　各项保护规划应当与文物保护、环境保护、交通运输、水利、林业和消防等其他专项规划相协调。
协调关系核对
-/
def check_3fcc33cad437_27 : Rule := ⟨"各项保护规划", .relation, "与", "文物保护、环境保护、交通运输、水利、林业和消防等其他专项规划", "相协调"⟩
theorem rule_3fcc33cad437_27 (e : Evidence) :
    review check_3fcc33cad437_27 e = .met ↔ fulfilled check_3fcc33cad437_27 e :=
  met_iff check_3fcc33cad437_27 e
example : tests check_3fcc33cad437_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第三十七条（节选）　历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落所在地乡镇人民政府、街道办事处应当采取多种方式开展日常巡查，
明示途径核对
-/
def check_3fcc33cad437_37 : Rule := ⟨"历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落所在地乡镇人民政府、街道办事处", .means, "采取", "多种方式", "开展日常巡查"⟩
theorem rule_3fcc33cad437_37 (e : Evidence) :
    review check_3fcc33cad437_37 e = .met ↔ fulfilled check_3fcc33cad437_37 e :=
  met_iff check_3fcc33cad437_37 e
example : tests check_3fcc33cad437_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第十六条（节选）　养护责任人应当结合树木生长特征和环境，加强日常养护。
结合情形核对
-/
def check_2933b2590f2b_16 : Rule := ⟨"养护责任人", .circumstance, "结合", "树木生长特征和环境", "加强日常养护"⟩
theorem rule_2933b2590f2b_16 (e : Evidence) :
    review check_2933b2590f2b_16 e = .met ↔ fulfilled check_2933b2590f2b_16 e :=
  met_iff check_2933b2590f2b_16 e
example : tests check_2933b2590f2b_16 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第八条（节选）　排放大气污染物的单位和个人应当采取有效措施，防止、减少大气污染，
明示途径核对
-/
def check_f51297b3b9c9_8 : Rule := ⟨"排放大气污染物的单位和个人", .means, "采取", "有效措施", "防止、减少大气污染"⟩
theorem rule_f51297b3b9c9_8 (e : Evidence) :
    review check_f51297b3b9c9_8 e = .met ↔ fulfilled check_f51297b3b9c9_8 e :=
  met_iff check_f51297b3b9c9_8 e
example : tests check_f51297b3b9c9_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第十一条（节选）　市人民政府应当按照省人民政府下达的重点大气污染物总量控制目标，削减和控制排放总量。
遵照依据核对
-/
def check_f51297b3b9c9_11 : Rule := ⟨"市人民政府", .source, "按照", "省人民政府下达的重点大气污染物总量控制目标", "削减和控制排放总量"⟩
theorem rule_f51297b3b9c9_11 (e : Evidence) :
    review check_f51297b3b9c9_11 e = .met ↔ fulfilled check_f51297b3b9c9_11 e :=
  met_iff check_f51297b3b9c9_11 e
example : tests check_f51297b3b9c9_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第十六条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护大气污染物排放自动监测设备，
遵照依据核对
-/
def check_f51297b3b9c9_16 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护大气污染物排放自动监测设备"⟩
theorem rule_f51297b3b9c9_16 (e : Evidence) :
    review check_f51297b3b9c9_16 e = .met ↔ fulfilled check_f51297b3b9c9_16 e :=
  met_iff check_f51297b3b9c9_16 e
example : tests check_f51297b3b9c9_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当按照循环经济和清洁生产的要求，合理规划工业布局，
遵照依据核对
-/
def check_f51297b3b9c9_24 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "循环经济和清洁生产的要求", "合理规划工业布局"⟩
theorem rule_f51297b3b9c9_24 (e : Evidence) :
    review check_f51297b3b9c9_24 e = .met ↔ fulfilled check_f51297b3b9c9_24 e :=
  met_iff check_f51297b3b9c9_24 e
example : tests check_f51297b3b9c9_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第二十八条（节选）　加油加气站、储油储气库和使用油罐车、气罐车、储油罐等的单位，应当按照国家规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_f51297b3b9c9_28 : Rule := ⟨"加油加气站、储油储气库和使用油罐车、气罐车、储油罐等的单位，", .source, "按照", "国家规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_f51297b3b9c9_28 (e : Evidence) :
    review check_f51297b3b9c9_28 e = .met ↔ fulfilled check_f51297b3b9c9_28 e :=
  met_iff check_f51297b3b9c9_28 e
example : tests check_f51297b3b9c9_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第二十一条（节选）　文化馆、图书馆、博物馆、美术馆等公共文化机构和大运河文化学术研究、保护等机构，应当根据各自业务范围开展大运河文化遗产的宣传、展示、整理、研究、学术交流等活动。
遵照依据核对
-/
def check_3f97e241c666_21 : Rule := ⟨"文化馆、图书馆、博物馆、美术馆等公共文化机构和大运河文化学术研究、保护等机构，", .source, "根据", "各自业务范围", "开展大运河文化遗产的宣传、展示、整理、研究、学术交流等活动"⟩
theorem rule_3f97e241c666_21 (e : Evidence) :
    review check_3f97e241c666_21 e = .met ↔ fulfilled check_3f97e241c666_21 e :=
  met_iff check_3f97e241c666_21 e
example : tests check_3f97e241c666_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第二十七条（节选）　城镇内涝防治应当与海绵城市建设相结合，
结合关系核对
-/
def check_c05b328b2e02_27 : Rule := ⟨"城镇内涝防治", .relation, "与", "海绵城市建设", "相结合"⟩
theorem rule_c05b328b2e02_27 (e : Evidence) :
    review check_c05b328b2e02_27 e = .met ↔ fulfilled check_c05b328b2e02_27 e :=
  met_iff check_c05b328b2e02_27 e
example : tests check_c05b328b2e02_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第九条（节选）　市、县（市、区）人民政府应当依照法律、法规，科学运用巡查督查、考核考察、激励惩戒等措施，
遵照依据核对
-/
def check_3c46f8904565_9 : Rule := ⟨"市、县（市、区）人民政府", .source, "依照", "法律、法规", "科学运用巡查督查、考核考察、激励惩戒等措施"⟩
theorem rule_3c46f8904565_9 (e : Evidence) :
    review check_3c46f8904565_9 e = .met ↔ fulfilled check_3c46f8904565_9 e :=
  met_iff check_3c46f8904565_9 e
example : tests check_3c46f8904565_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

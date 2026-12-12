import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第九条（节选）　市、县（区）城市绿化行政主管部门应当依据国土空间总体规划编制城市绿地系统规划、年度城市绿化建设和养护管理计划。
遵照依据核对
-/
def check_599dd72c644a_9 : Rule := ⟨"市、县（区）城市绿化行政主管部门", .source, "依据", "国土空间总体规划", "编制城市绿地系统规划、年度城市绿化建设和养护管理计划"⟩
theorem rule_599dd72c644a_9 (e : Evidence) :
    review check_599dd72c644a_9 e = .met ↔ fulfilled check_599dd72c644a_9 e :=
  met_iff check_599dd72c644a_9 e
example : tests check_599dd72c644a_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第二十九条（节选）　对不经过排气筒集中排放的大气污染物，排污单位应当采取密闭、封闭、集中收集、吸附、分解等处理措施，严格控制生产环节以及内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放。
明示途径核对
-/
def check_27cc98f88101_29 : Rule := ⟨"对不经过排气筒集中排放的大气污染物，排污单位", .means, "采取", "密闭、封闭、集中收集、吸附、分解等处理措施", "严格控制生产环节以及内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放"⟩
theorem rule_27cc98f88101_29 (e : Evidence) :
    review check_27cc98f88101_29 e = .met ↔ fulfilled check_27cc98f88101_29 e :=
  met_iff check_27cc98f88101_29 e
example : tests check_27cc98f88101_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十八条（节选）　畜禽养殖场等应当采取措施防止恶臭气体污染。
明示途径核对
-/
def check_27cc98f88101_48 : Rule := ⟨"畜禽养殖场等", .means, "采取", "措施", "防止恶臭气体污染"⟩
theorem rule_27cc98f88101_48 (e : Evidence) :
    review check_27cc98f88101_48 e = .met ↔ fulfilled check_27cc98f88101_48 e :=
  met_iff check_27cc98f88101_48 e
example : tests check_27cc98f88101_48 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第十七条（节选）　市、县（区）人民政府应当按照国家和省生态环境保护的要求，合理规划工业布局，
遵照依据核对
-/
def check_0556c9396557_17 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "国家和省生态环境保护的要求", "合理规划工业布局"⟩
theorem rule_0556c9396557_17 (e : Evidence) :
    review check_0556c9396557_17 e = .met ↔ fulfilled check_0556c9396557_17 e :=
  met_iff check_0556c9396557_17 e
example : tests check_0556c9396557_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第二十四条（节选）　城市、镇（乡）新区的开发和建设，应当按照城市、镇（乡）污水处理规划确定的建设时序，优先安排污水处理设施及配套管网建设。
遵照依据核对
-/
def check_0556c9396557_24 : Rule := ⟨"城市、镇（乡）新区的开发和建设，", .source, "按照", "城市、镇（乡）污水处理规划确定的建设时序", "优先安排污水处理设施及配套管网建设"⟩
theorem rule_0556c9396557_24 (e : Evidence) :
    review check_0556c9396557_24 e = .met ↔ fulfilled check_0556c9396557_24 e :=
  met_iff check_0556c9396557_24 e
example : tests check_0556c9396557_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第四条（节选）　保护非物质文化遗产，应当结合中国牡丹之都、武术之乡、书画之乡、戏曲之乡、民间艺术之乡文化特色，注重其原真性、整体性、传承性，
结合情形核对
-/
def check_051a3892848a_4 : Rule := ⟨"保护非物质文化遗产，", .circumstance, "结合", "中国牡丹之都、武术之乡、书画之乡、戏曲之乡、民间艺术之乡文化特色", "注重其原真性、整体性、传承性"⟩
theorem rule_051a3892848a_4 (e : Evidence) :
    review check_051a3892848a_4 e = .met ↔ fulfilled check_051a3892848a_4 e :=
  met_iff check_051a3892848a_4 e
example : tests check_051a3892848a_4 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十一条（节选）　工业企业应当按照国家发布的高耗水产业准入负面清单和淘汰类高耗水产业目录，应用高效冷却、无水清洗、废污水再生利用、高耗水生产工艺替代等节水工艺和技术，
遵照依据核对
-/
def check_dcde4a77fc55_11 : Rule := ⟨"工业企业", .source, "按照", "国家发布的高耗水产业准入负面清单和淘汰类高耗水产业目录", "应用高效冷却、无水清洗、废污水再生利用、高耗水生产工艺替代等节水工艺和技术"⟩
theorem rule_dcde4a77fc55_11 (e : Evidence) :
    review check_dcde4a77fc55_11 e = .met ↔ fulfilled check_dcde4a77fc55_11 e :=
  met_iff check_dcde4a77fc55_11 e
example : tests check_dcde4a77fc55_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

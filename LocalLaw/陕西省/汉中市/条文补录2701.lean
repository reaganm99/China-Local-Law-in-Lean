import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第四十九条（节选）　物业服务第三方评估机构应当依照法律法规和合同约定提供专业服务，
遵照依据核对
-/
def check_6e1c84881818_49 : Rule := ⟨"物业服务第三方评估机构", .source, "依照", "法律法规和合同约定", "提供专业服务"⟩
theorem rule_6e1c84881818_49 (e : Evidence) :
    review check_6e1c84881818_49 e = .met ↔ fulfilled check_6e1c84881818_49 e :=
  met_iff check_6e1c84881818_49 e
example : tests check_6e1c84881818_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第八条（节选）　农村供水规划应当与生态城市建设相结合，
结合关系核对
-/
def check_30ee02ec2b22_8 : Rule := ⟨"农村供水规划", .relation, "与", "生态城市建设", "相结合"⟩
theorem rule_30ee02ec2b22_8 (e : Evidence) :
    review check_30ee02ec2b22_8 e = .met ↔ fulfilled check_30ee02ec2b22_8 e :=
  met_iff check_30ee02ec2b22_8 e
example : tests check_30ee02ec2b22_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第六十三条（节选）　对市地方性法规、市人民政府规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_38e1a8e9af7a_63 : Rule := ⟨"对市地方性法规、市人民政府规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_38e1a8e9af7a_63 (e : Evidence) :
    review check_38e1a8e9af7a_63 e = .met ↔ fulfilled check_38e1a8e9af7a_63 e :=
  met_iff check_38e1a8e9af7a_63 e
example : tests check_38e1a8e9af7a_63 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第八十条（节选）　市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_38e1a8e9af7a_80 : Rule := ⟨"市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_38e1a8e9af7a_80 (e : Evidence) :
    review check_38e1a8e9af7a_80 e = .met ↔ fulfilled check_38e1a8e9af7a_80 e :=
  met_iff check_38e1a8e9af7a_80 e
example : tests check_38e1a8e9af7a_80 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第十九条（节选）　从事房屋建筑、交通、市政基础设施、矿产资源开发、河道整治及建筑物、构筑物拆除等施工工程、物料运输和堆放以及其他产生扬尘污染的活动，应当采取有效防尘措施，减少空气颗粒物。
明示途径核对
-/
def check_dec71b6852e1_19 : Rule := ⟨"从事房屋建筑、交通、市政基础设施、矿产资源开发、河道整治及建筑物、构筑物拆除等施工工程、物料运输和堆放以及其他产生扬尘污染的活动，", .means, "采取", "有效防尘措施", "减少空气颗粒物"⟩
theorem rule_dec71b6852e1_19 (e : Evidence) :
    review check_dec71b6852e1_19 e = .met ↔ fulfilled check_dec71b6852e1_19 e :=
  met_iff check_dec71b6852e1_19 e
example : tests check_dec71b6852e1_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第二十三条（节选）　建筑垃圾和渣土消纳场、垃圾中转站和垃圾填埋场、污水处理厂，应当按照相关标准和要求采取防止扬尘和恶臭污染物的措施。
遵照依据核对
-/
def check_dec71b6852e1_23 : Rule := ⟨"建筑垃圾和渣土消纳场、垃圾中转站和垃圾填埋场、污水处理厂，", .source, "按照", "相关标准和要求", "采取防止扬尘和恶臭污染物的措施"⟩
theorem rule_dec71b6852e1_23 (e : Evidence) :
    review check_dec71b6852e1_23 e = .met ↔ fulfilled check_dec71b6852e1_23 e :=
  met_iff check_dec71b6852e1_23 e
example : tests check_dec71b6852e1_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第二十五条（节选）　露天开采、加工矿产资源，应当采取喷淋、防尘式开采和运输、道路硬化绿化等措施防止扬尘污染。
明示途径核对
-/
def check_dec71b6852e1_25 : Rule := ⟨"露天开采、加工矿产资源，", .means, "采取", "喷淋、防尘式开采和运输、道路硬化绿化等措施", "防止扬尘污染"⟩
theorem rule_dec71b6852e1_25 (e : Evidence) :
    review check_dec71b6852e1_25 e = .met ↔ fulfilled check_dec71b6852e1_25 e :=
  met_iff check_dec71b6852e1_25 e
example : tests check_dec71b6852e1_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第二十九条（节选）　储油库、加油站、油罐车、铁路罐车等，应当按照国家规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_dec71b6852e1_29 : Rule := ⟨"储油库、加油站、油罐车、铁路罐车等，", .source, "按照", "国家规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_dec71b6852e1_29 (e : Evidence) :
    review check_dec71b6852e1_29 e = .met ↔ fulfilled check_dec71b6852e1_29 e :=
  met_iff check_dec71b6852e1_29 e
example : tests check_dec71b6852e1_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第八条（节选）　城固县人民政府编制国土空间规划以及相关专项规划应当与张骞墓保护规划相衔接，
衔接关系核对
-/
def check_cdf153830a86_8 : Rule := ⟨"城固县人民政府编制国土空间规划以及相关专项规划", .relation, "与", "张骞墓保护规划", "相衔接"⟩
theorem rule_cdf153830a86_8 (e : Evidence) :
    review check_cdf153830a86_8 e = .met ↔ fulfilled check_cdf153830a86_8 e :=
  met_iff check_cdf153830a86_8 e
example : tests check_cdf153830a86_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第八条（节选）　市、县（区）人民政府应当按照有关规定，对在陕南民歌保护传承发展中做出突出贡献的单位和个人给予表彰、奖励。
遵照依据核对
-/
def check_9d6f774e93e3_8 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "有关规定", "对在陕南民歌保护传承发展中做出突出贡献的单位和个人给予表彰、奖励"⟩
theorem rule_9d6f774e93e3_8 (e : Evidence) :
    review check_9d6f774e93e3_8 e = .met ↔ fulfilled check_9d6f774e93e3_8 e :=
  met_iff check_9d6f774e93e3_8 e
example : tests check_9d6f774e93e3_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

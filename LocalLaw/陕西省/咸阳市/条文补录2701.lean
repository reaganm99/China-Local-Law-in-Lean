import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第三十五条（节选）　市、县（市、区）人民政府有关部门应当通过网上办理等方式，推动政务服务事项就近办理、异地办理。
明示途径核对
-/
def check_5ba6611f49a4_35 : Rule := ⟨"市、县（市、区）人民政府有关部门", .means, "通过", "网上办理等方式", "推动政务服务事项就近办理、异地办理"⟩
theorem rule_5ba6611f49a4_35 (e : Evidence) :
    review check_5ba6611f49a4_35 e = .met ↔ fulfilled check_5ba6611f49a4_35 e :=
  met_iff check_5ba6611f49a4_35 e
example : tests check_5ba6611f49a4_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四十六条（节选）　市、县（市、区）人民政府有关部门应当根据市场主体的具体生产经营情况采取合理措施，
遵照依据核对
-/
def check_5ba6611f49a4_46 : Rule := ⟨"市、县（市、区）人民政府有关部门", .source, "根据", "市场主体的具体生产经营情况", "采取合理措施"⟩
theorem rule_5ba6611f49a4_46 (e : Evidence) :
    review check_5ba6611f49a4_46 e = .met ↔ fulfilled check_5ba6611f49a4_46 e :=
  met_iff check_5ba6611f49a4_46 e
example : tests check_5ba6611f49a4_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第六条（节选）　市、县（市、区）人民政府应当按照国家和省级评比达标表彰有关规定，表彰奖励为科技成果转化作出突出贡献的组织和个人。
遵照依据核对
-/
def check_736701d5a470_6 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "国家和省级评比达标表彰有关规定", "表彰奖励为科技成果转化作出突出贡献的组织和个人"⟩
theorem rule_736701d5a470_6 (e : Evidence) :
    review check_736701d5a470_6 e = .met ↔ fulfilled check_736701d5a470_6 e :=
  met_iff check_736701d5a470_6 e
example : tests check_736701d5a470_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三十八条（节选）　市、县（市、区）人民政府及其有关部门应当采用政府首购、订购和政府购买服务等方式促进科技创新产品的应用。
明示途径核对
-/
def check_736701d5a470_38 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .means, "采用", "政府首购、订购和政府购买服务等方式", "促进科技创新产品的应用"⟩
theorem rule_736701d5a470_38 (e : Evidence) :
    review check_736701d5a470_38 e = .met ↔ fulfilled check_736701d5a470_38 e :=
  met_iff check_736701d5a470_38 e
example : tests check_736701d5a470_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第七十条（节选）　市人民政府年度立法计划中涉及的地方性法规项目应当与市人民代表大会常务委员会的立法规划、年度立法计划相衔接。
衔接关系核对
-/
def check_6cb0dcf265d9_70 : Rule := ⟨"市人民政府年度立法计划中涉及的地方性法规项目", .relation, "与", "市人民代表大会常务委员会的立法规划、年度立法计划", "相衔接"⟩
theorem rule_6cb0dcf265d9_70 (e : Evidence) :
    review check_6cb0dcf265d9_70 e = .met ↔ fulfilled check_6cb0dcf265d9_70 e :=
  met_iff check_6cb0dcf265d9_70 e
example : tests check_6cb0dcf265d9_70 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第八十二条（节选）　市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_6cb0dcf265d9_82 : Rule := ⟨"市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_6cb0dcf265d9_82 (e : Evidence) :
    review check_6cb0dcf265d9_82 e = .met ↔ fulfilled check_6cb0dcf265d9_82 e :=
  met_iff check_6cb0dcf265d9_82 e
example : tests check_6cb0dcf265d9_82 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第八十四条（节选）　对市地方性法规、市人民政府规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_6cb0dcf265d9_84 : Rule := ⟨"对市地方性法规、市人民政府规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_6cb0dcf265d9_84 (e : Evidence) :
    review check_6cb0dcf265d9_84 e = .met ↔ fulfilled check_6cb0dcf265d9_84 e :=
  met_iff check_6cb0dcf265d9_84 e
example : tests check_6cb0dcf265d9_84 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第九条（节选）　市、县（市、区）人民政府及其相关部门应当通过多种形式，开展依法文明科学养犬、狂犬病防治等宣传教育工作。
明示途径核对
-/
def check_8c3326efec32_9 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .means, "通过", "多种形式", "开展依法文明科学养犬、狂犬病防治等宣传教育工作"⟩
theorem rule_8c3326efec32_9 (e : Evidence) :
    review check_8c3326efec32_9 e = .met ↔ fulfilled check_8c3326efec32_9 e :=
  met_iff check_8c3326efec32_9 e
example : tests check_8c3326efec32_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第十七条（节选）　生活垃圾分类管理规划应当与国土空间规划相衔接。
衔接关系核对
-/
def check_ae5fe15a34b6_17 : Rule := ⟨"生活垃圾分类管理规划", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_ae5fe15a34b6_17 (e : Evidence) :
    review check_ae5fe15a34b6_17 e = .met ↔ fulfilled check_ae5fe15a34b6_17 e :=
  met_iff check_ae5fe15a34b6_17 e
example : tests check_ae5fe15a34b6_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

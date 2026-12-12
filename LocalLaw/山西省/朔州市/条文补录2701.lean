import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十六条（节选）　开展专题询问，应当按照《山西省各级人民代表大会常务委员会专题询问办法》的规定办理。
遵照依据核对
-/
def check_75b84e53d7f9_36 : Rule := ⟨"开展专题询问，", .source, "按照", "《山西省各级人民代表大会常务委员会专题询问办法》的规定", "办理"⟩
theorem rule_75b84e53d7f9_36 (e : Evidence) :
    review check_75b84e53d7f9_36 e = .met ↔ fulfilled check_75b84e53d7f9_36 e :=
  met_iff check_75b84e53d7f9_36 e
example : tests check_75b84e53d7f9_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第十条（节选）　新申请的宅基地面积，应当按照省人民政府的有关规定执行。
遵照依据核对
-/
def check_32cec86be6e9_10 : Rule := ⟨"新申请的宅基地面积，", .source, "按照", "省人民政府的有关规定", "执行"⟩
theorem rule_32cec86be6e9_10 (e : Evidence) :
    review check_32cec86be6e9_10 e = .met ↔ fulfilled check_32cec86be6e9_10 e :=
  met_iff check_32cec86be6e9_10 e
example : tests check_32cec86be6e9_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第二十三条（节选）　废铅蓄电池收集单位在收集、贮存、转运过程中应当采取措施，防止电池破损、酸液泄漏。
明示途径核对
-/
def check_ed87aab0dcb2_23 : Rule := ⟨"废铅蓄电池收集单位在收集、贮存、转运过程中", .means, "采取", "措施", "防止电池破损、酸液泄漏"⟩
theorem rule_ed87aab0dcb2_23 (e : Evidence) :
    review check_ed87aab0dcb2_23 e = .met ↔ fulfilled check_ed87aab0dcb2_23 e :=
  met_iff check_ed87aab0dcb2_23 e
example : tests check_ed87aab0dcb2_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当通过河道蓄水、生态补水、植被恢复等措施，加强桑干河流域湿地修复，
明示途径核对
-/
def check_adbd0f335c7d_24 : Rule := ⟨"市、县（市、区）人民政府", .means, "通过", "河道蓄水、生态补水、植被恢复等措施", "加强桑干河流域湿地修复"⟩
theorem rule_adbd0f335c7d_24 (e : Evidence) :
    review check_adbd0f335c7d_24 e = .met ↔ fulfilled check_adbd0f335c7d_24 e :=
  met_iff check_adbd0f335c7d_24 e
example : tests check_adbd0f335c7d_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三十四条（节选）　在地下水禁采区和限采区，市、县（市、区）人民政府应当采取措施，建设替代水源。
明示途径核对
-/
def check_adbd0f335c7d_34 : Rule := ⟨"在地下水禁采区和限采区，市、县（市、区）人民政府", .means, "采取", "措施", "建设替代水源"⟩
theorem rule_adbd0f335c7d_34 (e : Evidence) :
    review check_adbd0f335c7d_34 e = .met ↔ fulfilled check_adbd0f335c7d_34 e :=
  met_iff check_adbd0f335c7d_34 e
example : tests check_adbd0f335c7d_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第四十条（节选）　市、县（市、区）人民政府应当根据乡村振兴的实际，因地制宜推进农村污水配套管网、处理设施建设和运行维护，
遵照依据核对
-/
def check_adbd0f335c7d_40 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "乡村振兴的实际", "因地制宜推进农村污水配套管网、处理设施建设和运行维护"⟩
theorem rule_adbd0f335c7d_40 (e : Evidence) :
    review check_adbd0f335c7d_40 e = .met ↔ fulfilled check_adbd0f335c7d_40 e :=
  met_iff check_adbd0f335c7d_40 e
example : tests check_adbd0f335c7d_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第二十二条（节选）　开展的活动应当与湿地公园保护相协调，
协调关系核对
-/
def check_e0fcf0415bfe_22 : Rule := ⟨"开展的活动", .relation, "与", "湿地公园保护", "相协调"⟩
theorem rule_e0fcf0415bfe_22 (e : Evidence) :
    review check_e0fcf0415bfe_22 e = .met ↔ fulfilled check_e0fcf0415bfe_22 e :=
  met_iff check_e0fcf0415bfe_22 e
example : tests check_e0fcf0415bfe_22 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体和其他组织应当通过多种形式开展电动自行车文明驾驶、遵守道路交通安全法律法规的宣传教育，
明示途径核对
-/
def check_1ccf96265737_7 : Rule := ⟨"国家机关、企业事业单位、社会团体和其他组织", .means, "通过", "多种形式", "开展电动自行车文明驾驶、遵守道路交通安全法律法规的宣传教育"⟩
theorem rule_1ccf96265737_7 (e : Evidence) :
    review check_1ccf96265737_7 e = .met ↔ fulfilled check_1ccf96265737_7 e :=
  met_iff check_1ccf96265737_7 e
example : tests check_1ccf96265737_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

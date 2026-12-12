import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照国家和自治区有关规定，对在红色文化资源保护利用工作中做出突出贡献的公民、法人和其他组织给予表彰和奖励。
遵照依据核对
-/
def check_baf2b0814e43_10 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "国家和自治区有关规定", "对在红色文化资源保护利用工作中做出突出贡献的公民、法人和其他组织给予表彰和奖励"⟩
theorem rule_baf2b0814e43_10 (e : Evidence) :
    review check_baf2b0814e43_10 e = .met ↔ fulfilled check_baf2b0814e43_10 e :=
  met_iff check_baf2b0814e43_10 e
example : tests check_baf2b0814e43_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第二十五条（节选）　市、雅鲁藏布江流域县（区）、乡（镇）人民政府应当采取有效措施，预防土地沙化，
明示途径核对
-/
def check_bca12989c8dc_25 : Rule := ⟨"市、雅鲁藏布江流域县（区）、乡（镇）人民政府", .means, "采取", "有效措施", "预防土地沙化"⟩
theorem rule_bca12989c8dc_25 (e : Evidence) :
    review check_bca12989c8dc_25 e = .met ↔ fulfilled check_bca12989c8dc_25 e :=
  met_iff check_bca12989c8dc_25 e
example : tests check_bca12989c8dc_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四十三条（节选）　市、雅鲁藏布江流域县（区）人民政府应当按照国家发展战略和国计民生需要，支持发展雅鲁藏布江流域水电清洁能源产业。
遵照依据核对
-/
def check_bca12989c8dc_43 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .source, "按照", "国家发展战略和国计民生需要", "支持发展雅鲁藏布江流域水电清洁能源产业"⟩
theorem rule_bca12989c8dc_43 (e : Evidence) :
    review check_bca12989c8dc_43 e = .met ↔ fulfilled check_bca12989c8dc_43 e :=
  met_iff check_bca12989c8dc_43 e
example : tests check_bca12989c8dc_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

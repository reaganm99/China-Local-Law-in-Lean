import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第二十条（节选）　市、县（市、区）、乡（镇）人民政府和街道办事处应当根据实际情况，因地制宜开展环屯林、护路林建设，
遵照依据核对
-/
def check_b649b4c03e2e_20 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府和街道办事处", .source, "根据", "实际情况", "因地制宜开展环屯林、护路林建设"⟩
theorem rule_b649b4c03e2e_20 (e : Evidence) :
    review check_b649b4c03e2e_20 e = .met ↔ fulfilled check_b649b4c03e2e_20 e :=
  met_iff check_b649b4c03e2e_20 e
example : tests check_b649b4c03e2e_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第三十一条（节选）　县（市、区）人民政府应当根据当地经济条件、地理位置等实际情况，推行适合农村特点的生活垃圾分类和资源化利用方式，
遵照依据核对
-/
def check_b649b4c03e2e_31 : Rule := ⟨"县（市、区）人民政府", .source, "根据", "当地经济条件、地理位置等实际情况", "推行适合农村特点的生活垃圾分类和资源化利用方式"⟩
theorem rule_b649b4c03e2e_31 (e : Evidence) :
    review check_b649b4c03e2e_31 e = .met ↔ fulfilled check_b649b4c03e2e_31 e :=
  met_iff check_b649b4c03e2e_31 e
example : tests check_b649b4c03e2e_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第二十七条（节选）　犬只诊疗、销售、美容、配种等经营机构，应当采取措施，防止犬只扰民、破坏环境卫生。
明示途径核对
-/
def check_811d9e33df94_27 : Rule := ⟨"犬只诊疗、销售、美容、配种等经营机构，", .means, "采取", "措施", "防止犬只扰民、破坏环境卫生"⟩
theorem rule_811d9e33df94_27 (e : Evidence) :
    review check_811d9e33df94_27 e = .met ↔ fulfilled check_811d9e33df94_27 e :=
  met_iff check_811d9e33df94_27 e
example : tests check_811d9e33df94_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十九条（节选）　市、县（市、区）人民政府和有关部门应当采取措施，为外来务工人员提供就业技能培训、子女入学、法律援助等服务，
明示途径核对
-/
def check_54c40e0d3ebe_29 : Rule := ⟨"市、县（市、区）人民政府和有关部门", .means, "采取", "措施", "为外来务工人员提供就业技能培训、子女入学、法律援助等服务"⟩
theorem rule_54c40e0d3ebe_29 (e : Evidence) :
    review check_54c40e0d3ebe_29 e = .met ↔ fulfilled check_54c40e0d3ebe_29 e :=
  met_iff check_54c40e0d3ebe_29 e
example : tests check_54c40e0d3ebe_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第三十八条（节选）　旅游、农业、林草、水利、生态环境等有关行政主管部门应当采取有效措施，加强日常监管，
明示途径核对
-/
def check_54c40e0d3ebe_38 : Rule := ⟨"旅游、农业、林草、水利、生态环境等有关行政主管部门", .means, "采取", "有效措施", "加强日常监管"⟩
theorem rule_54c40e0d3ebe_38 (e : Evidence) :
    review check_54c40e0d3ebe_38 e = .met ↔ fulfilled check_54c40e0d3ebe_38 e :=
  met_iff check_54c40e0d3ebe_38 e
example : tests check_54c40e0d3ebe_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

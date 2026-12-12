import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第九条（节选）　亚高山草甸保护、利用规划应当与国土空间总体规划相衔接，
衔接关系核对
-/
def check_a749ce24d6e2_9 : Rule := ⟨"亚高山草甸保护、利用规划", .relation, "与", "国土空间总体规划", "相衔接"⟩
theorem rule_a749ce24d6e2_9 (e : Evidence) :
    review check_a749ce24d6e2_9 e = .met ↔ fulfilled check_a749ce24d6e2_9 e :=
  met_iff check_a749ce24d6e2_9 e
example : tests check_a749ce24d6e2_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第十一条（节选）　编制代县历史文化名城保护规划应当与代县国土空间总体规划相衔接，
衔接关系核对
-/
def check_726f3aaf580b_11 : Rule := ⟨"编制代县历史文化名城保护规划", .relation, "与", "代县国土空间总体规划", "相衔接"⟩
theorem rule_726f3aaf580b_11 (e : Evidence) :
    review check_726f3aaf580b_11 e = .met ↔ fulfilled check_726f3aaf580b_11 e :=
  met_iff check_726f3aaf580b_11 e
example : tests check_726f3aaf580b_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第十一条（节选）　县（市、区）人民政府应当根据有关法律、法规，制定符合本地实际的农村自建房屋建筑位置、面积、层数、层高等相关标准和规范要求以及规划审批管理的实施细则。
遵照依据核对
-/
def check_43854c23a3e5_11 : Rule := ⟨"县（市、区）人民政府", .source, "根据", "有关法律、法规", "制定符合本地实际的农村自建房屋建筑位置、面积、层数、层高等相关标准和规范要求以及规划审批管理的实施细则"⟩
theorem rule_43854c23a3e5_11 (e : Evidence) :
    review check_43854c23a3e5_11 e = .met ↔ fulfilled check_43854c23a3e5_11 e :=
  met_iff check_43854c23a3e5_11 e
example : tests check_43854c23a3e5_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第二十二条（节选）　市、县(市、区)人民政府应当按照国家和省有关规定，对在有机旱作农业发展过程中做出突出贡献的单位和个人，
遵照依据核对
-/
def check_f9ee8a9e03da_22 : Rule := ⟨"市、县(市、区)人民政府", .source, "按照", "国家和省有关规定", "对在有机旱作农业发展过程中做出突出贡献的单位和个人"⟩
theorem rule_f9ee8a9e03da_22 (e : Evidence) :
    review check_f9ee8a9e03da_22 e = .met ↔ fulfilled check_f9ee8a9e03da_22 e :=
  met_iff check_f9ee8a9e03da_22 e
example : tests check_f9ee8a9e03da_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第十七条（节选）　县（市、区）人民政府应当采取措施，引导和规范专业合作社的农民种植杂粮，
明示途径核对
-/
def check_b000d7eace51_17 : Rule := ⟨"县（市、区）人民政府", .means, "采取", "措施", "引导和规范专业合作社的农民种植杂粮"⟩
theorem rule_b000d7eace51_17 (e : Evidence) :
    review check_b000d7eace51_17 e = .met ↔ fulfilled check_b000d7eace51_17 e :=
  met_iff check_b000d7eace51_17 e
example : tests check_b000d7eace51_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第二十条（节选）　相关县（市、区）人民政府应当结合地域特点，引入优质文旅康养企业及知名运营商，
结合情形核对
-/
def check_f3026c79a05e_20 : Rule := ⟨"相关县（市、区）人民政府", .circumstance, "结合", "地域特点", "引入优质文旅康养企业及知名运营商"⟩
theorem rule_f3026c79a05e_20 (e : Evidence) :
    review check_f3026c79a05e_20 e = .met ↔ fulfilled check_f3026c79a05e_20 e :=
  met_iff check_f3026c79a05e_20 e
example : tests check_f3026c79a05e_20 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第六条（节选）　市、县（市、区）人民政府应当通过政策引导、资金扶持等措施，鼓励、支持食品小作坊、小经营店和小摊点改进生产经营条件，
明示途径核对
-/
def check_c120e6d173dc_6 : Rule := ⟨"市、县（市、区）人民政府", .means, "通过", "政策引导、资金扶持等措施", "鼓励、支持食品小作坊、小经营店和小摊点改进生产经营条件"⟩
theorem rule_c120e6d173dc_6 (e : Evidence) :
    review check_c120e6d173dc_6 e = .met ↔ fulfilled check_c120e6d173dc_6 e :=
  met_iff check_c120e6d173dc_6 e
example : tests check_c120e6d173dc_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

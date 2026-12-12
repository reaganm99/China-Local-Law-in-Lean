import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第二十条（节选）　市、县（市、区）人民政府应当结合本地经济社会发展、人口规模和疾病预防控制工作需求，参照《疾病预防控制中心建设标准》，
结合情形核对
-/
def check_e6dcb20bf463_20 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "结合", "本地经济社会发展、人口规模和疾病预防控制工作需求", "参照《疾病预防控制中心建设标准》"⟩
theorem rule_e6dcb20bf463_20 (e : Evidence) :
    review check_e6dcb20bf463_20 e = .met ↔ fulfilled check_e6dcb20bf463_20 e :=
  met_iff check_e6dcb20bf463_20 e
example : tests check_e6dcb20bf463_20 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第二十五条（节选）　县（市、区）人民政府交通运输主管部门应当按照国家和省有关规定，定期对农村公路进行路况检测和评定，
遵照依据核对
-/
def check_3fee6be7c462_25 : Rule := ⟨"县（市、区）人民政府交通运输主管部门", .source, "按照", "国家和省有关规定", "定期对农村公路进行路况检测和评定"⟩
theorem rule_3fee6be7c462_25 (e : Evidence) :
    review check_3fee6be7c462_25 e = .met ↔ fulfilled check_3fee6be7c462_25 e :=
  met_iff check_3fee6be7c462_25 e
example : tests check_3fee6be7c462_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第五条（节选）　市、县级人民政府在组织编制国土空间总体规划时应当按照国家和省有关规定，综合考虑人口居住分布状况、适龄人口数量及交通、现有教育资源等因素，
遵照依据核对
-/
def check_e347f538f52d_5 : Rule := ⟨"市、县级人民政府在组织编制国土空间总体规划时", .source, "按照", "国家和省有关规定", "综合考虑人口居住分布状况、适龄人口数量及交通、现有教育资源等因素"⟩
theorem rule_e347f538f52d_5 (e : Evidence) :
    review check_e347f538f52d_5 e = .met ↔ fulfilled check_e347f538f52d_5 e :=
  met_iff check_e347f538f52d_5 e
example : tests check_e347f538f52d_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

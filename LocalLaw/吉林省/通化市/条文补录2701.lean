import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第二十二条（节选）　犬只诊疗、销售、美容、配种等经营机构，应当采取措施，防止犬只扰民、破坏环境卫生。
明示途径核对
-/
def check_d1a1f976935f_22 : Rule := ⟨"犬只诊疗、销售、美容、配种等经营机构，", .means, "采取", "措施", "防止犬只扰民、破坏环境卫生"⟩
theorem rule_d1a1f976935f_22 (e : Evidence) :
    review check_d1a1f976935f_22 e = .met ↔ fulfilled check_d1a1f976935f_22 e :=
  met_iff check_d1a1f976935f_22 e
example : tests check_d1a1f976935f_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第十四条（节选）　市、县、区人民政府应当按照地表水功能区划确定的水质要求和水行政部门核定的水域纳污能力，严格实行水源主要污染物排放总量控制制度。
遵照依据核对
-/
def check_b376b9c9558a_14 : Rule := ⟨"市、县、区人民政府", .source, "按照", "地表水功能区划确定的水质要求和水行政部门核定的水域纳污能力", "严格实行水源主要污染物排放总量控制制度"⟩
theorem rule_b376b9c9558a_14 (e : Evidence) :
    review check_b376b9c9558a_14 e = .met ↔ fulfilled check_b376b9c9558a_14 e :=
  met_iff check_b376b9c9558a_14 e
example : tests check_b376b9c9558a_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第十八条（节选）　起草法规草案，应当通过座谈、论证、听证、咨询和向社会公开征求意见等多种形式，保证人民群众的利益诉求和意志主张充分表达。
明示途径核对
-/
def check_1eeca84e8c15_18 : Rule := ⟨"起草法规草案，", .means, "通过", "座谈、论证、听证、咨询和向社会公开征求意见等多种形式", "保证人民群众的利益诉求和意志主张充分表达"⟩
theorem rule_1eeca84e8c15_18 (e : Evidence) :
    review check_1eeca84e8c15_18 e = .met ↔ fulfilled check_1eeca84e8c15_18 e :=
  met_iff check_1eeca84e8c15_18 e
example : tests check_1eeca84e8c15_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第六条（节选）　市、县（市）人民政府应当采用先进科学技术、管理模式，加强空间数据库建设，
明示途径核对
-/
def check_b6e1b55a61ba_6 : Rule := ⟨"市、县（市）人民政府", .means, "采用", "先进科学技术、管理模式", "加强空间数据库建设"⟩
theorem rule_b6e1b55a61ba_6 (e : Evidence) :
    review check_b6e1b55a61ba_6 e = .met ↔ fulfilled check_b6e1b55a61ba_6 e :=
  met_iff check_b6e1b55a61ba_6 e
example : tests check_b6e1b55a61ba_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第二十五条（节选）　市、县两级人民政府应当根据规划设置公共张贴栏、电子显示屏等设施，
遵照依据核对
-/
def check_9af5cc345bba_25 : Rule := ⟨"市、县两级人民政府", .source, "根据", "规划", "设置公共张贴栏、电子显示屏等设施"⟩
theorem rule_9af5cc345bba_25 (e : Evidence) :
    review check_9af5cc345bba_25 e = .met ↔ fulfilled check_9af5cc345bba_25 e :=
  met_iff check_9af5cc345bba_25 e
example : tests check_9af5cc345bba_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十条（节选）　红色旅游发展专项规划应当结合地域特色与发展实际，符合红色旅游融合发展、产品开发、文化建设、服务质量提升等要求。
结合情形核对
-/
def check_910aefe264df_10 : Rule := ⟨"红色旅游发展专项规划", .circumstance, "结合", "地域特色与发展实际", "符合红色旅游融合发展、产品开发、文化建设、服务质量提升等要求"⟩
theorem rule_910aefe264df_10 (e : Evidence) :
    review check_910aefe264df_10 e = .met ↔ fulfilled check_910aefe264df_10 e :=
  met_iff check_910aefe264df_10 e
example : tests check_910aefe264df_10 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

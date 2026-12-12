import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第八条（节选）　市、县、区人民政府以及有关管理部门，乡镇人民政府、街道办事处、社区行政事务管理中心、村（居）民委员会、物业服务企业、相关行业协会、动物保护组织应当通过多种形式，开展依法养犬、文明养犬、狂犬病防治知识宣传教育，
明示途径核对
-/
def check_43cdc5e12ee2_8 : Rule := ⟨"市、县、区人民政府以及有关管理部门，乡镇人民政府、街道办事处、社区行政事务管理中心、村（居）民委员会、物业服务企业、相关行业协会、动物保护组织", .means, "通过", "多种形式", "开展依法养犬、文明养犬、狂犬病防治知识宣传教育"⟩
theorem rule_43cdc5e12ee2_8 (e : Evidence) :
    review check_43cdc5e12ee2_8 e = .met ↔ fulfilled check_43cdc5e12ee2_8 e :=
  met_iff check_43cdc5e12ee2_8 e
example : tests check_43cdc5e12ee2_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第二十条（节选）　单位和个人是生活垃圾分类投放的责任主体，应当按照分类要求，将生活垃圾分别投放至相应的收集容器。
遵照依据核对
-/
def check_d3ef94b8b963_20 : Rule := ⟨"单位和个人是生活垃圾分类投放的责任主体，", .source, "按照", "分类要求", "将生活垃圾分别投放至相应的收集容器"⟩
theorem rule_d3ef94b8b963_20 (e : Evidence) :
    review check_d3ef94b8b963_20 e = .met ↔ fulfilled check_d3ef94b8b963_20 e :=
  met_iff check_d3ef94b8b963_20 e
example : tests check_d3ef94b8b963_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第二十五条（节选）　沿路的单位和商住户应当按照协议保护门前树木花草和绿化设施，
遵照依据核对
-/
def check_28538618fb8a_25 : Rule := ⟨"沿路的单位和商住户", .source, "按照", "协议", "保护门前树木花草和绿化设施"⟩
theorem rule_28538618fb8a_25 (e : Evidence) :
    review check_28538618fb8a_25 e = .met ↔ fulfilled check_28538618fb8a_25 e :=
  met_iff check_28538618fb8a_25 e
example : tests check_28538618fb8a_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第二十一条（节选）　报刊、广播、电视、网络等媒体应当通过开设专题专栏、发布公益广告等形式，广泛传播大遗址蕴含的文化精髓和时代价值，
明示途径核对
-/
def check_6d5f6a366d15_21 : Rule := ⟨"报刊、广播、电视、网络等媒体", .means, "通过", "开设专题专栏、发布公益广告等形式", "广泛传播大遗址蕴含的文化精髓和时代价值"⟩
theorem rule_6d5f6a366d15_21 (e : Evidence) :
    review check_6d5f6a366d15_21 e = .met ↔ fulfilled check_6d5f6a366d15_21 e :=
  met_iff check_6d5f6a366d15_21 e
example : tests check_6d5f6a366d15_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第三十八条（节选）　卫生健康主管部门、红十字会应当采取多种形式开展急救知识和技能的宣传教育，
明示途径核对
-/
def check_58d3bbc0e1b1_38 : Rule := ⟨"卫生健康主管部门、红十字会", .means, "采取", "多种形式", "开展急救知识和技能的宣传教育"⟩
theorem rule_58d3bbc0e1b1_38 (e : Evidence) :
    review check_58d3bbc0e1b1_38 e = .met ↔ fulfilled check_58d3bbc0e1b1_38 e :=
  met_iff check_58d3bbc0e1b1_38 e
example : tests check_58d3bbc0e1b1_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第十一条（节选）　项目选址、布局、高度、体量、造型、风格和色彩等，应当与周围景观和环境相协调。
协调关系核对
-/
def check_71a5902281b4_11 : Rule := ⟨"项目选址、布局、高度、体量、造型、风格和色彩等，", .relation, "与", "周围景观和环境", "相协调"⟩
theorem rule_71a5902281b4_11 (e : Evidence) :
    review check_71a5902281b4_11 e = .met ↔ fulfilled check_71a5902281b4_11 e :=
  met_iff check_71a5902281b4_11 e
example : tests check_71a5902281b4_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

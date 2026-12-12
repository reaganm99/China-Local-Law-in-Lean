import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第十一条（节选）　市、县级人民政府应当按照水生态环境保护规划开展入海河流系统治理，
遵照依据核对
-/
def check_81b68c1c9d14_11 : Rule := ⟨"市、县级人民政府", .source, "按照", "水生态环境", "保护规划开展入海河流系统治理"⟩
theorem rule_81b68c1c9d14_11 (e : Evidence) :
    review check_81b68c1c9d14_11 e = .met ↔ fulfilled check_81b68c1c9d14_11 e :=
  met_iff check_81b68c1c9d14_11 e
example : tests check_81b68c1c9d14_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第十六条（节选）　尚不具备雨污分流改造条件的，应当采取污水截流、雨水调蓄和治理等措施，防止污水溢流污染水体。
明示途径核对
-/
def check_81b68c1c9d14_16 : Rule := ⟨"尚不具备雨污分流改造条件的，", .means, "采取", "污水截流、雨水调蓄和治理等措施", "防止污水溢流污染水体"⟩
theorem rule_81b68c1c9d14_16 (e : Evidence) :
    review check_81b68c1c9d14_16 e = .met ↔ fulfilled check_81b68c1c9d14_16 e :=
  met_iff check_81b68c1c9d14_16 e
example : tests check_81b68c1c9d14_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第八条（节选）　城镇排水与污水处理规划的编制，应当依据国土空间规划和水生态环境保护规划，
遵照依据核对
-/
def check_fad214dbd945_8 : Rule := ⟨"城镇排水与污水处理规划的编制，", .source, "依据", "国土空间规划和水生态环境", "保护规划"⟩
theorem rule_fad214dbd945_8 (e : Evidence) :
    review check_fad214dbd945_8 e = .met ↔ fulfilled check_fad214dbd945_8 e :=
  met_iff check_fad214dbd945_8 e
example : tests check_fad214dbd945_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第二十二条（节选）　船舶含油污水应当按照有关规定处理，
遵照依据核对
-/
def check_fad214dbd945_22 : Rule := ⟨"船舶含油污水", .source, "按照", "有关规定", "处理"⟩
theorem rule_fad214dbd945_22 (e : Evidence) :
    review check_fad214dbd945_22 e = .met ↔ fulfilled check_fad214dbd945_22 e :=
  met_iff check_fad214dbd945_22 e
example : tests check_fad214dbd945_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第六条（节选）　广播、电视、报刊和互联网等新闻媒体应当通过多种形式宣传普及市容管理法律、法规和相关知识，
明示途径核对
-/
def check_8187ee855d7d_6 : Rule := ⟨"广播、电视、报刊和互联网等新闻媒体", .means, "通过", "多种形式", "宣传普及市容管理法律、法规和相关知识"⟩
theorem rule_8187ee855d7d_6 (e : Evidence) :
    review check_8187ee855d7d_6 e = .met ↔ fulfilled check_8187ee855d7d_6 e :=
  met_iff check_8187ee855d7d_6 e
example : tests check_8187ee855d7d_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第三十二条（节选）　亲水平台等休闲设施和水上娱乐、运动设施应当与岸上景观相协调，
协调关系核对
-/
def check_8187ee855d7d_32 : Rule := ⟨"亲水平台等休闲设施和水上娱乐、运动设施", .relation, "与", "岸上景观", "相协调"⟩
theorem rule_8187ee855d7d_32 (e : Evidence) :
    review check_8187ee855d7d_32 e = .met ↔ fulfilled check_8187ee855d7d_32 e :=
  met_iff check_8187ee855d7d_32 e
example : tests check_8187ee855d7d_32 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第五条（节选）　国家机关、社会团体、企业事业单位和各类媒体，应当采取多种形式，开展卫生健康教育和遵守卫生公德的宣传。
明示途径核对
-/
def check_56ab34e53f30_5 : Rule := ⟨"国家机关、社会团体、企业事业单位和各类媒体，", .means, "采取", "多种形式", "开展卫生健康教育和遵守卫生公德的宣传"⟩
theorem rule_56ab34e53f30_5 (e : Evidence) :
    review check_56ab34e53f30_5 e = .met ↔ fulfilled check_56ab34e53f30_5 e :=
  met_iff check_56ab34e53f30_5 e
example : tests check_56ab34e53f30_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第二十一条（节选）　本市城市规划应当结合地形地貌进行设计与建筑布局，强化城市空间管制要求和绿地范围控制要求，
结合情形核对
-/
def check_ee196aaff2f9_21 : Rule := ⟨"本市城市规划", .circumstance, "结合", "地形地貌进行设计与建筑布局", "强化城市空间管制要求和绿地范围控制要求"⟩
theorem rule_ee196aaff2f9_21 (e : Evidence) :
    review check_ee196aaff2f9_21 e = .met ↔ fulfilled check_ee196aaff2f9_21 e :=
  met_iff check_ee196aaff2f9_21 e
example : tests check_ee196aaff2f9_21 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第七条（节选）　本市各级人民政府、有关部门和新闻媒体应当通过多种形式，开展依法养犬、文明养犬、防治狂犬病的宣传、教育。
明示途径核对
-/
def check_9646b249413f_7 : Rule := ⟨"本市各级人民政府、有关部门和新闻媒体", .means, "通过", "多种形式", "开展依法养犬、文明养犬、防治狂犬病的宣传、教育"⟩
theorem rule_9646b249413f_7 (e : Evidence) :
    review check_9646b249413f_7 e = .met ↔ fulfilled check_9646b249413f_7 e :=
  met_iff check_9646b249413f_7 e
example : tests check_9646b249413f_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第九条（节选）　军山湖保护利用规划应当与沿湖乡、镇规划和土地利用规划相衔接，
衔接关系核对
-/
def check_ec0337586ab5_9 : Rule := ⟨"军山湖保护利用规划", .relation, "与", "沿湖乡、镇规划和土地利用规划", "相衔接"⟩
theorem rule_ec0337586ab5_9 (e : Evidence) :
    review check_ec0337586ab5_9 e = .met ↔ fulfilled check_ec0337586ab5_9 e :=
  met_iff check_ec0337586ab5_9 e
example : tests check_ec0337586ab5_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第九条（节选）　地下管线行业主管部门应当依据国土空间总体规划、地下管线综合规划和行业发展规划，组织编制本行业地下管线专项规划，
遵照依据核对
-/
def check_34d68d0bc6cb_9 : Rule := ⟨"地下管线行业主管部门", .source, "依据", "国土空间总体规划、地下管线综合规划和行业发展规划", "组织编制本行业地下管线专项规划"⟩
theorem rule_34d68d0bc6cb_9 (e : Evidence) :
    review check_34d68d0bc6cb_9 e = .met ↔ fulfilled check_34d68d0bc6cb_9 e :=
  met_iff check_34d68d0bc6cb_9 e
example : tests check_34d68d0bc6cb_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第五十条（节选）　市、县（区）人民政府应当按照财权与事权相匹配的原则，将地下管线普查及地下管网综合管理信息系统建设、更新、运行和维护经费在本级预算安排中统筹保障。
遵照依据核对
-/
def check_34d68d0bc6cb_50 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "财权与事权相匹配的原则", "将地下管线普查及地下管网综合管理信息系统建设、更新、运行和维护经费在本级预算安排中统筹保障"⟩
theorem rule_34d68d0bc6cb_50 (e : Evidence) :
    review check_34d68d0bc6cb_50 e = .met ↔ fulfilled check_34d68d0bc6cb_50 e :=
  met_iff check_34d68d0bc6cb_50 e
example : tests check_34d68d0bc6cb_50 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第十八条（节选）　节能服务机构开展工业节能咨询、设计、评估、检测、审计、认证等服务，应当根据节能法律、法规、规章和标准的规定，客观、公正提供有关数据和分析报告。
遵照依据核对
-/
def check_91690f3dd64b_18 : Rule := ⟨"节能服务机构开展工业节能咨询、设计、评估、检测、审计、认证等服务，", .source, "根据", "节能法律、法规、规章和标准的规定", "客观、公正提供有关数据和分析报告"⟩
theorem rule_91690f3dd64b_18 (e : Evidence) :
    review check_91690f3dd64b_18 e = .met ↔ fulfilled check_91690f3dd64b_18 e :=
  met_iff check_91690f3dd64b_18 e
example : tests check_91690f3dd64b_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第十一条（节选）　市国土资源部门应当根据轨道交通规划和周边情况，将符合条件的用地纳入土地储备。
遵照依据核对
-/
def check_28c96519ed73_11 : Rule := ⟨"市国土资源部门", .source, "根据", "轨道交通规划和周边情况", "将符合条件的用地纳入土地储备"⟩
theorem rule_28c96519ed73_11 (e : Evidence) :
    review check_28c96519ed73_11 e = .met ↔ fulfilled check_28c96519ed73_11 e :=
  met_iff check_28c96519ed73_11 e
example : tests check_28c96519ed73_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第二十一条（节选）　饮用水水源保护区、准保护区设置的隔离防护等设施应当与周围环境相协调。
协调关系核对
-/
def check_acf80030145a_21 : Rule := ⟨"饮用水水源保护区、准保护区设置的隔离防护等设施", .relation, "与", "周围环境", "相协调"⟩
theorem rule_acf80030145a_21 (e : Evidence) :
    review check_acf80030145a_21 e = .met ↔ fulfilled check_acf80030145a_21 e :=
  met_iff check_acf80030145a_21 e
example : tests check_acf80030145a_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

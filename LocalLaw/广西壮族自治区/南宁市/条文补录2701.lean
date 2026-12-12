import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第六条（节选）　公益林规划应当与土地利用总体规划、城市总体规划相衔接，
衔接关系核对
-/
def check_849f0217b32c_6 : Rule := ⟨"公益林规划", .relation, "与", "土地利用总体规划、城市总体规划", "相衔接"⟩
theorem rule_849f0217b32c_6 (e : Evidence) :
    review check_849f0217b32c_6 e = .met ↔ fulfilled check_849f0217b32c_6 e :=
  met_iff check_849f0217b32c_6 e
example : tests check_849f0217b32c_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第三十条（节选）　以出租汽车车辆为载体设置广告的，应当按照规定设置，
遵照依据核对
-/
def check_402b60b11e76_30 : Rule := ⟨"以出租汽车车辆为载体设置广告的，", .source, "按照", "规定", "设置"⟩
theorem rule_402b60b11e76_30 (e : Evidence) :
    review check_402b60b11e76_30 e = .met ↔ fulfilled check_402b60b11e76_30 e :=
  met_iff check_402b60b11e76_30 e
example : tests check_402b60b11e76_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第二十八条（节选）　经营酒店、游泳、水上娱乐、车辆清洗、大型景观等项目应当采取节水措施，实现循环用水。
明示途径核对
-/
def check_517714ca337b_28 : Rule := ⟨"经营酒店、游泳、水上娱乐、车辆清洗、大型景观等项目", .means, "采取", "节水措施", "实现循环用水"⟩
theorem rule_517714ca337b_28 (e : Evidence) :
    review check_517714ca337b_28 e = .met ↔ fulfilled check_517714ca337b_28 e :=
  met_iff check_517714ca337b_28 e
example : tests check_517714ca337b_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第六条（节选）　新建、改建、扩建建设工程应当按照海绵城市规划建设雨水收集利用设施，
遵照依据核对
-/
def check_67da9d6cf326_6 : Rule := ⟨"新建、改建、扩建建设工程", .source, "按照", "海绵城市规划", "建设雨水收集利用设施"⟩
theorem rule_67da9d6cf326_6 (e : Evidence) :
    review check_67da9d6cf326_6 e = .met ↔ fulfilled check_67da9d6cf326_6 e :=
  met_iff check_67da9d6cf326_6 e
example : tests check_67da9d6cf326_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第十三条（节选）　湿地公园内建设项目的选址、布局以及建（构）筑物的高度、体量、造型、风格和色调等，应当与周围景观和环境相协调。
协调关系核对
-/
def check_73f5c7c48a90_13 : Rule := ⟨"湿地公园内建设项目的选址、布局以及建（构）筑物的高度、体量、造型、风格和色调等，", .relation, "与", "周围景观和环境", "相协调"⟩
theorem rule_73f5c7c48a90_13 (e : Evidence) :
    review check_73f5c7c48a90_13 e = .met ↔ fulfilled check_73f5c7c48a90_13 e :=
  met_iff check_73f5c7c48a90_13 e
example : tests check_73f5c7c48a90_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第七条（节选）　市、县（市、区）人民政府民政部门编制养老服务设施布局规划时，应当按照集中和分散兼顾、独立和混合使用并重的原则，因地制宜布局居家社区养老服务设施，
遵照依据核对
-/
def check_ee41caa27c41_7 : Rule := ⟨"市、县（市、区）人民政府民政部门编制养老服务设施布局规划时，", .source, "按照", "集中和分散兼顾、独立和混合使用并重的原则", "因地制宜布局居家社区养老服务设施"⟩
theorem rule_ee41caa27c41_7 (e : Evidence) :
    review check_ee41caa27c41_7 e = .met ↔ fulfilled check_ee41caa27c41_7 e :=
  met_iff check_ee41caa27c41_7 e
example : tests check_ee41caa27c41_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第二十九条（节选）　城市排水设施发生故障或遇到险情需要断水抢修时，排水用户接到市政排水管理部门的通知后，应当采取措施，配合抢修。
明示途径核对
-/
def check_8307063fe04e_29 : Rule := ⟨"城市排水设施发生故障或遇到险情需要断水抢修时，排水用户接到市政排水管理部门的通知后，", .means, "采取", "措施", "配合抢修"⟩
theorem rule_8307063fe04e_29 (e : Evidence) :
    review check_8307063fe04e_29 e = .met ↔ fulfilled check_8307063fe04e_29 e :=
  met_iff check_8307063fe04e_29 e
example : tests check_8307063fe04e_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第十六条（节选）　市、县（市、区）人民政府应当通过政策引导、重点培育、项目资助、项目大赛、展示交流等方式，支持志愿服务组织、志愿服务团队，
明示途径核对
-/
def check_7f8e15064049_16 : Rule := ⟨"市、县（市、区）人民政府", .means, "通过", "政策引导、重点培育、项目资助、项目大赛、展示交流等方式", "支持志愿服务组织、志愿服务团队"⟩
theorem rule_7f8e15064049_16 (e : Evidence) :
    review check_7f8e15064049_16 e = .met ↔ fulfilled check_7f8e15064049_16 e :=
  met_iff check_7f8e15064049_16 e
example : tests check_7f8e15064049_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第十五条（节选）　在一般保护区内进行建设，建设项目的选址、布局和建（构）筑物、园林绿化的风格、造型、色调、规模等，应当与昆仑关的自然景观、历史文化风貌相协调。
协调关系核对
-/
def check_7ffb79c0b015_15 : Rule := ⟨"在一般保护区内进行建设，建设项目的选址、布局和建（构）筑物、园林绿化的风格、造型、色调、规模等，", .relation, "与", "昆仑关的自然景观、历史文化风貌", "相协调"⟩
theorem rule_7ffb79c0b015_15 (e : Evidence) :
    review check_7ffb79c0b015_15 e = .met ↔ fulfilled check_7ffb79c0b015_15 e :=
  met_iff check_7ffb79c0b015_15 e
example : tests check_7ffb79c0b015_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第十四条（节选）　市辖各县应当根据本县民族经济、文化发展的特点，至少办好一所自治区级的示范性民族中等职业学校。
遵照依据核对
-/
def check_e5cc2164df2d_14 : Rule := ⟨"市辖各县", .source, "根据", "本县民族经济、文化发展的特点", "至少办好一所自治区级的示范性民族中等职业学校"⟩
theorem rule_e5cc2164df2d_14 (e : Evidence) :
    review check_e5cc2164df2d_14 e = .met ↔ fulfilled check_e5cc2164df2d_14 e :=
  met_iff check_e5cc2164df2d_14 e
example : tests check_e5cc2164df2d_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当按照饮用水安全保障法律、法规，加强饮用水水源地保护和治理，
遵照依据核对
-/
def check_5c3f6b84805c_33 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "饮用水安全保障法律、法规", "加强饮用水水源地保护和治理"⟩
theorem rule_5c3f6b84805c_33 (e : Evidence) :
    review check_5c3f6b84805c_33 e = .met ↔ fulfilled check_5c3f6b84805c_33 e :=
  met_iff check_5c3f6b84805c_33 e
example : tests check_5c3f6b84805c_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第二十九条（节选）　居民家庭使用音响器材、各类乐器或进行娱乐等活动时，应当采取控制音量等措施，避免对周围居民造成环境噪声污染。
明示途径核对
-/
def check_19822b9404c3_29 : Rule := ⟨"居民家庭使用音响器材、各类乐器或进行娱乐等活动时，", .means, "采取", "控制音量等措施", "避免对周围居民造成环境噪声污染"⟩
theorem rule_19822b9404c3_29 (e : Evidence) :
    review check_19822b9404c3_29 e = .met ↔ fulfilled check_19822b9404c3_29 e :=
  met_iff check_19822b9404c3_29 e
example : tests check_19822b9404c3_29 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三十四条（节选）　发展改革、商务、市场监督管理等主管部门应当采取措施，推广使用菜篮子、布袋子，
明示途径核对
-/
def check_6a263c1c4962_34 : Rule := ⟨"发展改革、商务、市场监督管理等主管部门", .means, "采取", "措施", "推广使用菜篮子、布袋子"⟩
theorem rule_6a263c1c4962_34 (e : Evidence) :
    review check_6a263c1c4962_34 e = .met ↔ fulfilled check_6a263c1c4962_34 e :=
  met_iff check_6a263c1c4962_34 e
example : tests check_6a263c1c4962_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第二十三条（节选）　在保护范围内施工的，应当采取污染防治和水土保持措施，避免和减少对周边植被、水体、地形地貌等自然景观的影响。
明示途径核对
-/
def check_c5f3aacb4d97_23 : Rule := ⟨"在保护范围内施工的，", .means, "采取", "污染防治和水土保持措施", "避免和减少对周边植被、水体、地形地貌等自然景观的影响"⟩
theorem rule_c5f3aacb4d97_23 (e : Evidence) :
    review check_c5f3aacb4d97_23 e = .met ↔ fulfilled check_c5f3aacb4d97_23 e :=
  met_iff check_c5f3aacb4d97_23 e
example : tests check_c5f3aacb4d97_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第二十三条（节选）　市、县（区）水行政主管部门应当按照水功能区对水质的要求和水体的自然净化能力，核定饮用水水源准保护区内水域的纳污能力，
遵照依据核对
-/
def check_0c6ee43ad832_23 : Rule := ⟨"市、县（区）水行政主管部门", .source, "按照", "水功能区对水质的要求和水体的自然净化能力", "核定饮用水水源准保护区内水域的纳污能力"⟩
theorem rule_0c6ee43ad832_23 (e : Evidence) :
    review check_0c6ee43ad832_23 e = .met ↔ fulfilled check_0c6ee43ad832_23 e :=
  met_iff check_0c6ee43ad832_23 e
example : tests check_0c6ee43ad832_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第三十二条（节选）　使用横县茉莉花及其制品地理标志专用标志和农产品地理标志，应当采取产品质量安全追溯防伪验证、电子信息管理等措施，加强品牌信息保护。
明示途径核对
-/
def check_849bde8cc364_32 : Rule := ⟨"使用横县茉莉花及其制品地理标志专用标志和农产品地理标志，", .means, "采取", "产品质量安全追溯防伪验证、电子信息管理等措施", "加强品牌信息保护"⟩
theorem rule_849bde8cc364_32 (e : Evidence) :
    review check_849bde8cc364_32 e = .met ↔ fulfilled check_849bde8cc364_32 e :=
  met_iff check_849bde8cc364_32 e
example : tests check_849bde8cc364_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

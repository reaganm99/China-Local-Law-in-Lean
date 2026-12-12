import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第十九条（节选）　市、县（市）、区人民政府应当根据国土空间详细规划和中小学校、幼儿园布局专项规划，有计划地组织建设中小学校、幼儿园，
遵照依据核对
-/
def check_66a9bb86ca12_19 : Rule := ⟨"市、县（市）、区人民政府", .source, "根据", "国土空间详细规划和中小学校、幼儿园布局专项规划", "有计划地组织建设中小学校、幼儿园"⟩
theorem rule_66a9bb86ca12_19 (e : Evidence) :
    review check_66a9bb86ca12_19 e = .met ↔ fulfilled check_66a9bb86ca12_19 e :=
  met_iff check_66a9bb86ca12_19 e
example : tests check_66a9bb86ca12_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第七条（节选）　人大代表联络站应当按照规定标准建设，
遵照依据核对
-/
def check_b7bcab7ca50f_7 : Rule := ⟨"人大代表联络站", .source, "按照", "规定标准", "建设"⟩
theorem rule_b7bcab7ca50f_7 (e : Evidence) :
    review check_b7bcab7ca50f_7 e = .met ↔ fulfilled check_b7bcab7ca50f_7 e :=
  met_iff check_b7bcab7ca50f_7 e
example : tests check_b7bcab7ca50f_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第十一条（节选）　市、县（市）、区人大常委会和乡镇人大主席团、人大街道工委应当按照就地就近、方便履职的原则，将本辖区的各级人大代表全部编入人大代表联络站。
遵照依据核对
-/
def check_b7bcab7ca50f_11 : Rule := ⟨"市、县（市）、区人大常委会和乡镇人大主席团、人大街道工委", .source, "按照", "就地就近、方便履职的原则", "将本辖区的各级人大代表全部编入人大代表联络站"⟩
theorem rule_b7bcab7ca50f_11 (e : Evidence) :
    review check_b7bcab7ca50f_11 e = .met ↔ fulfilled check_b7bcab7ca50f_11 e :=
  met_iff check_b7bcab7ca50f_11 e
example : tests check_b7bcab7ca50f_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第十六条（节选）　种粮大户、家庭农场、农民专业合作社等新型农业经营主体以及涉农企业应当按照约定，负责经营农田范围内的机井沟渠管护工作。
遵照依据核对
-/
def check_436f31576348_16 : Rule := ⟨"种粮大户、家庭农场、农民专业合作社等新型农业经营主体以及涉农企业", .source, "按照", "约定", "负责经营农田范围内的机井沟渠管护工作"⟩
theorem rule_436f31576348_16 (e : Evidence) :
    review check_436f31576348_16 e = .met ↔ fulfilled check_436f31576348_16 e :=
  met_iff check_436f31576348_16 e
example : tests check_436f31576348_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第十五条（节选）　城市公共供水企业、其他供水设施管理单位应当根据城市供水需求和供水设施材质、使用情况，对无法满足供水需求和陈旧、破损的供水设施按照国家规定有关标准制定更新改造计划并限期组织实施。
遵照依据核对
-/
def check_ec39fe8976c3_15 : Rule := ⟨"城市公共供水企业、其他供水设施管理单位", .source, "根据", "城市供水需求和供水设施材质、使用情况", "对无法满足供水需求和陈旧、破损的供水设施按照国家规定有关标准制定更新改造计划并限期组织实施"⟩
theorem rule_ec39fe8976c3_15 (e : Evidence) :
    review check_ec39fe8976c3_15 e = .met ↔ fulfilled check_ec39fe8976c3_15 e :=
  met_iff check_ec39fe8976c3_15 e
example : tests check_ec39fe8976c3_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十八条（节选）　纪念馆、文化馆等公共文化机构和利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当根据各自业务范围，开展淮海战役非物质红色资源的整理、研究、学术交流和宣传、展示。
遵照依据核对
-/
def check_797cf8e6ff6f_18 : Rule := ⟨"纪念馆、文化馆等公共文化机构和利用财政性资金举办的文艺表演团体、演出场所经营单位等，", .source, "根据", "各自业务范围", "开展淮海战役非物质红色资源的整理、研究、学术交流和宣传、展示"⟩
theorem rule_797cf8e6ff6f_18 (e : Evidence) :
    review check_797cf8e6ff6f_18 e = .met ↔ fulfilled check_797cf8e6ff6f_18 e :=
  met_iff check_797cf8e6ff6f_18 e
example : tests check_797cf8e6ff6f_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十二条（节选）　市、县（市）、区人民政府及其有关部门应当结合地方产业发展特色，制定政策措施，
结合情形核对
-/
def check_a8758115b564_12 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", .circumstance, "结合", "地方产业发展特色", "制定政策措施"⟩
theorem rule_a8758115b564_12 (e : Evidence) :
    review check_a8758115b564_12 e = .met ↔ fulfilled check_a8758115b564_12 e :=
  met_iff check_a8758115b564_12 e
example : tests check_a8758115b564_12 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第十三条（节选）　各类医疗卫生设施的规划布局、建设规模、用地面积等，应当根据行政区划、城乡发展、人口居住状况等因素按照国家标准确定。
遵照依据核对
-/
def check_2313719bf8cc_13 : Rule := ⟨"各类医疗卫生设施的规划布局、建设规模、用地面积等，", .source, "根据", "行政区划、城乡发展、人口居住状况等因素按照国家标准", "确定"⟩
theorem rule_2313719bf8cc_13 (e : Evidence) :
    review check_2313719bf8cc_13 e = .met ↔ fulfilled check_2313719bf8cc_13 e :=
  met_iff check_2313719bf8cc_13 e
example : tests check_2313719bf8cc_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第十七条（节选）　直接涉及人民群众切身利益的地方性法规，应当通过举行座谈会、论证会、听证会等方式公开听取意见。
明示途径核对
-/
def check_c00845561029_17 : Rule := ⟨"直接涉及人民群众切身利益的地方性法规，", .means, "通过", "举行座谈会、论证会、听证会等方式", "公开听取意见"⟩
theorem rule_c00845561029_17 (e : Evidence) :
    review check_c00845561029_17 e = .met ↔ fulfilled check_c00845561029_17 e :=
  met_iff check_c00845561029_17 e
example : tests check_c00845561029_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二十六条（节选）　建设用地应当根据城乡规划确定的土地使用性质和建设用地的兼容性实施规划。
遵照依据核对
-/
def check_61601bbe5521_26 : Rule := ⟨"建设用地", .source, "根据", "城乡规划", "确定的土地使用性质和建设用地的兼容性实施规划"⟩
theorem rule_61601bbe5521_26 (e : Evidence) :
    review check_61601bbe5521_26 e = .met ↔ fulfilled check_61601bbe5521_26 e :=
  met_iff check_61601bbe5521_26 e
example : tests check_61601bbe5521_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第三十条（节选）　停水超过二十四小时的，城市公共供水企业应当采取应急供水措施，保证居民基本生活用水需求。
明示途径核对
-/
def check_9ce0e58db64b_30 : Rule := ⟨"停水超过二十四小时的，城市公共供水企业", .means, "采取", "应急供水措施", "保证居民基本生活用水需求"⟩
theorem rule_9ce0e58db64b_30 (e : Evidence) :
    review check_9ce0e58db64b_30 e = .met ↔ fulfilled check_9ce0e58db64b_30 e :=
  met_iff check_9ce0e58db64b_30 e
example : tests check_9ce0e58db64b_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第十七条（节选）　犬吠影响他人休息时，养犬人应当采取有效措施予以制止。
明示途径核对
-/
def check_09c82f26625d_17 : Rule := ⟨"犬吠影响他人休息时，养犬人", .means, "采取", "有效措施", "予以制止"⟩
theorem rule_09c82f26625d_17 (e : Evidence) :
    review check_09c82f26625d_17 e = .met ↔ fulfilled check_09c82f26625d_17 e :=
  met_iff check_09c82f26625d_17 e
example : tests check_09c82f26625d_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第十一条（节选）　编制城市更新专项规划应当与控制性详细规划相衔接。
衔接关系核对
-/
def check_acfc08276f16_11 : Rule := ⟨"编制城市更新专项规划", .relation, "与", "控制性详细规划", "相衔接"⟩
theorem rule_acfc08276f16_11 (e : Evidence) :
    review check_acfc08276f16_11 e = .met ↔ fulfilled check_acfc08276f16_11 e :=
  met_iff check_acfc08276f16_11 e
example : tests check_acfc08276f16_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二十一条（节选）　已建成又不能在当地人民政府规定的期限内达到治理要求的项目，应当按照当地人民政府的统一规划，限期搬迁。
遵照依据核对
-/
def check_9879d3c21ec6_21 : Rule := ⟨"已建成又不能在当地人民政府规定的期限内达到治理要求的项目，", .source, "按照", "当地人民政府的统一规划", "限期搬迁"⟩
theorem rule_9879d3c21ec6_21 (e : Evidence) :
    review check_9879d3c21ec6_21 e = .met ↔ fulfilled check_9879d3c21ec6_21 e :=
  met_iff check_9879d3c21ec6_21 e
example : tests check_9879d3c21ec6_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十四条（节选）　露天开采、加工矿产资源，应当采取喷淋、集中开采、运输道路硬化绿化等措施防止扬尘污染。
明示途径核对
-/
def check_9879d3c21ec6_44 : Rule := ⟨"露天开采、加工矿产资源，", .means, "采取", "喷淋、集中开采、运输道路硬化绿化等措施", "防止扬尘污染"⟩
theorem rule_9879d3c21ec6_44 (e : Evidence) :
    review check_9879d3c21ec6_44 e = .met ↔ fulfilled check_9879d3c21ec6_44 e :=
  met_iff check_9879d3c21ec6_44 e
example : tests check_9879d3c21ec6_44 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第三十四条（节选）　建筑市场信用信息应当按照规定用于市场准入、资质资格管理、招标投标、保证金缴纳、创优评先等差别化管理。
遵照依据核对
-/
def check_3cff60a6dfe5_34 : Rule := ⟨"建筑市场信用信息", .source, "按照", "规定用于市场准入、资质资格", "管理、招标投标、保证金缴纳、创优评先等差别化管理"⟩
theorem rule_3cff60a6dfe5_34 (e : Evidence) :
    review check_3cff60a6dfe5_34 e = .met ↔ fulfilled check_3cff60a6dfe5_34 e :=
  met_iff check_3cff60a6dfe5_34 e
example : tests check_3cff60a6dfe5_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第九条（节选）　房屋居住权人、承租人、借用人等房屋实际使用人以及房屋代管人应当按照法律、法规的规定以及合同约定使用房屋，
遵照依据核对
-/
def check_46296775661d_9 : Rule := ⟨"房屋居住权人、承租人、借用人等房屋实际使用人以及房屋代管人", .source, "按照", "法律、法规的规定以及合同约定", "使用房屋"⟩
theorem rule_46296775661d_9 (e : Evidence) :
    review check_46296775661d_9 e = .met ↔ fulfilled check_46296775661d_9 e :=
  met_iff check_46296775661d_9 e
example : tests check_46296775661d_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第五条（节选）　市、县（市、区）人民政府有关部门和单位应当按照职责和任务分工，切实履职尽责，
遵照依据核对
-/
def check_e743afd45c70_5 : Rule := ⟨"市、县（市、区）人民政府有关部门和单位", .source, "按照", "职责和任务分工", "切实履职尽责"⟩
theorem rule_e743afd45c70_5 (e : Evidence) :
    review check_e743afd45c70_5 e = .met ↔ fulfilled check_e743afd45c70_5 e :=
  met_iff check_e743afd45c70_5 e
example : tests check_e743afd45c70_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第十八条（节选）　机动车维修应当按照合同约定进行，
遵照依据核对
-/
def check_cb80a7714523_18 : Rule := ⟨"机动车维修", .source, "按照", "合同约定", "进行"⟩
theorem rule_cb80a7714523_18 (e : Evidence) :
    review check_cb80a7714523_18 e = .met ↔ fulfilled check_cb80a7714523_18 e :=
  met_iff check_cb80a7714523_18 e
example : tests check_cb80a7714523_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第十一条（节选）　市、县（市）、区人民政府应当根据公共消防安全需要，合理规划建设消防站。
遵照依据核对
-/
def check_7c90de807578_11 : Rule := ⟨"市、县（市）、区人民政府", .source, "根据", "公共消防安全需要", "合理规划建设消防站"⟩
theorem rule_7c90de807578_11 (e : Evidence) :
    review check_7c90de807578_11 e = .met ↔ fulfilled check_7c90de807578_11 e :=
  met_iff check_7c90de807578_11 e
example : tests check_7c90de807578_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第四条（节选）　生态林的规划、建设、保护和管理应当与城市总体规划和土地利用总体规划相协调，
协调关系核对
-/
def check_ffd240a1b87f_4 : Rule := ⟨"生态林的规划、建设、保护和管理", .relation, "与", "城市总体规划和土地利用总体规划", "相协调"⟩
theorem rule_ffd240a1b87f_4 (e : Evidence) :
    review check_ffd240a1b87f_4 e = .met ↔ fulfilled check_ffd240a1b87f_4 e :=
  met_iff check_ffd240a1b87f_4 e
example : tests check_ffd240a1b87f_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第十三条（节选）　通过租赁、入股等方式取得农村土地承包经营权营造生态林的，应当按照平等、自愿、协商、有偿的原则，征得承包方同意，
遵照依据核对
-/
def check_ffd240a1b87f_13 : Rule := ⟨"通过租赁、入股等方式取得农村土地承包经营权营造生态林的，", .source, "按照", "平等、自愿、协商、有偿的原则", "征得承包方同意"⟩
theorem rule_ffd240a1b87f_13 (e : Evidence) :
    review check_ffd240a1b87f_13 e = .met ↔ fulfilled check_ffd240a1b87f_13 e :=
  met_iff check_ffd240a1b87f_13 e
example : tests check_ffd240a1b87f_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第十六条（节选）　乡（镇）人民政府、村民委员会应当根据当地经济与社会发展的需要，围绕科学生产、文明生活，
遵照依据核对
-/
def check_0ed205d25778_16 : Rule := ⟨"乡（镇）人民政府、村民委员会", .source, "根据", "当地经济与社会发展的需要", "围绕科学生产、文明生活"⟩
theorem rule_0ed205d25778_16 (e : Evidence) :
    review check_0ed205d25778_16 e = .met ↔ fulfilled check_0ed205d25778_16 e :=
  met_iff check_0ed205d25778_16 e
example : tests check_0ed205d25778_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第十七条（节选）　城市街道办事处、居民委员会应当根据城市居民的特点，宣传科学文明的生活方式，
遵照依据核对
-/
def check_0ed205d25778_17 : Rule := ⟨"城市街道办事处、居民委员会", .source, "根据", "城市居民的特点", "宣传科学文明的生活方式"⟩
theorem rule_0ed205d25778_17 (e : Evidence) :
    review check_0ed205d25778_17 e = .met ↔ fulfilled check_0ed205d25778_17 e :=
  met_iff check_0ed205d25778_17 e
example : tests check_0ed205d25778_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二十一条（节选）　公园、动物园、旅游景点、影剧院、体育场馆、商场、车站、机场等公共场所的经营管理单位，应当根据各自特点，面向公众开展科普宣传。
遵照依据核对
-/
def check_0ed205d25778_21 : Rule := ⟨"公园、动物园、旅游景点、影剧院、体育场馆、商场、车站、机场等公共场所的经营管理单位，", .source, "根据", "各自特点", "面向公众开展科普宣传"⟩
theorem rule_0ed205d25778_21 (e : Evidence) :
    review check_0ed205d25778_21 e = .met ↔ fulfilled check_0ed205d25778_21 e :=
  met_iff check_0ed205d25778_21 e
example : tests check_0ed205d25778_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

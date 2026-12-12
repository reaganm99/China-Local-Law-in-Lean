import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第七条（节选）　制定地方性法规应当根据本市的具体情况和实际需要，突出地方特色。
遵照依据核对
-/
def check_64a97f9c26ef_7 : Rule := ⟨"制定地方性法规", .source, "根据", "本市的具体情况和实际需要", "突出地方特色"⟩
theorem rule_64a97f9c26ef_7 (e : Evidence) :
    review check_64a97f9c26ef_7 e = .met ↔ fulfilled check_64a97f9c26ef_7 e :=
  met_iff check_64a97f9c26ef_7 e
example : tests check_64a97f9c26ef_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第五十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规，应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_64a97f9c26ef_55 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_64a97f9c26ef_55 (e : Evidence) :
    review check_64a97f9c26ef_55 e = .met ↔ fulfilled check_64a97f9c26ef_55 e :=
  met_iff check_64a97f9c26ef_55 e
example : tests check_64a97f9c26ef_55 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第十条（节选）　电视、广播、网络、报刊等媒体应当通过新闻报道、公益广告、文字、图片、视频等形式，开展全民义务植树方面的法律法规和政策宣传教育工作。
明示途径核对
-/
def check_6ff530eceab7_10 : Rule := ⟨"电视、广播、网络、报刊等媒体", .means, "通过", "新闻报道、公益广告、文字、图片、视频等形式", "开展全民义务植树方面的法律法规和政策宣传教育工作"⟩
theorem rule_6ff530eceab7_10 (e : Evidence) :
    review check_6ff530eceab7_10 e = .met ↔ fulfilled check_6ff530eceab7_10 e :=
  met_iff check_6ff530eceab7_10 e
example : tests check_6ff530eceab7_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第十二条（节选）　管廊检修口、出入口等地上附属设施应当与周边城市风貌相协调。
协调关系核对
-/
def check_b49acdd4bc7e_12 : Rule := ⟨"管廊检修口、出入口等地上附属设施", .relation, "与", "周边城市风貌", "相协调"⟩
theorem rule_b49acdd4bc7e_12 (e : Evidence) :
    review check_b49acdd4bc7e_12 e = .met ↔ fulfilled check_b49acdd4bc7e_12 e :=
  met_iff check_b49acdd4bc7e_12 e
example : tests check_b49acdd4bc7e_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第十六条（节选）　城市管线规划应当与管廊专项规划相衔接。
衔接关系核对
-/
def check_b49acdd4bc7e_16 : Rule := ⟨"城市管线规划", .relation, "与", "管廊专项规划", "相衔接"⟩
theorem rule_b49acdd4bc7e_16 (e : Evidence) :
    review check_b49acdd4bc7e_16 e = .met ↔ fulfilled check_b49acdd4bc7e_16 e :=
  met_iff check_b49acdd4bc7e_16 e
example : tests check_b49acdd4bc7e_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第三十二条（节选）　产生城市生活垃圾、餐厨垃圾的单位和个人，应当按照县（区）人民政府规定的收费标准和有关规定缴纳城市生活垃圾、餐厨垃圾处理费。
遵照依据核对
-/
def check_acc75c4018f7_32 : Rule := ⟨"产生城市生活垃圾、餐厨垃圾的单位和个人，", .source, "按照", "县（区）人民政府规定的收费标准和有关规定", "缴纳城市生活垃圾、餐厨垃圾处理费"⟩
theorem rule_acc75c4018f7_32 (e : Evidence) :
    review check_acc75c4018f7_32 e = .met ↔ fulfilled check_acc75c4018f7_32 e :=
  met_iff check_acc75c4018f7_32 e
example : tests check_acc75c4018f7_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第四十七条（节选）　市、县（区）人民政府应当根据城市人口数量、管辖区域面积、执法任务等因素，合理配置城市管理执法人员。
遵照依据核对
-/
def check_acc75c4018f7_47 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "城市人口数量、管辖区域面积、执法任务等因素", "合理配置城市管理执法人员"⟩
theorem rule_acc75c4018f7_47 (e : Evidence) :
    review check_acc75c4018f7_47 e = .met ↔ fulfilled check_acc75c4018f7_47 e :=
  met_iff check_acc75c4018f7_47 e
example : tests check_acc75c4018f7_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十九条（节选）　标志牌应当与所保护河湟文化事项的风貌、特色、环境等相协调。
协调关系核对
-/
def check_1d37096abfea_19 : Rule := ⟨"标志牌", .relation, "与", "所保护河湟文化事项的风貌、特色、环境等", "相协调"⟩
theorem rule_1d37096abfea_19 (e : Evidence) :
    review check_1d37096abfea_19 e = .met ↔ fulfilled check_1d37096abfea_19 e :=
  met_iff check_1d37096abfea_19 e
example : tests check_1d37096abfea_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第七条（节选）　文体旅游广电部门应当采用通俗易懂、喜闻乐见的形式，深入基层宣传婚事新办、丧事简办、喜事俭办、孝亲敬老、节庆勤俭等社会文明新风尚；
明示途径核对
-/
def check_80f7b6d93112_7 : Rule := ⟨"文体旅游广电部门", .means, "采用", "通俗易懂、喜闻乐见的形式", "深入基层宣传婚事新办、丧事简办、喜事俭办、孝亲敬老、节庆勤俭等社会文明新风尚"⟩
theorem rule_80f7b6d93112_7 (e : Evidence) :
    review check_80f7b6d93112_7 e = .met ↔ fulfilled check_80f7b6d93112_7 e :=
  met_iff check_80f7b6d93112_7 e
example : tests check_80f7b6d93112_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第十条（节选）　广播、电视、报刊、网络、新型媒体等应当通过新闻报道、公益广告等形式开展移风易俗的法律法规和政策宣传教育工作，
明示途径核对
-/
def check_80f7b6d93112_10 : Rule := ⟨"广播、电视、报刊、网络、新型媒体等", .means, "通过", "新闻报道、公益广告等形式", "开展移风易俗的法律法规和政策宣传教育工作"⟩
theorem rule_80f7b6d93112_10 (e : Evidence) :
    review check_80f7b6d93112_10 e = .met ↔ fulfilled check_80f7b6d93112_10 e :=
  met_iff check_80f7b6d93112_10 e
example : tests check_80f7b6d93112_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十一条（节选）　绿色宜居城市建设相关指标应当按照国家标准制定，
遵照依据核对
-/
def check_bb8826a2bb84_11 : Rule := ⟨"绿色宜居城市建设相关指标", .source, "按照", "国家标准", "制定"⟩
theorem rule_bb8826a2bb84_11 (e : Evidence) :
    review check_bb8826a2bb84_11 e = .met ↔ fulfilled check_bb8826a2bb84_11 e :=
  met_iff check_bb8826a2bb84_11 e
example : tests check_bb8826a2bb84_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十二条（节选）　市、区人民政府应当根据当地资源环境承载力调整优化经济结构，改造升级传统产业，
遵照依据核对
-/
def check_bb8826a2bb84_12 : Rule := ⟨"市、区人民政府", .source, "根据", "当地资源环境承载力调整优化经济结构", "改造升级传统产业"⟩
theorem rule_bb8826a2bb84_12 (e : Evidence) :
    review check_bb8826a2bb84_12 e = .met ↔ fulfilled check_bb8826a2bb84_12 e :=
  met_iff check_bb8826a2bb84_12 e
example : tests check_bb8826a2bb84_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十八条（节选）　市、区人民政府应当根据城市人口数量、人口密集度等实际合理规划建设幼儿园、中小学校、公共图书馆、文化馆、博物馆、科技馆、体育场馆、医疗、养老等公共服务设施。
遵照依据核对
-/
def check_bb8826a2bb84_18 : Rule := ⟨"市、区人民政府", .source, "根据", "城市人口数量、人口密集度等实际合理规划", "建设幼儿园、中小学校、公共图书馆、文化馆、博物馆、科技馆、体育场馆、医疗、养老等公共服务设施"⟩
theorem rule_bb8826a2bb84_18 (e : Evidence) :
    review check_bb8826a2bb84_18 e = .met ↔ fulfilled check_bb8826a2bb84_18 e :=
  met_iff check_bb8826a2bb84_18 e
example : tests check_bb8826a2bb84_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第二十四条（节选）　收集、贮存、运输、利用、处置垃圾的单位和个人，应当采取有效措施防止扬散、流失和渗漏，
明示途径核对
-/
def check_8935f8495fab_24 : Rule := ⟨"收集、贮存、运输、利用、处置垃圾的单位和个人，", .means, "采取", "有效措施", "防止扬散、流失和渗漏"⟩
theorem rule_8935f8495fab_24 (e : Evidence) :
    review check_8935f8495fab_24 e = .met ↔ fulfilled check_8935f8495fab_24 e :=
  met_iff check_8935f8495fab_24 e
example : tests check_8935f8495fab_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第八条（节选）　市、县（区）人民政府农业农村主管部门应当采取措施，收集民间古老地方农作物种质资源品种，
明示途径核对
-/
def check_edde271e7cee_8 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", .means, "采取", "措施", "收集民间古老地方农作物种质资源品种"⟩
theorem rule_edde271e7cee_8 (e : Evidence) :
    review check_edde271e7cee_8 e = .met ↔ fulfilled check_edde271e7cee_8 e :=
  met_iff check_edde271e7cee_8 e
example : tests check_edde271e7cee_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

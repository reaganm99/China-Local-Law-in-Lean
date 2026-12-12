import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第七条（节选）　市、区（县）人民政府和相关部门应当通过多种形式，开展依法养犬、文明养犬、狂犬病防治等方面的宣传教育。
明示途径核对
-/
def check_057c25c95265_7 : Rule := ⟨"市、区（县）人民政府和相关部门", .means, "通过", "多种形式", "开展依法养犬、文明养犬、狂犬病防治等方面的宣传教育"⟩
theorem rule_057c25c95265_7 (e : Evidence) :
    review check_057c25c95265_7 e = .met ↔ fulfilled check_057c25c95265_7 e :=
  met_iff check_057c25c95265_7 e
example : tests check_057c25c95265_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第六十二条（节选）　市人民代表大会各专门委员会和常务委员会各工作机构，应当根据各自的职责范围，适时对有关地方性法规进行清理，
遵照依据核对
-/
def check_0e16491dc8bb_62 : Rule := ⟨"市人民代表大会各专门委员会和常务委员会各工作机构，", .source, "根据", "各自的职责范围", "适时对有关地方性法规进行清理"⟩
theorem rule_0e16491dc8bb_62 (e : Evidence) :
    review check_0e16491dc8bb_62 e = .met ↔ fulfilled check_0e16491dc8bb_62 e :=
  met_iff check_0e16491dc8bb_62 e
example : tests check_0e16491dc8bb_62 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第二十条（节选）　历史建筑的保护性利用应当与其历史价值、原有功能、内部结构相适应，
适应关系核对
-/
def check_982e49a788dd_20 : Rule := ⟨"历史建筑的保护性利用", .relation, "与", "其历史价值、原有功能、内部结构", "相适应"⟩
theorem rule_982e49a788dd_20 (e : Evidence) :
    review check_982e49a788dd_20 e = .met ↔ fulfilled check_982e49a788dd_20 e :=
  met_iff check_982e49a788dd_20 e
example : tests check_982e49a788dd_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第十三条（节选）　市、区（县）人民政府应当按照人均用地不少于0.1平方米的标准分区分级规划设置社区居家养老服务设施。
遵照依据核对
-/
def check_794d13e6434f_13 : Rule := ⟨"市、区（县）人民政府", .source, "按照", "人均用地不少于0.1平方米的标准分区分级规划", "设置社区居家养老服务设施"⟩
theorem rule_794d13e6434f_13 (e : Evidence) :
    review check_794d13e6434f_13 e = .met ↔ fulfilled check_794d13e6434f_13 e :=
  met_iff check_794d13e6434f_13 e
example : tests check_794d13e6434f_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第十条（节选）　经批准在湿地公园内从事建设活动的单位和个人，应当采取有效措施，保护湿地资源和自然生态环境。
明示途径核对
-/
def check_593cb5228a2f_10 : Rule := ⟨"经批准在湿地公园内从事建设活动的单位和个人，", .means, "采取", "有效措施", "保护湿地资源和自然生态环境"⟩
theorem rule_593cb5228a2f_10 (e : Evidence) :
    review check_593cb5228a2f_10 e = .met ↔ fulfilled check_593cb5228a2f_10 e :=
  met_iff check_593cb5228a2f_10 e
example : tests check_593cb5228a2f_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

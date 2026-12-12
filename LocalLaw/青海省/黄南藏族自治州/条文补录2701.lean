import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第十六条（节选）　立法建议应当采用书面形式，主要内容包括项目的名称，
明示途径核对
-/
def check_79f67560119f_16 : Rule := ⟨"立法建议", .means, "采用", "书面形式", "主要内容包括项目的名称"⟩
theorem rule_79f67560119f_16 (e : Evidence) :
    review check_79f67560119f_16 e = .met ↔ fulfilled check_79f67560119f_16 e :=
  met_iff check_79f67560119f_16 e
example : tests check_79f67560119f_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第六十一条（节选）　对自治条例、单行条例、地方性法规，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_79f67560119f_61 : Rule := ⟨"对自治条例、单行条例、地方性法规，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_79f67560119f_61 (e : Evidence) :
    review check_79f67560119f_61 e = .met ↔ fulfilled check_79f67560119f_61 e :=
  met_iff check_79f67560119f_61 e
example : tests check_79f67560119f_61 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十三条（节选）　州、县（市）人民政府应当按照城乡社区规模、人口密度、服务半径、服务结构、居民结构和辖区单位数量等因素合理配置社区工作者数量，建立健全社区工作者岗位开发、统一管理、薪酬待遇、培训培养、考核评价、晋升辞退等制度，
遵照依据核对
-/
def check_d296dc6e4d52_43 : Rule := ⟨"州、县（市）人民政府", .source, "按照", "城乡社区规模、人口密度、服务半径、服务结构、居民结构和辖区单位数量等因素合理配置社区工作者数量", "建立健全社区工作者岗位开发、统一管理、薪酬待遇、培训培养、考核评价、晋升辞退等制度"⟩
theorem rule_d296dc6e4d52_43 (e : Evidence) :
    review check_d296dc6e4d52_43 e = .met ↔ fulfilled check_d296dc6e4d52_43 e :=
  met_iff check_d296dc6e4d52_43 e
example : tests check_d296dc6e4d52_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

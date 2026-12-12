import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第二十八条（节选）　市、县（市）区人民政府应当按照有关规定为退休人才服务经济社会发展提供支持和便利，
遵照依据核对
-/
def check_cb17a89e187d_28 : Rule := ⟨"市、县（市）区人民政府", .source, "按照", "有关规定为退休人才服务经济社会发展", "提供支持和便利"⟩
theorem rule_cb17a89e187d_28 (e : Evidence) :
    review check_cb17a89e187d_28 e = .met ↔ fulfilled check_cb17a89e187d_28 e :=
  met_iff check_cb17a89e187d_28 e
example : tests check_cb17a89e187d_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第十四条（节选）　年度立法计划应当与立法规划相衔接。
衔接关系核对
-/
def check_0bcc604ae9f4_14 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_0bcc604ae9f4_14 (e : Evidence) :
    review check_0bcc604ae9f4_14 e = .met ↔ fulfilled check_0bcc604ae9f4_14 e :=
  met_iff check_0bcc604ae9f4_14 e
example : tests check_0bcc604ae9f4_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第二十条（节选）　市、县（市）区人民政府应当采取投资建设、财政补贴、购买服务等方式，健全居家社区养老服务网络，
明示途径核对
-/
def check_55da72512b7b_20 : Rule := ⟨"市、县（市）区人民政府", .means, "采取", "投资建设、财政补贴、购买服务等方式", "健全居家社区养老服务网络"⟩
theorem rule_55da72512b7b_20 (e : Evidence) :
    review check_55da72512b7b_20 e = .met ↔ fulfilled check_55da72512b7b_20 e :=
  met_iff check_55da72512b7b_20 e
example : tests check_55da72512b7b_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第三十二条（节选）　生产、使用和储存挥发性有机溶剂的企业在计划维修、检修过程中，应当按照生态环境主管部门的规定，对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制。
遵照依据核对
-/
def check_326ad5b7b7fa_32 : Rule := ⟨"生产、使用和储存挥发性有机溶剂的企业在计划维修、检修过程中，", .source, "按照", "生态环境主管部门的规定", "对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制"⟩
theorem rule_326ad5b7b7fa_32 (e : Evidence) :
    review check_326ad5b7b7fa_32 e = .met ↔ fulfilled check_326ad5b7b7fa_32 e :=
  met_iff check_326ad5b7b7fa_32 e
example : tests check_326ad5b7b7fa_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十二条（节选）　市、县（市）区人民政府和有关部门应当采取多种方式宣传营口有礼主题活动，
明示途径核对
-/
def check_1af973c245bb_22 : Rule := ⟨"市、县（市）区人民政府和有关部门", .means, "采取", "多种方式", "宣传营口有礼主题活动"⟩
theorem rule_1af973c245bb_22 (e : Evidence) :
    review check_1af973c245bb_22 e = .met ↔ fulfilled check_1af973c245bb_22 e :=
  met_iff check_1af973c245bb_22 e
example : tests check_1af973c245bb_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第十条（节选）　非物质文化遗产代表性项目的推荐、评审以及保护单位和代表性传承人的条件、认定及评估等，依照《中华人民共和国非物质文化遗产法》《辽宁省非物质文化遗产条例》等法律、法规执行，市人民政府应当根据实际需要制定相关管理办法。
遵照依据核对
-/
def check_343f08b9059a_10 : Rule := ⟨"非物质文化遗产代表性项目的推荐、评审以及保护单位和代表性传承人的条件、认定及评估等，依照《中华人民共和国非物质文化遗产法》《辽宁省非物质文化遗产条例》等法律、法规执行，市人民政府", .source, "根据", "实际需要", "制定相关管理办法"⟩
theorem rule_343f08b9059a_10 (e : Evidence) :
    review check_343f08b9059a_10 e = .met ↔ fulfilled check_343f08b9059a_10 e :=
  met_iff check_343f08b9059a_10 e
example : tests check_343f08b9059a_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

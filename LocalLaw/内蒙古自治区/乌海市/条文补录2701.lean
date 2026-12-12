import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第八条（节选）　市人民政府自然资源主管部门应当通过弹性年期出让、租赁、先租赁后转让等多种供地方式，保障可降解材料企业用地。
明示途径核对
-/
def check_e23b1d2ad508_8 : Rule := ⟨"市人民政府自然资源主管部门", .means, "通过", "弹性年期出让、租赁、先租赁后转让等多种供地方式", "保障可降解材料企业用地"⟩
theorem rule_e23b1d2ad508_8 (e : Evidence) :
    review check_e23b1d2ad508_8 e = .met ↔ fulfilled check_e23b1d2ad508_8 e :=
  met_iff check_e23b1d2ad508_8 e
example : tests check_e23b1d2ad508_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第九条（节选）　市、区人民政府及其相关部门应当通过多种形式开展依法养犬、文明养犬宣传教育活动。
明示途径核对
-/
def check_5e5821c84c33_9 : Rule := ⟨"市、区人民政府及其相关部门", .means, "通过", "多种形式", "开展依法养犬、文明养犬宣传教育活动"⟩
theorem rule_5e5821c84c33_9 (e : Evidence) :
    review check_5e5821c84c33_9 e = .met ↔ fulfilled check_5e5821c84c33_9 e :=
  met_iff check_5e5821c84c33_9 e
example : tests check_5e5821c84c33_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第二十二条（节选）　饮用水水源保护区应当按照规范要求设置地理界标、警示标志和宣传牌等标识，
遵照依据核对
-/
def check_219fd1f3191a_22 : Rule := ⟨"饮用水水源保护区", .source, "按照", "规范要求", "设置地理界标、警示标志和宣传牌等标识"⟩
theorem rule_219fd1f3191a_22 (e : Evidence) :
    review check_219fd1f3191a_22 e = .met ↔ fulfilled check_219fd1f3191a_22 e :=
  met_iff check_219fd1f3191a_22 e
example : tests check_219fd1f3191a_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第七条（节选）　土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，应当采取有效措施，防止、减少工业用地土壤污染，
明示途径核对
-/
def check_f521d3dd0251_7 : Rule := ⟨"土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，", .means, "采取", "有效措施", "防止、减少工业用地土壤污染"⟩
theorem rule_f521d3dd0251_7 (e : Evidence) :
    review check_f521d3dd0251_7 e = .met ↔ fulfilled check_f521d3dd0251_7 e :=
  met_iff check_f521d3dd0251_7 e
example : tests check_f521d3dd0251_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第十二条（节选）　海勃湾区人民政府编制本地区经济社会发展规划、制定产业政策、布局产业项目，应当与海勃湾生态涵养区保护规划和建设控制规划相衔接，
衔接关系核对
-/
def check_c28a15f0abe8_12 : Rule := ⟨"海勃湾区人民政府编制本地区经济社会发展规划、制定产业政策、布局产业项目，", .relation, "与", "海勃湾生态涵养区保护规划和建设控制规划", "相衔接"⟩
theorem rule_c28a15f0abe8_12 (e : Evidence) :
    review check_c28a15f0abe8_12 e = .met ↔ fulfilled check_c28a15f0abe8_12 e :=
  met_iff check_c28a15f0abe8_12 e
example : tests check_c28a15f0abe8_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第十五条（节选）　建设垃圾转运站、污水处理厂以及道路、供电、供气等基础设施，应当立足于科学保护水资源和生态环境，符合国土空间规划要求。
结合情形核对
-/
def check_c28a15f0abe8_15 : Rule := ⟨"建设垃圾转运站、污水处理厂以及道路、供电、供气等基础设施，", .circumstance, "立足", "于科学保护水资源和生态环境", "符合国土空间规划要求"⟩
theorem rule_c28a15f0abe8_15 (e : Evidence) :
    review check_c28a15f0abe8_15 e = .met ↔ fulfilled check_c28a15f0abe8_15 e :=
  met_iff check_c28a15f0abe8_15 e
example : tests check_c28a15f0abe8_15 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

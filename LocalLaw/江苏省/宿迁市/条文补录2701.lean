import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第十七条（节选）　市人力资源和社会保障部门应当根据国家和省相关规定和标准制定实施细则，
遵照依据核对
-/
def check_9dd47e6b6c41_17 : Rule := ⟨"市人力资源和社会保障部门", .source, "根据", "国家和省相关规定和标准", "制定实施细则"⟩
theorem rule_9dd47e6b6c41_17 (e : Evidence) :
    review check_9dd47e6b6c41_17 e = .met ↔ fulfilled check_9dd47e6b6c41_17 e :=
  met_iff check_9dd47e6b6c41_17 e
example : tests check_9dd47e6b6c41_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第十四条（节选）　企业完成信用修复后，行政检查主体应当根据信用修复情况调整对其监管检查的频次。
遵照依据核对
-/
def check_a7fbb1ecba24_14 : Rule := ⟨"企业完成信用修复后，行政检查主体", .source, "根据", "信用修复情况", "调整对其监管检查的频次"⟩
theorem rule_a7fbb1ecba24_14 (e : Evidence) :
    review check_a7fbb1ecba24_14 e = .met ↔ fulfilled check_a7fbb1ecba24_14 e :=
  met_iff check_a7fbb1ecba24_14 e
example : tests check_a7fbb1ecba24_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第三十八条（节选）　农村客运站（点）应当根据农村居民出行需要，科学规划、合理布设，
遵照依据核对
-/
def check_0bdce701464a_38 : Rule := ⟨"农村客运站（点）", .source, "根据", "农村居民出行需要", "科学规划、合理布设"⟩
theorem rule_0bdce701464a_38 (e : Evidence) :
    review check_0bdce701464a_38 e = .met ↔ fulfilled check_0bdce701464a_38 e :=
  met_iff check_0bdce701464a_38 e
example : tests check_0bdce701464a_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文节选
第七条（节选）　依附于城市快速路的各种管线、杆线等设施的建设计划，应当与城市快速路专项发展规划相协调。
协调关系核对
-/
def check_e901fc46b3d8_7 : Rule := ⟨"依附于城市快速路的各种管线、杆线等设施的建设计划，", .relation, "与", "城市快速路专项发展规划", "相协调"⟩
theorem rule_e901fc46b3d8_7 (e : Evidence) :
    review check_e901fc46b3d8_7 e = .met ↔ fulfilled check_e901fc46b3d8_7 e :=
  met_iff check_e901fc46b3d8_7 e
example : tests check_e901fc46b3d8_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第十一条（节选）　管线综合规划、专项规划应当与地下空间、道路交通、人防建设、园林绿化、生态空间保护区域等专项规划相衔接，
衔接关系核对
-/
def check_2321b96cf4fd_11 : Rule := ⟨"管线综合规划、专项规划", .relation, "与", "地下空间、道路交通、人防建设、园林绿化、生态空间保护区域等专项规划", "相衔接"⟩
theorem rule_2321b96cf4fd_11 (e : Evidence) :
    review check_2321b96cf4fd_11 e = .met ↔ fulfilled check_2321b96cf4fd_11 e :=
  met_iff check_2321b96cf4fd_11 e
example : tests check_2321b96cf4fd_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第十四条（节选）　城市新区应当根据功能需求，同步规划综合管廊。
遵照依据核对
-/
def check_2321b96cf4fd_14 : Rule := ⟨"城市新区", .source, "根据", "功能需求", "同步规划综合管廊"⟩
theorem rule_2321b96cf4fd_14 (e : Evidence) :
    review check_2321b96cf4fd_14 e = .met ↔ fulfilled check_2321b96cf4fd_14 e :=
  met_iff check_2321b96cf4fd_14 e
example : tests check_2321b96cf4fd_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第二十四条（节选）　在政府投资建设的公共建（构）筑物、公共设施、公共场地（所）上申请设置商业性户外广告设施的，应当通过招标、拍卖等方式确定户外广告设施设置者，
明示途径核对
-/
def check_7efeecd3398a_24 : Rule := ⟨"在政府投资建设的公共建（构）筑物、公共设施、公共场地（所）上申请设置商业性户外广告设施的，", .means, "通过", "招标、拍卖等方式", "确定户外广告设施设置者"⟩
theorem rule_7efeecd3398a_24 (e : Evidence) :
    review check_7efeecd3398a_24 e = .met ↔ fulfilled check_7efeecd3398a_24 e :=
  met_iff check_7efeecd3398a_24 e
example : tests check_7efeecd3398a_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第十二条（节选）　编制旅游发展规划应当与土地利用总体规划、城乡规划、交通规划、生态红线区域保护规划、环境保护规划、防洪规划以及风景名胜区、自然保护区、文物保护区、饮用水源地、森林公园、湿地、河道岸线等保护和利用规划相衔接，
衔接关系核对
-/
def check_7bd1d74e24e6_12 : Rule := ⟨"编制旅游发展规划", .relation, "与", "土地利用总体规划、城乡规划、交通规划、生态红线区域保护规划、环境保护规划、防洪规划以及风景名胜区、自然保护区、文物保护区、饮用水源地、森林公园、湿地、河道岸线等保护和利用规划", "相衔接"⟩
theorem rule_7bd1d74e24e6_12 (e : Evidence) :
    review check_7bd1d74e24e6_12 e = .met ↔ fulfilled check_7bd1d74e24e6_12 e :=
  met_iff check_7bd1d74e24e6_12 e
example : tests check_7bd1d74e24e6_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第二十二条（节选）　酒产区所在地的人民政府应当采取源头治理、控源截污、生态修复等措施，保护和改善生态环境，
明示途径核对
-/
def check_ec398fad8ef5_22 : Rule := ⟨"酒产区所在地的人民政府", .means, "采取", "源头治理、控源截污、生态修复等措施", "保护和改善生态环境"⟩
theorem rule_ec398fad8ef5_22 (e : Evidence) :
    review check_ec398fad8ef5_22 e = .met ↔ fulfilled check_ec398fad8ef5_22 e :=
  met_iff check_ec398fad8ef5_22 e
example : tests check_ec398fad8ef5_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第九条（节选）　市政道路、园林绿化、河道水系、排水防涝、竖向规划等相关专项规划，应当与海绵城市专项规划相衔接。
衔接关系核对
-/
def check_2e2b94654fd9_9 : Rule := ⟨"市政道路、园林绿化、河道水系、排水防涝、竖向规划等相关专项规划，", .relation, "与", "海绵城市专项规划", "相衔接"⟩
theorem rule_2e2b94654fd9_9 (e : Evidence) :
    review check_2e2b94654fd9_9 e = .met ↔ fulfilled check_2e2b94654fd9_9 e :=
  met_iff check_2e2b94654fd9_9 e
example : tests check_2e2b94654fd9_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第十八条（节选）　包装的材质、结构和成本应当与内装产品的质量、规格和成本相适应。
适应关系核对
-/
def check_3d363891cc18_18 : Rule := ⟨"包装的材质、结构和成本", .relation, "与", "内装产品的质量、规格和成本", "相适应"⟩
theorem rule_3d363891cc18_18 (e : Evidence) :
    review check_3d363891cc18_18 e = .met ↔ fulfilled check_3d363891cc18_18 e :=
  met_iff check_3d363891cc18_18 e
example : tests check_3d363891cc18_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第十七条（节选）　认定失信行为应当按照规定的标准进行。
遵照依据核对
-/
def check_5079ded6f420_17 : Rule := ⟨"认定失信行为", .source, "按照", "规定的标准", "进行"⟩
theorem rule_5079ded6f420_17 (e : Evidence) :
    review check_5079ded6f420_17 e = .met ↔ fulfilled check_5079ded6f420_17 e :=
  met_iff check_5079ded6f420_17 e
example : tests check_5079ded6f420_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第四十九条（节选）　市、县（区）人民政府应当按照国家和省的有关规定，培育、发展现代信用服务业，
遵照依据核对
-/
def check_5079ded6f420_49 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "国家和省的有关规定", "培育、发展现代信用服务业"⟩
theorem rule_5079ded6f420_49 (e : Evidence) :
    review check_5079ded6f420_49 e = .met ↔ fulfilled check_5079ded6f420_49 e :=
  met_iff check_5079ded6f420_49 e
example : tests check_5079ded6f420_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

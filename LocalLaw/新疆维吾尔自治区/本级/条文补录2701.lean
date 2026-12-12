import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第四条（节选）　促进乡村振兴，应当按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，贯彻创新、协调、绿色、开放、共享的新发展理念，
遵照依据核对
-/
def check_bf45ff4b7389_4 : Rule := ⟨"促进乡村振兴，", .source, "按照", "产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求", "贯彻创新、协调、绿色、开放、共享的新发展理念"⟩
theorem rule_bf45ff4b7389_4 (e : Evidence) :
    review check_bf45ff4b7389_4 e = .met ↔ fulfilled check_bf45ff4b7389_4 e :=
  met_iff check_bf45ff4b7389_4 e
example : tests check_bf45ff4b7389_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第九条（节选）　乡村振兴规划应当与国土空间规划、环境保护规划、水资源综合规划、水土保持规划、防灾减灾规划等相衔接。
衔接关系核对
-/
def check_bf45ff4b7389_9 : Rule := ⟨"乡村振兴规划", .relation, "与", "国土空间规划、环境保护规划、水资源综合规划、水土保持规划、防灾减灾规划等", "相衔接"⟩
theorem rule_bf45ff4b7389_9 (e : Evidence) :
    review check_bf45ff4b7389_9 e = .met ↔ fulfilled check_bf45ff4b7389_9 e :=
  met_iff check_bf45ff4b7389_9 e
example : tests check_bf45ff4b7389_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第十一条（节选）　立法建议项目应当采用书面形式，主要内容包括项目的名称，
明示途径核对
-/
def check_a43a4efdddf9_11 : Rule := ⟨"立法建议项目", .means, "采用", "书面形式", "主要内容包括项目的名称"⟩
theorem rule_a43a4efdddf9_11 (e : Evidence) :
    review check_a43a4efdddf9_11 e = .met ↔ fulfilled check_a43a4efdddf9_11 e :=
  met_iff check_a43a4efdddf9_11 e
example : tests check_a43a4efdddf9_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第二十条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会、法学会、消费者权益保护委员会等人民团体、社会团体以及其他社会组织应当按照各自职责，参与矛盾纠纷多元化解机制建设，
遵照依据核对
-/
def check_ddd6bba47abd_20 : Rule := ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会、法学会、消费者权益保护委员会等人民团体、社会团体以及其他社会组织", .source, "按照", "各自职责", "参与矛盾纠纷多元化解机制建设"⟩
theorem rule_ddd6bba47abd_20 (e : Evidence) :
    review check_ddd6bba47abd_20 e = .met ↔ fulfilled check_ddd6bba47abd_20 e :=
  met_iff check_ddd6bba47abd_20 e
example : tests check_ddd6bba47abd_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

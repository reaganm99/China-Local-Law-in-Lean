import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十九条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_6debdb6cee23_19 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会的立法规划", "相衔接"⟩
theorem rule_6debdb6cee23_19 (e : Evidence) :
    review check_6debdb6cee23_19 e = .met ↔ fulfilled check_6debdb6cee23_19 e :=
  met_iff check_6debdb6cee23_19 e
example : tests check_6debdb6cee23_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第十一条（节选）　县级人民政府应当根据农村生活环境保护管理规划制定本行政区域的农村生活环境保护管理实施方案。
遵照依据核对
-/
def check_b4f1c5c264b9_11 : Rule := ⟨"县级人民政府", .source, "根据", "农村生活环境", "保护管理规划制定本行政区域的农村生活环境保护管理实施方案"⟩
theorem rule_b4f1c5c264b9_11 (e : Evidence) :
    review check_b4f1c5c264b9_11 e = .met ↔ fulfilled check_b4f1c5c264b9_11 e :=
  met_iff check_b4f1c5c264b9_11 e
example : tests check_b4f1c5c264b9_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第十二条（节选）　企业事业单位应当采取污染物排放总量控制措施，严格按照排污许可证核定的排放总量要求排放污染物。
明示途径核对
-/
def check_3e0cae0666fa_12 : Rule := ⟨"企业事业单位", .means, "采取", "污染物排放总量控制措施", "严格按照排污许可证核定的排放总量要求排放污染物"⟩
theorem rule_3e0cae0666fa_12 (e : Evidence) :
    review check_3e0cae0666fa_12 e = .met ↔ fulfilled check_3e0cae0666fa_12 e :=
  met_iff check_3e0cae0666fa_12 e
example : tests check_3e0cae0666fa_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第三十条（节选）　市人民政府及其生态环境主管部门、南广河流域县级人民政府应当采取有效措施，加大对南广河流域的水污染防治、监管力度，
明示途径核对
-/
def check_3e0cae0666fa_30 : Rule := ⟨"市人民政府及其生态环境主管部门、南广河流域县级人民政府", .means, "采取", "有效措施", "加大对南广河流域的水污染防治、监管力度"⟩
theorem rule_3e0cae0666fa_30 (e : Evidence) :
    review check_3e0cae0666fa_30 e = .met ↔ fulfilled check_3e0cae0666fa_30 e :=
  met_iff check_3e0cae0666fa_30 e
example : tests check_3e0cae0666fa_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四十七条（节选）　市人民政府、南广河流域县级人民政府应当采取农业节水增效、工业节水减排和城镇节水降损等措施，实施节水工程，
明示途径核对
-/
def check_3e0cae0666fa_47 : Rule := ⟨"市人民政府、南广河流域县级人民政府", .means, "采取", "农业节水增效、工业节水减排和城镇节水降损等措施", "实施节水工程"⟩
theorem rule_3e0cae0666fa_47 (e : Evidence) :
    review check_3e0cae0666fa_47 e = .met ↔ fulfilled check_3e0cae0666fa_47 e :=
  met_iff check_3e0cae0666fa_47 e
example : tests check_3e0cae0666fa_47 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第十九条（节选）　市、县级人民政府城镇绿化建设管理主管部门应当按照相关规划加强各类城镇公园绿地建设。
遵照依据核对
-/
def check_861b96fa9ff0_19 : Rule := ⟨"市、县级人民政府城镇绿化建设管理主管部门", .source, "按照", "相关规划", "加强各类城镇公园绿地建设"⟩
theorem rule_861b96fa9ff0_19 (e : Evidence) :
    review check_861b96fa9ff0_19 e = .met ↔ fulfilled check_861b96fa9ff0_19 e :=
  met_iff check_861b96fa9ff0_19 e
example : tests check_861b96fa9ff0_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第三十八条（节选）　市、县级人民政府城镇绿化建设管理主管部门应当按照管辖权限和职责分工，对重点绿地逐块划定保护范围，
遵照依据核对
-/
def check_861b96fa9ff0_38 : Rule := ⟨"市、县级人民政府城镇绿化建设管理主管部门", .source, "按照", "管辖权限和职责分工", "对重点绿地逐块划定保护范围"⟩
theorem rule_861b96fa9ff0_38 (e : Evidence) :
    review check_861b96fa9ff0_38 e = .met ↔ fulfilled check_861b96fa9ff0_38 e :=
  met_iff check_861b96fa9ff0_38 e
example : tests check_861b96fa9ff0_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第十三条（节选）　新建、扩建必要基础设施、公共服务设施，应当与古镇历史风貌相协调。
协调关系核对
-/
def check_d25f127fa427_13 : Rule := ⟨"新建、扩建必要基础设施、公共服务设施，", .relation, "与", "古镇历史风貌", "相协调"⟩
theorem rule_d25f127fa427_13 (e : Evidence) :
    review check_d25f127fa427_13 e = .met ↔ fulfilled check_d25f127fa427_13 e :=
  met_iff check_d25f127fa427_13 e
example : tests check_d25f127fa427_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第七条（节选）　白酒历史文化保护专项规划应当与生态环境保护、国土空间等规划相衔接。
衔接关系核对
-/
def check_bfd71880517c_7 : Rule := ⟨"白酒历史文化保护专项规划", .relation, "与", "生态环境保护、国土空间等规划", "相衔接"⟩
theorem rule_bfd71880517c_7 (e : Evidence) :
    review check_bfd71880517c_7 e = .met ↔ fulfilled check_bfd71880517c_7 e :=
  met_iff check_bfd71880517c_7 e
example : tests check_bfd71880517c_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第二十三条（节选）　山内有关单位、经营者及居民应当采取污染防治措施，确保垃圾处置、污水和烟气排放等符合国家和地方规定的标准。
明示途径核对
-/
def check_17c773133541_23 : Rule := ⟨"山内有关单位、经营者及居民", .means, "采取", "污染防治措施", "确保垃圾处置、污水和烟气排放等符合国家和地方规定的标准"⟩
theorem rule_17c773133541_23 (e : Evidence) :
    review check_17c773133541_23 e = .met ↔ fulfilled check_17c773133541_23 e :=
  met_iff check_17c773133541_23 e
example : tests check_17c773133541_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

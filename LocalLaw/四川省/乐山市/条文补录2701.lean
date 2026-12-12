import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第九条（节选）　乐山大佛保护管理机构应当按照规划确定的保护范围标明界区，
遵照依据核对
-/
def check_97f6520b1cbd_9 : Rule := ⟨"乐山大佛保护管理机构", .source, "按照", "规划", "确定的保护范围标明界区"⟩
theorem rule_97f6520b1cbd_9 (e : Evidence) :
    review check_97f6520b1cbd_9 e = .met ↔ fulfilled check_97f6520b1cbd_9 e :=
  met_iff check_97f6520b1cbd_9 e
example : tests check_97f6520b1cbd_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第十四条（节选）　市、县级人民政府及其有关部门应当采取措施，加强对城镇和乡村的容貌秩序、环境卫生、设施建设、公共服务和绿化生态等进行城乡环境综合治理，
明示途径核对
-/
def check_c5a493458b75_14 : Rule := ⟨"市、县级人民政府及其有关部门", .means, "采取", "措施", "加强对城镇和乡村的容貌秩序、环境卫生、设施建设、公共服务和绿化生态等进行城乡环境综合治理"⟩
theorem rule_c5a493458b75_14 (e : Evidence) :
    review check_c5a493458b75_14 e = .met ↔ fulfilled check_c5a493458b75_14 e :=
  met_iff check_c5a493458b75_14 e
example : tests check_c5a493458b75_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第十二条（节选）　绿心周边区域建设项目的布局和建筑物、构筑物的高度、体量、造型、色调应当与绿心的自然风貌和环境相协调。
协调关系核对
-/
def check_d878293bde03_12 : Rule := ⟨"绿心周边区域建设项目的布局和建筑物、构筑物的高度、体量、造型、色调", .relation, "与", "绿心的自然风貌和环境", "相协调"⟩
theorem rule_d878293bde03_12 (e : Evidence) :
    review check_d878293bde03_12 e = .met ↔ fulfilled check_d878293bde03_12 e :=
  met_iff check_d878293bde03_12 e
example : tests check_d878293bde03_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第十二条（节选）　市人民政府应当根据国民经济和社会发展规划、国土空间总体规划、有关专项规划制定主城区近期建设规划，
遵照依据核对
-/
def check_df4e2491fc71_12 : Rule := ⟨"市人民政府", .source, "根据", "国民经济和社会发展规划、国土空间总体规划、有关专项规划", "制定主城区近期建设规划"⟩
theorem rule_df4e2491fc71_12 (e : Evidence) :
    review check_df4e2491fc71_12 e = .met ↔ fulfilled check_df4e2491fc71_12 e :=
  met_iff check_df4e2491fc71_12 e
example : tests check_df4e2491fc71_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第十二条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_30daabc5cd8f_12 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会的立法规划", "相衔接"⟩
theorem rule_30daabc5cd8f_12 (e : Evidence) :
    review check_30daabc5cd8f_12 e = .met ↔ fulfilled check_30daabc5cd8f_12 e :=
  met_iff check_30daabc5cd8f_12 e
example : tests check_30daabc5cd8f_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第六十条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当按照规定要求，将审查、研究情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_30daabc5cd8f_60 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .source, "按照", "规定要求", "将审查、研究情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_30daabc5cd8f_60 (e : Evidence) :
    review check_30daabc5cd8f_60 e = .met ↔ fulfilled check_30daabc5cd8f_60 e :=
  met_iff check_30daabc5cd8f_60 e
example : tests check_30daabc5cd8f_60 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第九条（节选）　峨眉山保护管理机构应当按照规划确定的保护范围标明界区，
遵照依据核对
-/
def check_6ddf28d3f5e0_9 : Rule := ⟨"峨眉山保护管理机构", .source, "按照", "规划", "确定的保护范围标明界区"⟩
theorem rule_6ddf28d3f5e0_9 (e : Evidence) :
    review check_6ddf28d3f5e0_9 e = .met ↔ fulfilled check_6ddf28d3f5e0_9 e :=
  met_iff check_6ddf28d3f5e0_9 e
example : tests check_6ddf28d3f5e0_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

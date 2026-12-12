import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第十六条（节选）　市、县（区）人民政府应当根据布局专项规划和控制性详细规划，有计划地建设中小学校、幼儿园，
遵照依据核对
-/
def check_cd641ea89486_16 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "布局专项规划和控制性详细规划", "有计划地建设中小学校、幼儿园"⟩
theorem rule_cd641ea89486_16 (e : Evidence) :
    review check_cd641ea89486_16 e = .met ↔ fulfilled check_cd641ea89486_16 e :=
  met_iff check_cd641ea89486_16 e
example : tests check_cd641ea89486_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第五十六条（节选）　法制委员会和有关专门委员会、常务委员会有关工作机构应当按照规定，将审查情况向提出建议的国家机关、社会团体、企业事业组织以及公民反馈。
遵照依据核对
-/
def check_2653133ec44d_56 : Rule := ⟨"法制委员会和有关专门委员会、常务委员会有关工作机构", .source, "按照", "规定", "将审查情况向提出建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_2653133ec44d_56 (e : Evidence) :
    review check_2653133ec44d_56 e = .met ↔ fulfilled check_2653133ec44d_56 e :=
  met_iff check_2653133ec44d_56 e
example : tests check_2653133ec44d_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第十二条（节选）　住房和城乡建设、交通运输主管部门和镇人民政府（街道办事处）应当按照各自职责，对绿心道路进行整治、改造和提升。
遵照依据核对
-/
def check_f705b891eeef_12 : Rule := ⟨"住房和城乡建设、交通运输主管部门和镇人民政府（街道办事处）", .source, "按照", "各自职责", "对绿心道路进行整治、改造和提升"⟩
theorem rule_f705b891eeef_12 (e : Evidence) :
    review check_f705b891eeef_12 e = .met ↔ fulfilled check_f705b891eeef_12 e :=
  met_iff check_f705b891eeef_12 e
example : tests check_f705b891eeef_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第十五条（节选）　涉及绿心和绿心周边地区的专项规划和详细规划应当与绿心规划相衔接。
衔接关系核对
-/
def check_f705b891eeef_15 : Rule := ⟨"涉及绿心和绿心周边地区的专项规划和详细规划", .relation, "与", "绿心规划", "相衔接"⟩
theorem rule_f705b891eeef_15 (e : Evidence) :
    review check_f705b891eeef_15 e = .met ↔ fulfilled check_f705b891eeef_15 e :=
  met_iff check_f705b891eeef_15 e
example : tests check_f705b891eeef_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第十一条（节选）　编制控制性详细规划和修建性详细规划，应当与山体保护规划相衔接，
衔接关系核对
-/
def check_d4e72af1d765_11 : Rule := ⟨"编制控制性详细规划和修建性详细规划，", .relation, "与", "山体保护规划", "相衔接"⟩
theorem rule_d4e72af1d765_11 (e : Evidence) :
    review check_d4e72af1d765_11 e = .met ↔ fulfilled check_d4e72af1d765_11 e :=
  met_iff check_d4e72af1d765_11 e
example : tests check_d4e72af1d765_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十五条（节选）　市、县（区）精神文明建设工作指导机构应当根据市、县（区）人民政府确定的工作目标，对有关责任单位文明促进工作实施情况进行检查、考核。
遵照依据核对
-/
def check_cbbd90c03a4a_35 : Rule := ⟨"市、县（区）精神文明建设工作指导机构", .source, "根据", "市、县（区）人民政府确定的工作目标", "对有关责任单位文明促进工作实施情况进行检查、考核"⟩
theorem rule_cbbd90c03a4a_35 (e : Evidence) :
    review check_cbbd90c03a4a_35 e = .met ↔ fulfilled check_cbbd90c03a4a_35 e :=
  met_iff check_cbbd90c03a4a_35 e
example : tests check_cbbd90c03a4a_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

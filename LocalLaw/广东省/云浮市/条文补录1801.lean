import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第六条（节选）　各级河长、湖长应当依照有关规定，认真履行排水与污水处理工作中涉及责任河湖管理保护的相关职责。
依明示要求办理
-/
def check_a17d194bf51c_6 : Rule := ⟨"各级河长、湖长", .instruction, "依照有关规定", "认真履行排水与污水处理工作中涉及责任河湖管理保护的相关职责"⟩
theorem rule_a17d194bf51c_6 (e : Evidence) :
    review check_a17d194bf51c_6 e = .missing ↔ gap check_a17d194bf51c_6 e :=
  gap_iff check_a17d194bf51c_6 e
example : tests check_a17d194bf51c_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第十五条（节选）　新建、改建、扩建市政基础设施工程和居民小区、商业综合体等建设项目，应当按照海绵城市建设和排涝要求，建设雨水源头控制和利用设施，
依明示要求办理
-/
def check_a17d194bf51c_15 : Rule := ⟨"新建、改建、扩建市政基础设施工程和居民小区、商业综合体等建设项目，", .instruction, "按照海绵城市建设和排涝要求", "建设雨水源头控制和利用设施"⟩
theorem rule_a17d194bf51c_15 (e : Evidence) :
    review check_a17d194bf51c_15 e = .missing ↔ gap check_a17d194bf51c_15 e :=
  gap_iff check_a17d194bf51c_15 e
example : tests check_a17d194bf51c_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第二十条（节选）　新建、改建、扩建污水处理厂应当按照城镇排水与污水处理规划，建设再生水利用设施。
依明示要求办理
-/
def check_a17d194bf51c_20 : Rule := ⟨"新建、改建、扩建污水处理厂", .instruction, "按照城镇排水与污水处理规划", "建设再生水利用设施"⟩
theorem rule_a17d194bf51c_20 (e : Evidence) :
    review check_a17d194bf51c_20 e = .missing ↔ gap check_a17d194bf51c_20 e :=
  gap_iff check_a17d194bf51c_20 e
example : tests check_a17d194bf51c_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当根据城镇排水与污水处理规划以及污泥处理处置需求，建设污泥焚烧、填埋、综合利用等处置设施，
根据实际情况办理
-/
def check_a17d194bf51c_21 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据城镇排水与污水处理规划以及污泥处理处置需求", "建设污泥焚烧、填埋、综合利用等处置设施"⟩
theorem rule_a17d194bf51c_21 (e : Evidence) :
    review check_a17d194bf51c_21 e = .missing ↔ gap check_a17d194bf51c_21 e :=
  gap_iff check_a17d194bf51c_21 e
example : tests check_a17d194bf51c_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当根据当地水资源和水环境状况，合理确定再生水利用的规模，
根据实际情况办理
-/
def check_a17d194bf51c_32 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据当地水资源和水环境状况", "合理确定再生水利用的规模"⟩
theorem rule_a17d194bf51c_32 (e : Evidence) :
    review check_a17d194bf51c_32 e = .missing ↔ gap check_a17d194bf51c_32 e :=
  gap_iff check_a17d194bf51c_32 e
example : tests check_a17d194bf51c_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第四条（节选）　镇人民政府、街道办事处应当按照上级人民政府及其有关部门、精神文明建设委员会及其办事机构的要求，落实各项文明行为促进措施，
依明示要求办理
-/
def check_d797307f3cdf_4 : Rule := ⟨"镇人民政府、街道办事处", .instruction, "按照上级人民政府及其有关部门、精神文明建设委员会及其办事机构的要求", "落实各项文明行为促进措施"⟩
theorem rule_d797307f3cdf_4 (e : Evidence) :
    review check_d797307f3cdf_4 e = .missing ↔ gap check_d797307f3cdf_4 e :=
  gap_iff check_d797307f3cdf_4 e
example : tests check_d797307f3cdf_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当根据村庄建设发展需求，完善农村新增建设用地保障机制，
根据实际情况办理
-/
def check_598401ebae92_39 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据村庄建设发展需求", "完善农村新增建设用地保障机制"⟩
theorem rule_598401ebae92_39 (e : Evidence) :
    review check_598401ebae92_39 e = .missing ↔ gap check_598401ebae92_39 e :=
  gap_iff check_598401ebae92_39 e
example : tests check_598401ebae92_39 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第二十九条（节选）　从事城市新区开发、旧区改建和住宅小区开发建设、村镇建设的单位，以及车站、公园、体育场馆等公共设施、场所的经营管理单位，应当按照相关规划、有关技术标准和要求，配套建设生活垃圾收集设施。
依明示要求办理
-/
def check_00da94801d25_29 : Rule := ⟨"从事城市新区开发、旧区改建和住宅小区开发建设、村镇建设的单位，以及车站、公园、体育场馆等公共设施、场所的经营管理单位，", .instruction, "按照相关规划、有关技术标准和要求", "配套建设生活垃圾收集设施"⟩
theorem rule_00da94801d25_29 (e : Evidence) :
    review check_00da94801d25_29 e = .missing ↔ gap check_00da94801d25_29 e :=
  gap_iff check_00da94801d25_29 e
example : tests check_00da94801d25_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当按照地域统筹、设施共享的原则，建立健全生活垃圾处理生态补偿的长效机制，
依明示要求办理
-/
def check_00da94801d25_34 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照地域统筹、设施共享的原则", "建立健全生活垃圾处理生态补偿的长效机制"⟩
theorem rule_00da94801d25_34 (e : Evidence) :
    review check_00da94801d25_34 e = .missing ↔ gap check_00da94801d25_34 e :=
  gap_iff check_00da94801d25_34 e
example : tests check_00da94801d25_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第二十五条（节选）　磨刀山遗址保护管理机构应当根据磨刀山遗址保护的需要，确定开放区域和参观路线，
根据实际情况办理
-/
def check_ff5339fdfd24_25 : Rule := ⟨"磨刀山遗址保护管理机构", .circumstance, "根据磨刀山遗址保护的需要", "确定开放区域和参观路线"⟩
theorem rule_ff5339fdfd24_25 (e : Evidence) :
    review check_ff5339fdfd24_25 e = .missing ↔ gap check_ff5339fdfd24_25 e :=
  gap_iff check_ff5339fdfd24_25 e
example : tests check_ff5339fdfd24_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第四条（节选）　市、郁南县人民政府发展改革、工业和信息化、财政、自然资源、生态环境、交通运输、商务、文化广电旅游体育、卫生健康、市场监督管理、林业、中医药、气象、供销合作社等部门和单位应当按照各自职责，做好郁南无核黄皮产业发展促进的相关工作。
依明示要求办理
-/
def check_1f38f23d24cc_4 : Rule := ⟨"市、郁南县人民政府发展改革、工业和信息化、财政、自然资源、生态环境、交通运输、商务、文化广电旅游体育、卫生健康、市场监督管理、林业、中医药、气象、供销合作社等部门和单位", .instruction, "按照各自职责", "做好郁南无核黄皮产业发展促进的相关工作"⟩
theorem rule_1f38f23d24cc_4 (e : Evidence) :
    review check_1f38f23d24cc_4 e = .missing ↔ gap check_1f38f23d24cc_4 e :=
  gap_iff check_1f38f23d24cc_4 e
example : tests check_1f38f23d24cc_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

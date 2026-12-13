import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第四条（节选）　常委会组成人员应当以坚持好、完善好、运行好人民代表大会制度为己任，始终坚持以人民为中心，自觉深入践行全过程人民民主，铸牢中华民族共同体意识、推进中华民族共同体建设，增强依法履行职责观念，遵守法定程序和会议纪律，认真审议讨论，严格依法行使表决权，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履行职责。
明确要求的主语或事项与履行记录
-/
def check_ab20a864266f_4 : Rule :=
  ⟨"常委会组成人员", .subject, "应当以坚持好、完善好、运行好人民代表大会制度为己任，始终坚持以人民为中心，自觉深入践行全过程人民民主，铸牢中华民族共同体意识、推进中华民族共同体建设，增强依法履行职责观念，遵守法定程序和会议纪律，认真审议讨论，严格依法行使表决权，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履行职责"⟩
theorem rule_ab20a864266f_4 (e : Evidence) :
    review check_ab20a864266f_4 e = .supports ↔ e.scope check_ab20a864266f_4.lead = .yes ∧
      e.subject check_ab20a864266f_4.lead = .yes ∧ frameMatches check_ab20a864266f_4 e = .yes ∧ e.excepted = .no ∧
      found check_ab20a864266f_4 e true = true ∧ found check_ab20a864266f_4 e false = false :=
  support_iff check_ab20a864266f_4 e
set_option maxRecDepth 4096 in
example : tests check_ab20a864266f_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第八条（节选）　自治区公路建设规划应当根据国家公路总体规划、自治区国民经济和社会发展规划以及国防建设需要编制，与城镇建设、农村建设发展规划和其他方式的交通运输发展规划相协调。
明确要求的主语或事项与履行记录
-/
def check_e82a8b2dd0b1_8 : Rule :=
  ⟨"自治区公路建设规划", .subject, "应当根据国家公路总体规划、自治区国民经济和社会发展规划以及国防建设需要编制，与城镇建设、农村建设发展规划和其他方式的交通运输发展规划相协调"⟩
theorem rule_e82a8b2dd0b1_8 (e : Evidence) :
    review check_e82a8b2dd0b1_8 e = .supports ↔ e.scope check_e82a8b2dd0b1_8.lead = .yes ∧
      e.subject check_e82a8b2dd0b1_8.lead = .yes ∧ frameMatches check_e82a8b2dd0b1_8 e = .yes ∧ e.excepted = .no ∧
      found check_e82a8b2dd0b1_8 e true = true ∧ found check_e82a8b2dd0b1_8 e false = false :=
  support_iff check_e82a8b2dd0b1_8 e
example : tests check_e82a8b2dd0b1_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第五十一条（节选）　销售农牧业生产资料经营者销售伪劣种子、种苗、肥料、农药、兽药、饲料、种畜禽等农业生产资料，造成农牧民减产、绝收或者禽畜死亡或者土壤破坏的，经营者应当赔偿直接损失和可得利益损失。
明确要求的前件与履行记录
-/
def check_eb986fca3ed3_51 : Rule :=
  ⟨"销售农牧业生产资料经营者销售伪劣种子、种苗、肥料、农药、兽药、饲料、种畜禽等农业生产资料，造成农牧民减产、绝收或者禽畜死亡或者土壤破坏的，经营者", .condition, "应当赔偿直接损失和可得利益损失"⟩
theorem rule_eb986fca3ed3_51 (e : Evidence) :
    review check_eb986fca3ed3_51 e = .supports ↔ e.scope check_eb986fca3ed3_51.lead = .yes ∧
      e.subject check_eb986fca3ed3_51.lead = .yes ∧ frameMatches check_eb986fca3ed3_51 e = .yes ∧ e.excepted = .no ∧
      found check_eb986fca3ed3_51 e true = true ∧ found check_eb986fca3ed3_51 e false = false :=
  support_iff check_eb986fca3ed3_51 e
example : tests check_eb986fca3ed3_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第三十四条（节选）　给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；
明确要求的前件与履行记录
-/
def check_942944ab0fa6_34 : Rule :=
  ⟨"给献血者健康造成损害的，", .condition, "应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予行政处分"⟩
theorem rule_942944ab0fa6_34 (e : Evidence) :
    review check_942944ab0fa6_34 e = .supports ↔ e.scope check_942944ab0fa6_34.lead = .yes ∧
      e.subject check_942944ab0fa6_34.lead = .yes ∧ frameMatches check_942944ab0fa6_34 e = .yes ∧ e.excepted = .no ∧
      found check_942944ab0fa6_34 e true = true ∧ found check_942944ab0fa6_34 e false = false :=
  support_iff check_942944ab0fa6_34 e
example : tests check_942944ab0fa6_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第十七条（节选）　机电设备保护、保险装置及其他安全设施必须保证齐全、灵敏、可靠；
明确要求的主语或事项与履行记录
-/
def check_6dd67b2d6b66_17 : Rule :=
  ⟨"机电设备保护、保险装置及其他安全设施", .subject, "必须保证齐全、灵敏、可靠"⟩
theorem rule_6dd67b2d6b66_17 (e : Evidence) :
    review check_6dd67b2d6b66_17 e = .supports ↔ e.scope check_6dd67b2d6b66_17.lead = .yes ∧
      e.subject check_6dd67b2d6b66_17.lead = .yes ∧ frameMatches check_6dd67b2d6b66_17 e = .yes ∧ e.excepted = .no ∧
      found check_6dd67b2d6b66_17 e true = true ∧ found check_6dd67b2d6b66_17 e false = false :=
  support_iff check_6dd67b2d6b66_17 e
example : tests check_6dd67b2d6b66_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第二十一条（节选）　运输（包括空运、水运、陆运、邮寄）携带野生动物及其产品，必须持有准运证件。
明确要求的主语或事项与履行记录
-/
def check_87584af74f84_21 : Rule :=
  ⟨"运输（包括空运、水运、陆运、邮寄）携带野生动物及其产品，", .subject, "必须持有准运证件"⟩
theorem rule_87584af74f84_21 (e : Evidence) :
    review check_87584af74f84_21 e = .supports ↔ e.scope check_87584af74f84_21.lead = .yes ∧
      e.subject check_87584af74f84_21.lead = .yes ∧ frameMatches check_87584af74f84_21 e = .yes ∧ e.excepted = .no ∧
      found check_87584af74f84_21 e true = true ∧ found check_87584af74f84_21 e false = false :=
  support_iff check_87584af74f84_21 e
example : tests check_87584af74f84_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第三十三条（节选）　新建、改建、扩建的道路，应当将交通安全设施按照国家标准与道路同时设计、同时施工、同时投入使用。
明确要求的主语或事项与履行记录
-/
def check_cd73cbb174f5_33 : Rule :=
  ⟨"新建、改建、扩建的道路，", .subject, "应当将交通安全设施按照国家标准与道路同时设计、同时施工、同时投入使用"⟩
theorem rule_cd73cbb174f5_33 (e : Evidence) :
    review check_cd73cbb174f5_33 e = .supports ↔ e.scope check_cd73cbb174f5_33.lead = .yes ∧
      e.subject check_cd73cbb174f5_33.lead = .yes ∧ frameMatches check_cd73cbb174f5_33 e = .yes ∧ e.excepted = .no ∧
      found check_cd73cbb174f5_33 e true = true ∧ found check_cd73cbb174f5_33 e false = false :=
  support_iff check_cd73cbb174f5_33 e
example : tests check_cd73cbb174f5_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

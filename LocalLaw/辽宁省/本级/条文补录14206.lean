import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第四十一条（节选）　常务委员会组成人员和列席会议人员在全体会议、联组会议和分组会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_fce6857bffaa_41 : Rule :=
  ⟨"常务委员会组成人员和列席会议人员在全体会议、联组会议和分组会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_fce6857bffaa_41 (e : Evidence) :
    review check_fce6857bffaa_41 e = .supports ↔ e.scope check_fce6857bffaa_41.lead = .yes ∧
      e.subject check_fce6857bffaa_41.lead = .yes ∧ frameMatches check_fce6857bffaa_41 e = .yes ∧ e.excepted = .no ∧
      found check_fce6857bffaa_41 e true = true ∧ found check_fce6857bffaa_41 e false = false :=
  support_iff check_fce6857bffaa_41 e
example : tests check_fce6857bffaa_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五条（节选）　省人民代表大会实行民主集中制原则，应当充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_43e1d2b81e64_5 : Rule :=
  ⟨"省人民代表大会实行民主集中制原则，", .subject, "应当充分发扬民主，集体行使职权"⟩
theorem rule_43e1d2b81e64_5 (e : Evidence) :
    review check_43e1d2b81e64_5 e = .supports ↔ e.scope check_43e1d2b81e64_5.lead = .yes ∧
      e.subject check_43e1d2b81e64_5.lead = .yes ∧ frameMatches check_43e1d2b81e64_5 e = .yes ∧ e.excepted = .no ∧
      found check_43e1d2b81e64_5 e true = true ∧ found check_43e1d2b81e64_5 e false = false :=
  support_iff check_43e1d2b81e64_5 e
example : tests check_43e1d2b81e64_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第六十一条（节选）　代表在省人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_43e1d2b81e64_61 : Rule :=
  ⟨"代表在省人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_43e1d2b81e64_61 (e : Evidence) :
    review check_43e1d2b81e64_61 e = .supports ↔ e.scope check_43e1d2b81e64_61.lead = .yes ∧
      e.subject check_43e1d2b81e64_61.lead = .yes ∧ frameMatches check_43e1d2b81e64_61 e = .yes ∧ e.excepted = .no ∧
      found check_43e1d2b81e64_61 e true = true ∧ found check_43e1d2b81e64_61 e false = false :=
  support_iff check_43e1d2b81e64_61 e
example : tests check_43e1d2b81e64_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三条（节选）　防治大气污染，应当以改善大气环境质量为目标，遵循源头治理、规划先行、防治结合、综合整治、公众参与、协同控制和损害担责的原则。
主语或事项与履行记录
-/
def check_c35d5f74b45e_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当以改善大气环境质量为目标，遵循源头治理、规划先行、防治结合、综合整治、公众参与、协同控制和损害担责的原则"⟩
theorem rule_c35d5f74b45e_3 (e : Evidence) :
    review check_c35d5f74b45e_3 e = .supports ↔ e.scope check_c35d5f74b45e_3.lead = .yes ∧
      e.subject check_c35d5f74b45e_3.lead = .yes ∧ frameMatches check_c35d5f74b45e_3 e = .yes ∧ e.excepted = .no ∧
      found check_c35d5f74b45e_3 e true = true ∧ found check_c35d5f74b45e_3 e false = false :=
  support_iff check_c35d5f74b45e_3 e
example : tests check_c35d5f74b45e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第七条（节选）　国家机关、企事业单位、社会团体和其他组织和个人，均有维护学校安全的义务，应当支持和帮助学校安全的建设和治理。
主语或事项与履行记录
-/
def check_343cf70ce6f5_7 : Rule :=
  ⟨"国家机关、企事业单位、社会团体和其他组织和个人，均有维护学校安全的义务，", .subject, "应当支持和帮助学校安全的建设和治理"⟩
theorem rule_343cf70ce6f5_7 (e : Evidence) :
    review check_343cf70ce6f5_7 e = .supports ↔ e.scope check_343cf70ce6f5_7.lead = .yes ∧
      e.subject check_343cf70ce6f5_7.lead = .yes ∧ frameMatches check_343cf70ce6f5_7 e = .yes ∧ e.excepted = .no ∧
      found check_343cf70ce6f5_7 e true = true ∧ found check_343cf70ce6f5_7 e false = false :=
  support_iff check_343cf70ce6f5_7 e
example : tests check_343cf70ce6f5_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十九条（节选）　农业技术推广机构开展有偿技术服务、经营服务和兴办经济实体所取得的收入，应当主要用于发展农业技术推广事业、扩大经营规模、改善工作和生活条件。
主语或事项与履行记录
-/
def check_32defba479e6_19 : Rule :=
  ⟨"农业技术推广机构开展有偿技术服务、经营服务和兴办经济实体所取得的收入，", .subject, "应当主要用于发展农业技术推广事业、扩大经营规模、改善工作和生活条件"⟩
theorem rule_32defba479e6_19 (e : Evidence) :
    review check_32defba479e6_19 e = .supports ↔ e.scope check_32defba479e6_19.lead = .yes ∧
      e.subject check_32defba479e6_19.lead = .yes ∧ frameMatches check_32defba479e6_19 e = .yes ∧ e.excepted = .no ∧
      found check_32defba479e6_19 e true = true ∧ found check_32defba479e6_19 e false = false :=
  support_iff check_32defba479e6_19 e
example : tests check_32defba479e6_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

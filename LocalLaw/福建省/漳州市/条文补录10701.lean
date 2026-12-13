import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第十条（节选）　漳州古城所在地县级人民政府及其有关部门组织编制、修订完善漳州古城保护规划、各类专项规划和风貌导则，应当科学论证，广泛征求、充分听取专家和公众意见。
主语或事项与履行记录
-/
def check_ee2e672cd247_10 : Rule :=
  ⟨"漳州古城所在地县级人民政府及其有关部门组织编制、修订完善漳州古城保护规划、各类专项规划和风貌导则，", .subject, "应当科学论证，广泛征求、充分听取专家和公众意见"⟩
theorem rule_ee2e672cd247_10 (e : Evidence) :
    review check_ee2e672cd247_10 e = .supports ↔ e.scope check_ee2e672cd247_10.lead = .yes ∧
      e.subject check_ee2e672cd247_10.lead = .yes ∧ frameMatches check_ee2e672cd247_10 e = .yes ∧ e.excepted = .no ∧
      found check_ee2e672cd247_10 e true = true ∧ found check_ee2e672cd247_10 e false = false :=
  support_iff check_ee2e672cd247_10 e
example : tests check_ee2e672cd247_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第十七条（节选）　市区内河实行定期清淤疏浚，清淤频率不少于两年一次，对易淤积河段应当加密清淤频率，保持水体通畅。
主语或事项与履行记录
-/
def check_f69eb893d04a_17 : Rule :=
  ⟨"市区内河实行定期清淤疏浚，清淤频率不少于两年一次，对易淤积河段", .subject, "应当加密清淤频率，保持水体通畅"⟩
theorem rule_f69eb893d04a_17 (e : Evidence) :
    review check_f69eb893d04a_17 e = .supports ↔ e.scope check_f69eb893d04a_17.lead = .yes ∧
      e.subject check_f69eb893d04a_17.lead = .yes ∧ frameMatches check_f69eb893d04a_17 e = .yes ∧ e.excepted = .no ∧
      found check_f69eb893d04a_17 e true = true ∧ found check_f69eb893d04a_17 e false = false :=
  support_iff check_f69eb893d04a_17 e
example : tests check_f69eb893d04a_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第十三条（节选）　城市老城区的海绵城市建设，应当结合城镇棚户区和城乡危房改造、老旧小区有机更新、黑臭水体和易涝点治理、道路改造、园林绿化等工程建设，按照海绵城市专项规划和技术标准要求，分期分批进行改造，重点解决城市内涝、黑臭水体、雨天排水系统溢流污染等问题。
主语或事项与履行记录
-/
def check_643663e2c9d1_13 : Rule :=
  ⟨"城市老城区的海绵城市建设，", .subject, "应当结合城镇棚户区和城乡危房改造、老旧小区有机更新、黑臭水体和易涝点治理、道路改造、园林绿化等工程建设，按照海绵城市专项规划和技术标准要求，分期分批进行改造，重点解决城市内涝、黑臭水体、雨天排水系统溢流污染等问题"⟩
theorem rule_643663e2c9d1_13 (e : Evidence) :
    review check_643663e2c9d1_13 e = .supports ↔ e.scope check_643663e2c9d1_13.lead = .yes ∧
      e.subject check_643663e2c9d1_13.lead = .yes ∧ frameMatches check_643663e2c9d1_13 e = .yes ∧ e.excepted = .no ∧
      found check_643663e2c9d1_13 e true = true ∧ found check_643663e2c9d1_13 e false = false :=
  support_iff check_643663e2c9d1_13 e
example : tests check_643663e2c9d1_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

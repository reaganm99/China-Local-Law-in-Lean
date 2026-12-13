import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第三十二条（节选）　进入自然保护区的人员，必须服从自然保护区管理机构的管理。
主语或事项与履行记录
-/
def check_4ca40e61779d_32 : Rule :=
  ⟨"进入自然保护区的人员，", .subject, "必须服从自然保护区管理机构的管理"⟩
theorem rule_4ca40e61779d_32 (e : Evidence) :
    review check_4ca40e61779d_32 e = .supports ↔ e.scope check_4ca40e61779d_32.lead = .yes ∧
      e.subject check_4ca40e61779d_32.lead = .yes ∧ frameMatches check_4ca40e61779d_32 e = .yes ∧ e.excepted = .no ∧
      found check_4ca40e61779d_32 e true = true ∧ found check_4ca40e61779d_32 e false = false :=
  support_iff check_4ca40e61779d_32 e
example : tests check_4ca40e61779d_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第八条（节选）　民族乡和有少数民族聚居的乡、镇的人民代表大会在行使职权的时候，应当依法采取适合民族特点的具体措施。
主语或事项与履行记录
-/
def check_9b97a36c3f65_8 : Rule :=
  ⟨"民族乡和有少数民族聚居的乡、镇的人民代表大会在行使职权的时候，", .subject, "应当依法采取适合民族特点的具体措施"⟩
theorem rule_9b97a36c3f65_8 (e : Evidence) :
    review check_9b97a36c3f65_8 e = .supports ↔ e.scope check_9b97a36c3f65_8.lead = .yes ∧
      e.subject check_9b97a36c3f65_8.lead = .yes ∧ frameMatches check_9b97a36c3f65_8 e = .yes ∧ e.excepted = .no ∧
      found check_9b97a36c3f65_8 e true = true ∧ found check_9b97a36c3f65_8 e false = false :=
  support_iff check_9b97a36c3f65_8 e
example : tests check_9b97a36c3f65_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第三十九条（节选）　道路运输站（场）的设置应当符合城镇建设总体规划、道路运输业发展规划，有利车辆出入、旅客出行和货物集散。
主语或事项与履行记录
-/
def check_2b44766a6920_39 : Rule :=
  ⟨"道路运输站（场）的设置", .subject, "应当符合城镇建设总体规划、道路运输业发展规划，有利车辆出入、旅客出行和货物集散"⟩
theorem rule_2b44766a6920_39 (e : Evidence) :
    review check_2b44766a6920_39 e = .supports ↔ e.scope check_2b44766a6920_39.lead = .yes ∧
      e.subject check_2b44766a6920_39.lead = .yes ∧ frameMatches check_2b44766a6920_39 e = .yes ∧ e.excepted = .no ∧
      found check_2b44766a6920_39 e true = true ∧ found check_2b44766a6920_39 e false = false :=
  support_iff check_2b44766a6920_39 e
example : tests check_2b44766a6920_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第十三条（节选）　在京仲裁机构应当保障仲裁庭依法独立审理仲裁案件，建立健全仲裁员信息披露和利益冲突审查制度。
主语或事项与履行记录
-/
def check_fa5052356a3c_13 : Rule :=
  ⟨"在京仲裁机构", .subject, "应当保障仲裁庭依法独立审理仲裁案件，建立健全仲裁员信息披露和利益冲突审查制度"⟩
theorem rule_fa5052356a3c_13 (e : Evidence) :
    review check_fa5052356a3c_13 e = .supports ↔ e.scope check_fa5052356a3c_13.lead = .yes ∧
      e.subject check_fa5052356a3c_13.lead = .yes ∧ frameMatches check_fa5052356a3c_13 e = .yes ∧ e.excepted = .no ∧
      found check_fa5052356a3c_13 e true = true ∧ found check_fa5052356a3c_13 e false = false :=
  support_iff check_fa5052356a3c_13 e
example : tests check_fa5052356a3c_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六十六条（节选）　当事人应当接收、保管从现场清理的物品。
主语或事项与履行记录
-/
def check_b63be49b9f98_66 : Rule :=
  ⟨"当事人", .subject, "应当接收、保管从现场清理的物品"⟩
theorem rule_b63be49b9f98_66 (e : Evidence) :
    review check_b63be49b9f98_66 e = .supports ↔ e.scope check_b63be49b9f98_66.lead = .yes ∧
      e.subject check_b63be49b9f98_66.lead = .yes ∧ frameMatches check_b63be49b9f98_66 e = .yes ∧ e.excepted = .no ∧
      found check_b63be49b9f98_66 e true = true ∧ found check_b63be49b9f98_66 e false = false :=
  support_iff check_b63be49b9f98_66 e
example : tests check_b63be49b9f98_66 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第五条（节选）　举行集会、游行、示威，必须有负责人。
主语或事项与履行记录
-/
def check_9b2965b41970_5 : Rule :=
  ⟨"举行集会、游行、示威，", .subject, "必须有负责人"⟩
theorem rule_9b2965b41970_5 (e : Evidence) :
    review check_9b2965b41970_5 e = .supports ↔ e.scope check_9b2965b41970_5.lead = .yes ∧
      e.subject check_9b2965b41970_5.lead = .yes ∧ frameMatches check_9b2965b41970_5 e = .yes ∧ e.excepted = .no ∧
      found check_9b2965b41970_5 e true = true ∧ found check_9b2965b41970_5 e false = false :=
  support_iff check_9b2965b41970_5 e
example : tests check_9b2965b41970_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第二十一条（节选）　湿地自然保护区的设立和管理，应当遵守国家有关自然保护区的规定和本条例。
主语或事项与履行记录
-/
def check_89753a224609_21 : Rule :=
  ⟨"湿地自然保护区的设立和管理，", .subject, "应当遵守国家有关自然保护区的规定和本条例"⟩
theorem rule_89753a224609_21 (e : Evidence) :
    review check_89753a224609_21 e = .supports ↔ e.scope check_89753a224609_21.lead = .yes ∧
      e.subject check_89753a224609_21.lead = .yes ∧ frameMatches check_89753a224609_21 e = .yes ∧ e.excepted = .no ∧
      found check_89753a224609_21 e true = true ∧ found check_89753a224609_21 e false = false :=
  support_iff check_89753a224609_21 e
example : tests check_89753a224609_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

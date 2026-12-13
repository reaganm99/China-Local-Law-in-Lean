import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第十条（节选）　建设单位、申请用热单位在申请用热时，应将供热工程施工图报送供热主管部门及供热单位进行技术审核，对于审核提出的问题，建设单位要及时进行整改。
单字义务词与办理场合与履行记录
-/
def check_80c65d310abd_10 : Rule :=
  ⟨"建设单位、申请用热单位在申请用热时，", .event, "应将供热工程施工图报送供热主管部门及供热单位进行技术审核，对于审核提出的问题，建设单位要及时进行整改"⟩
theorem rule_80c65d310abd_10 (e : Evidence) :
    review check_80c65d310abd_10 e = .supports ↔ e.scope check_80c65d310abd_10.lead = .yes ∧
      e.subject check_80c65d310abd_10.lead = .yes ∧ frameMatches check_80c65d310abd_10 e = .yes ∧ e.excepted = .no ∧
      found check_80c65d310abd_10 e true = true ∧ found check_80c65d310abd_10 e false = false :=
  support_iff check_80c65d310abd_10 e
example : tests check_80c65d310abd_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第十二条（节选）　既有建筑应按分户计量要求逐步进行改造。
单字义务词与主语或事项与履行记录
-/
def check_80c65d310abd_12 : Rule :=
  ⟨"既有建筑", .subject, "应按分户计量要求逐步进行改造"⟩
theorem rule_80c65d310abd_12 (e : Evidence) :
    review check_80c65d310abd_12 e = .supports ↔ e.scope check_80c65d310abd_12.lead = .yes ∧
      e.subject check_80c65d310abd_12.lead = .yes ∧ frameMatches check_80c65d310abd_12 e = .yes ∧ e.excepted = .no ∧
      found check_80c65d310abd_12 e true = true ∧ found check_80c65d310abd_12 e false = false :=
  support_iff check_80c65d310abd_12 e
example : tests check_80c65d310abd_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第十七条（节选）　热源单位与供热单位、供热单位与热用户，应分别签订供热用热合同。
单字义务词与主语或事项与履行记录
-/
def check_80c65d310abd_17 : Rule :=
  ⟨"热源单位与供热单位、供热单位与热用户，", .subject, "应分别签订供热用热合同"⟩
theorem rule_80c65d310abd_17 (e : Evidence) :
    review check_80c65d310abd_17 e = .supports ↔ e.scope check_80c65d310abd_17.lead = .yes ∧
      e.subject check_80c65d310abd_17.lead = .yes ∧ frameMatches check_80c65d310abd_17 e = .yes ∧ e.excepted = .no ∧
      found check_80c65d310abd_17 e true = true ∧ found check_80c65d310abd_17 e false = false :=
  support_iff check_80c65d310abd_17 e
example : tests check_80c65d310abd_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

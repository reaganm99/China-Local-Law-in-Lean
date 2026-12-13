import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第七条（节选）　县级以上人民政府组织编制的旅游发展规划和重点旅游资源开发利用专项规划，应当体现生态保护要求，突出本地旅游资源特点，符合市场需求。
主语或事项与履行记录
-/
def check_bfc04408d493_7 : Rule :=
  ⟨"县级以上人民政府组织编制的旅游发展规划和重点旅游资源开发利用专项规划，", .subject, "应当体现生态保护要求，突出本地旅游资源特点，符合市场需求"⟩
theorem rule_bfc04408d493_7 (e : Evidence) :
    review check_bfc04408d493_7 e = .supports ↔ e.scope check_bfc04408d493_7.lead = .yes ∧
      e.subject check_bfc04408d493_7.lead = .yes ∧ frameMatches check_bfc04408d493_7 e = .yes ∧ e.excepted = .no ∧
      found check_bfc04408d493_7 e true = true ∧ found check_bfc04408d493_7 e false = false :=
  support_iff check_bfc04408d493_7 e
example : tests check_bfc04408d493_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第十二条（节选）　村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责情况的民主评议。
主语或事项与履行记录
-/
def check_6e5d76538edc_12 : Rule :=
  ⟨"村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员，", .subject, "应当接受村民会议或者村民代表会议对其履行职责情况的民主评议"⟩
theorem rule_6e5d76538edc_12 (e : Evidence) :
    review check_6e5d76538edc_12 e = .supports ↔ e.scope check_6e5d76538edc_12.lead = .yes ∧
      e.subject check_6e5d76538edc_12.lead = .yes ∧ frameMatches check_6e5d76538edc_12 e = .yes ∧ e.excepted = .no ∧
      found check_6e5d76538edc_12 e true = true ∧ found check_6e5d76538edc_12 e false = false :=
  support_iff check_6e5d76538edc_12 e
example : tests check_6e5d76538edc_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第三十三条（节选）　发展和改革行政管理部门和其他有关行政管理部门的工作人员，必须秉公办事，严格执法。
主语或事项与履行记录
-/
def check_0e36a742b807_33 : Rule :=
  ⟨"发展和改革行政管理部门和其他有关行政管理部门的工作人员，", .subject, "必须秉公办事，严格执法"⟩
theorem rule_0e36a742b807_33 (e : Evidence) :
    review check_0e36a742b807_33 e = .supports ↔ e.scope check_0e36a742b807_33.lead = .yes ∧
      e.subject check_0e36a742b807_33.lead = .yes ∧ frameMatches check_0e36a742b807_33 e = .yes ∧ e.excepted = .no ∧
      found check_0e36a742b807_33 e true = true ∧ found check_0e36a742b807_33 e false = false :=
  support_iff check_0e36a742b807_33 e
example : tests check_0e36a742b807_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第二十七条（节选）　行政执法部门对高新技术企业进行检查，必须以法律、法规、规章为依据，并制定年度检查计划。
主语或事项与履行记录
-/
def check_416b856e0530_27 : Rule :=
  ⟨"行政执法部门对高新技术企业进行检查，", .subject, "必须以法律、法规、规章为依据，并制定年度检查计划"⟩
theorem rule_416b856e0530_27 (e : Evidence) :
    review check_416b856e0530_27 e = .supports ↔ e.scope check_416b856e0530_27.lead = .yes ∧
      e.subject check_416b856e0530_27.lead = .yes ∧ frameMatches check_416b856e0530_27 e = .yes ∧ e.excepted = .no ∧
      found check_416b856e0530_27 e true = true ∧ found check_416b856e0530_27 e false = false :=
  support_iff check_416b856e0530_27 e
example : tests check_416b856e0530_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第六条（节选）　中小学校、幼儿园布局专项规划经本级人民政府批准后向社会公布，专项规划主要内容应当纳入所在城镇国土空间详细规划。
主语或事项与履行记录
-/
def check_b76a7efce8a9_6 : Rule :=
  ⟨"中小学校、幼儿园布局专项规划经本级人民政府批准后向社会公布，专项规划主要内容", .subject, "应当纳入所在城镇国土空间详细规划"⟩
theorem rule_b76a7efce8a9_6 (e : Evidence) :
    review check_b76a7efce8a9_6 e = .supports ↔ e.scope check_b76a7efce8a9_6.lead = .yes ∧
      e.subject check_b76a7efce8a9_6.lead = .yes ∧ frameMatches check_b76a7efce8a9_6 e = .yes ∧ e.excepted = .no ∧
      found check_b76a7efce8a9_6 e true = true ∧ found check_b76a7efce8a9_6 e false = false :=
  support_iff check_b76a7efce8a9_6 e
example : tests check_b76a7efce8a9_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十一条（节选）　拟列入常务委员会会议议程的地方性法规案，应当在常务委员会会议举行的一个月前提出。
主语或事项与履行记录
-/
def check_9a8ce6c14dde_31 : Rule :=
  ⟨"拟列入常务委员会会议议程的地方性法规案，", .subject, "应当在常务委员会会议举行的一个月前提出"⟩
theorem rule_9a8ce6c14dde_31 (e : Evidence) :
    review check_9a8ce6c14dde_31 e = .supports ↔ e.scope check_9a8ce6c14dde_31.lead = .yes ∧
      e.subject check_9a8ce6c14dde_31.lead = .yes ∧ frameMatches check_9a8ce6c14dde_31 e = .yes ∧ e.excepted = .no ∧
      found check_9a8ce6c14dde_31 e true = true ∧ found check_9a8ce6c14dde_31 e false = false :=
  support_iff check_9a8ce6c14dde_31 e
example : tests check_9a8ce6c14dde_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

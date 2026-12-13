import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第六条（节选）　制定地方性法规应当从实际出发，适应经济社会发展和全面深化改革的要求，突出地方特色，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任。
主语或事项与履行记录
-/
def check_7ec086671e9d_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，适应经济社会发展和全面深化改革的要求，突出地方特色，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任"⟩
theorem rule_7ec086671e9d_6 (e : Evidence) :
    review check_7ec086671e9d_6 e = .supports ↔ e.scope check_7ec086671e9d_6.lead = .yes ∧
      e.subject check_7ec086671e9d_6.lead = .yes ∧ frameMatches check_7ec086671e9d_6 e = .yes ∧ e.excepted = .no ∧
      found check_7ec086671e9d_6 e true = true ∧ found check_7ec086671e9d_6 e false = false :=
  support_iff check_7ec086671e9d_6 e
example : tests check_7ec086671e9d_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第三十四条（节选）　历史文化街区、不可移动文物、历史建筑的合理利用应当充分挖掘和弘扬其文化内涵，支持开展文化创意、休闲旅游、文化研究、传统手工业、非物质文化遗产传播、文化体验、开办展馆和博物馆等特色经营活动或者公益活动。
主语或事项与履行记录
-/
def check_635bac02ae35_34 : Rule :=
  ⟨"历史文化街区、不可移动文物、历史建筑的合理利用", .subject, "应当充分挖掘和弘扬其文化内涵，支持开展文化创意、休闲旅游、文化研究、传统手工业、非物质文化遗产传播、文化体验、开办展馆和博物馆等特色经营活动或者公益活动"⟩
theorem rule_635bac02ae35_34 (e : Evidence) :
    review check_635bac02ae35_34 e = .supports ↔ e.scope check_635bac02ae35_34.lead = .yes ∧
      e.subject check_635bac02ae35_34.lead = .yes ∧ frameMatches check_635bac02ae35_34 e = .yes ∧ e.excepted = .no ∧
      found check_635bac02ae35_34 e true = true ∧ found check_635bac02ae35_34 e false = false :=
  support_iff check_635bac02ae35_34 e
example : tests check_635bac02ae35_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

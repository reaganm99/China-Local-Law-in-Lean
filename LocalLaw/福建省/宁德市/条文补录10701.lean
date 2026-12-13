import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第二十三条（节选）　市级新闻报刊、广播电台、电视台、新闻网站和民族工作重点县（市）广播电视台应当开设专题（专栏），开展畲族文化宣传，提高公众保护意识。
主语或事项与履行记录
-/
def check_d8a11a7b0d59_23 : Rule :=
  ⟨"市级新闻报刊、广播电台、电视台、新闻网站和民族工作重点县（市）广播电视台", .subject, "应当开设专题（专栏），开展畲族文化宣传，提高公众保护意识"⟩
theorem rule_d8a11a7b0d59_23 (e : Evidence) :
    review check_d8a11a7b0d59_23 e = .supports ↔ e.scope check_d8a11a7b0d59_23.lead = .yes ∧
      e.subject check_d8a11a7b0d59_23.lead = .yes ∧ frameMatches check_d8a11a7b0d59_23 e = .yes ∧ e.excepted = .no ∧
      found check_d8a11a7b0d59_23 e true = true ∧ found check_d8a11a7b0d59_23 e false = false :=
  support_iff check_d8a11a7b0d59_23 e
example : tests check_d8a11a7b0d59_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

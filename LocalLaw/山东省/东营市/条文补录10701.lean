import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第九条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_797c8ad1598d_9 : Rule :=
  ⟨"制定地方性法规", .subject, "应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_797c8ad1598d_9 (e : Evidence) :
    review check_797c8ad1598d_9 e = .supports ↔ e.scope check_797c8ad1598d_9.lead = .yes ∧
      e.subject check_797c8ad1598d_9.lead = .yes ∧ frameMatches check_797c8ad1598d_9 e = .yes ∧ e.excepted = .no ∧
      found check_797c8ad1598d_9 e true = true ∧ found check_797c8ad1598d_9 e false = false :=
  support_iff check_797c8ad1598d_9 e
example : tests check_797c8ad1598d_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第三十二条（节选）　黄河三角洲生态修复应当以自然恢复为主、自然恢复与人工修复相结合的方式，综合整治国土空间，修复退化生态系统，维护生态系统平衡，保障可持续发展。
主语或事项与履行记录
-/
def check_5658314f30bb_32 : Rule :=
  ⟨"黄河三角洲生态修复", .subject, "应当以自然恢复为主、自然恢复与人工修复相结合的方式，综合整治国土空间，修复退化生态系统，维护生态系统平衡，保障可持续发展"⟩
theorem rule_5658314f30bb_32 (e : Evidence) :
    review check_5658314f30bb_32 e = .supports ↔ e.scope check_5658314f30bb_32.lead = .yes ∧
      e.subject check_5658314f30bb_32.lead = .yes ∧ frameMatches check_5658314f30bb_32 e = .yes ∧ e.excepted = .no ∧
      found check_5658314f30bb_32 e true = true ∧ found check_5658314f30bb_32 e false = false :=
  support_iff check_5658314f30bb_32 e
example : tests check_5658314f30bb_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第七十一条（节选）　代表大会通过的法规和决议、决定，发布的公告，以及关于法规草案的说明、审议结果的报告等，应当及时在市级主要新闻媒体、常务委员会公报和忻州人大网刊载。
明确要求的主语或事项与履行记录
-/
def check_7984eee300de_71 : Rule :=
  ⟨"代表大会通过的法规和决议、决定，发布的公告，以及关于法规草案的说明、审议结果的报告等，", .subject, "应当及时在市级主要新闻媒体、常务委员会公报和忻州人大网刊载"⟩
theorem rule_7984eee300de_71 (e : Evidence) :
    review check_7984eee300de_71 e = .supports ↔ e.scope check_7984eee300de_71.lead = .yes ∧
      e.subject check_7984eee300de_71.lead = .yes ∧ frameMatches check_7984eee300de_71 e = .yes ∧ e.excepted = .no ∧
      found check_7984eee300de_71 e true = true ∧ found check_7984eee300de_71 e false = false :=
  support_iff check_7984eee300de_71 e
example : tests check_7984eee300de_71 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第十七条（节选）　120急救（指挥）中心和急救网络医院开展院前医疗急救应当遵守医疗卫生管理法律、法规、规章、技术操作规范和诊疗指南。
明确要求的主语或事项与履行记录
-/
def check_83b81b3316f7_17 : Rule :=
  ⟨"120急救（指挥）中心和急救网络医院开展院前医疗急救", .subject, "应当遵守医疗卫生管理法律、法规、规章、技术操作规范和诊疗指南"⟩
theorem rule_83b81b3316f7_17 (e : Evidence) :
    review check_83b81b3316f7_17 e = .supports ↔ e.scope check_83b81b3316f7_17.lead = .yes ∧
      e.subject check_83b81b3316f7_17.lead = .yes ∧ frameMatches check_83b81b3316f7_17 e = .yes ∧ e.excepted = .no ∧
      found check_83b81b3316f7_17 e true = true ∧ found check_83b81b3316f7_17 e false = false :=
  support_iff check_83b81b3316f7_17 e
example : tests check_83b81b3316f7_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

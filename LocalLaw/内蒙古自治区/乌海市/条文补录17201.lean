import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第二十四条（节选）　生态绿化用水户应当开展绿化浇灌系统节水诊断，优化绿化灌溉模式，对绿化用水设施加强管理维护，防止跑水、漏水或取作他用。
明确要求的主语或事项与履行记录
-/
def check_8e3948ef8961_24 : Rule :=
  ⟨"生态绿化用水户", .subject, "应当开展绿化浇灌系统节水诊断，优化绿化灌溉模式，对绿化用水设施加强管理维护，防止跑水、漏水或取作他用"⟩
theorem rule_8e3948ef8961_24 (e : Evidence) :
    review check_8e3948ef8961_24 e = .supports ↔ e.scope check_8e3948ef8961_24.lead = .yes ∧
      e.subject check_8e3948ef8961_24.lead = .yes ∧ frameMatches check_8e3948ef8961_24 e = .yes ∧ e.excepted = .no ∧
      found check_8e3948ef8961_24 e true = true ∧ found check_8e3948ef8961_24 e false = false :=
  support_iff check_8e3948ef8961_24 e
example : tests check_8e3948ef8961_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

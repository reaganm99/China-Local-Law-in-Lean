import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第十八条（节选）　中心城区的城市道路两侧和重点区域建（构）筑物临街一侧需要设置隔离设施的，应当根据需要与可能，采用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界。
明确要求的前件与履行记录
-/
def check_e4f9fb83b21e_18 : Rule :=
  ⟨"中心城区的城市道路两侧和重点区域建（构）筑物临街一侧需要设置隔离设施的，", .condition, "应当根据需要与可能，采用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界"⟩
theorem rule_e4f9fb83b21e_18 (e : Evidence) :
    review check_e4f9fb83b21e_18 e = .supports ↔ e.scope check_e4f9fb83b21e_18.lead = .yes ∧
      e.subject check_e4f9fb83b21e_18.lead = .yes ∧ frameMatches check_e4f9fb83b21e_18 e = .yes ∧ e.excepted = .no ∧
      found check_e4f9fb83b21e_18 e true = true ∧ found check_e4f9fb83b21e_18 e false = false :=
  support_iff check_e4f9fb83b21e_18 e
example : tests check_e4f9fb83b21e_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement

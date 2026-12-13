import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当根据上级森林火灾应急预案制定本级森林火灾应急处置办法。
明确要求的主语或事项与履行记录
-/
def check_dc6d3b0dbf17_8 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", .subject, "应当根据上级森林火灾应急预案制定本级森林火灾应急处置办法"⟩
theorem rule_dc6d3b0dbf17_8 (e : Evidence) :
    review check_dc6d3b0dbf17_8 e = .supports ↔ e.scope check_dc6d3b0dbf17_8.lead = .yes ∧
      e.subject check_dc6d3b0dbf17_8.lead = .yes ∧ frameMatches check_dc6d3b0dbf17_8 e = .yes ∧ e.excepted = .no ∧
      found check_dc6d3b0dbf17_8 e true = true ∧ found check_dc6d3b0dbf17_8 e false = false :=
  support_iff check_dc6d3b0dbf17_8 e
example : tests check_dc6d3b0dbf17_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

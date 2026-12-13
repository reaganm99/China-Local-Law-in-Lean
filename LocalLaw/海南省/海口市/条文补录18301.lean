import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第十七条（节选）　管道燃气用户变更用户名称、扩大用气范围、改变燃气用途和安装、改装、拆迁固定的燃气设施、管线、调压装置、计量表具时，应向管道燃气经营企业申请办理有关手续。
单字义务词与办理场合与履行记录
-/
def check_a85441047056_17 : Rule :=
  ⟨"管道燃气用户变更用户名称、扩大用气范围、改变燃气用途和安装、改装、拆迁固定的燃气设施、管线、调压装置、计量表具时，", .event, "应向管道燃气经营企业申请办理有关手续"⟩
theorem rule_a85441047056_17 (e : Evidence) :
    review check_a85441047056_17 e = .supports ↔ e.scope check_a85441047056_17.lead = .yes ∧
      e.subject check_a85441047056_17.lead = .yes ∧ frameMatches check_a85441047056_17 e = .yes ∧ e.excepted = .no ∧
      found check_a85441047056_17 e true = true ∧ found check_a85441047056_17 e false = false :=
  support_iff check_a85441047056_17 e
example : tests check_a85441047056_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement

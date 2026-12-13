import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第五条（节选）　自治州、县（市）人民政府应当加强对河道管理工作的领导，将河道的保护与监督、规划与建设和防治水害工作所需经费，按照分级管理原则，列入年度财政预算。
主语或事项与履行记录
-/
def check_9f296c1890c0_5 : Rule :=
  ⟨"自治州、县（市）人民政府", .subject, "应当加强对河道管理工作的领导，将河道的保护与监督、规划与建设和防治水害工作所需经费，按照分级管理原则，列入年度财政预算"⟩
theorem rule_9f296c1890c0_5 (e : Evidence) :
    review check_9f296c1890c0_5 e = .supports ↔ e.scope check_9f296c1890c0_5.lead = .yes ∧
      e.subject check_9f296c1890c0_5.lead = .yes ∧ frameMatches check_9f296c1890c0_5 e = .yes ∧ e.excepted = .no ∧
      found check_9f296c1890c0_5 e true = true ∧ found check_9f296c1890c0_5 e false = false :=
  support_iff check_9f296c1890c0_5 e
example : tests check_9f296c1890c0_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

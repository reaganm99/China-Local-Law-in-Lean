import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四十八条（节选）　享受失业保险待遇的失业人员，应当接受公共就业服务机构提供的职业介绍、就业培训等服务和参加社区公益性活动。
主语或事项与履行记录
-/
def check_b038cac912cf_48 : Rule :=
  ⟨"享受失业保险待遇的失业人员，", .subject, "应当接受公共就业服务机构提供的职业介绍、就业培训等服务和参加社区公益性活动"⟩
theorem rule_b038cac912cf_48 (e : Evidence) :
    review check_b038cac912cf_48 e = .supports ↔ e.scope check_b038cac912cf_48.lead = .yes ∧
      e.subject check_b038cac912cf_48.lead = .yes ∧ frameMatches check_b038cac912cf_48 e = .yes ∧ e.excepted = .no ∧
      found check_b038cac912cf_48 e true = true ∧ found check_b038cac912cf_48 e false = false :=
  support_iff check_b038cac912cf_48 e
example : tests check_b038cac912cf_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

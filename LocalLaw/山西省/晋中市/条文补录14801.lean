import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二十三条（节选）　规划和建设中小学校、幼儿园，应当预留家长接送区和临时停车区。
主语或事项与履行记录
-/
def check_0515e26b9ec8_23 : Rule :=
  ⟨"规划和建设中小学校、幼儿园，", .subject, "应当预留家长接送区和临时停车区"⟩
theorem rule_0515e26b9ec8_23 (e : Evidence) :
    review check_0515e26b9ec8_23 e = .supports ↔ e.scope check_0515e26b9ec8_23.lead = .yes ∧
      e.subject check_0515e26b9ec8_23.lead = .yes ∧ frameMatches check_0515e26b9ec8_23 e = .yes ∧ e.excepted = .no ∧
      found check_0515e26b9ec8_23 e true = true ∧ found check_0515e26b9ec8_23 e false = false :=
  support_iff check_0515e26b9ec8_23 e
example : tests check_0515e26b9ec8_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

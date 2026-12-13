import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三十五条（节选）　应急管理部门、风景名胜区管委会应当会同有关部门，加强风景名胜区应急管理工作，结合风景名胜区内广场及绿地，依法设置避难场所。
明确要求的主语或事项与履行记录
-/
def check_d20a6d265fb1_35 : Rule :=
  ⟨"应急管理部门、风景名胜区管委会", .subject, "应当会同有关部门，加强风景名胜区应急管理工作，结合风景名胜区内广场及绿地，依法设置避难场所"⟩
theorem rule_d20a6d265fb1_35 (e : Evidence) :
    review check_d20a6d265fb1_35 e = .supports ↔ e.scope check_d20a6d265fb1_35.lead = .yes ∧
      e.subject check_d20a6d265fb1_35.lead = .yes ∧ frameMatches check_d20a6d265fb1_35 e = .yes ∧ e.excepted = .no ∧
      found check_d20a6d265fb1_35 e true = true ∧ found check_d20a6d265fb1_35 e false = false :=
  support_iff check_d20a6d265fb1_35 e
example : tests check_d20a6d265fb1_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

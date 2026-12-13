import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第二十四条（节选）　恐龙地质遗迹类自然保护区的撤销及其性质、范围、界线的调整或者改变，应当经原批准建立该自然保护区的人民政府批准。
主语或事项与履行记录
-/
def check_ba3344b437b2_24 : Rule :=
  ⟨"恐龙地质遗迹类自然保护区的撤销及其性质、范围、界线的调整或者改变，", .subject, "应当经原批准建立该自然保护区的人民政府批准"⟩
theorem rule_ba3344b437b2_24 (e : Evidence) :
    review check_ba3344b437b2_24 e = .supports ↔ e.scope check_ba3344b437b2_24.lead = .yes ∧
      e.subject check_ba3344b437b2_24.lead = .yes ∧ frameMatches check_ba3344b437b2_24 e = .yes ∧ e.excepted = .no ∧
      found check_ba3344b437b2_24 e true = true ∧ found check_ba3344b437b2_24 e false = false :=
  support_iff check_ba3344b437b2_24 e
example : tests check_ba3344b437b2_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第十二条（节选）　列入保护名录的革命旧址，应当注明负责具体保护工作的行政主管部门。
主语或事项与履行记录
-/
def check_3639ae57cd04_12 : Rule :=
  ⟨"列入保护名录的革命旧址，", .subject, "应当注明负责具体保护工作的行政主管部门"⟩
theorem rule_3639ae57cd04_12 (e : Evidence) :
    review check_3639ae57cd04_12 e = .supports ↔ e.scope check_3639ae57cd04_12.lead = .yes ∧
      e.subject check_3639ae57cd04_12.lead = .yes ∧ frameMatches check_3639ae57cd04_12 e = .yes ∧ e.excepted = .no ∧
      found check_3639ae57cd04_12 e true = true ∧ found check_3639ae57cd04_12 e false = false :=
  support_iff check_3639ae57cd04_12 e
example : tests check_3639ae57cd04_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

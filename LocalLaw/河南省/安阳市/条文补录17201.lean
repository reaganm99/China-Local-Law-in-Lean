import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第十二条（节选）　临街建筑物、构筑物的隔离设施，应当选用透景围墙或者绿篱、花坛、花池、栅栏等，并保持整洁。
明确要求的主语或事项与履行记录
-/
def check_9c84fe52b9f0_12 : Rule :=
  ⟨"临街建筑物、构筑物的隔离设施，", .subject, "应当选用透景围墙或者绿篱、花坛、花池、栅栏等，并保持整洁"⟩
theorem rule_9c84fe52b9f0_12 (e : Evidence) :
    review check_9c84fe52b9f0_12 e = .supports ↔ e.scope check_9c84fe52b9f0_12.lead = .yes ∧
      e.subject check_9c84fe52b9f0_12.lead = .yes ∧ frameMatches check_9c84fe52b9f0_12 e = .yes ∧ e.excepted = .no ∧
      found check_9c84fe52b9f0_12 e true = true ∧ found check_9c84fe52b9f0_12 e false = false :=
  support_iff check_9c84fe52b9f0_12 e
example : tests check_9c84fe52b9f0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第二十三条（节选）　学校、幼儿园、医院、机场、车站、公园、大型商场、重点文物保护单位等应当按照有关规定和标准配备安保人员以及物防和技防设施设备，制定应急处置方案，定期组织演练。
明确要求的主语或事项与履行记录
-/
def check_04113739a785_23 : Rule :=
  ⟨"学校、幼儿园、医院、机场、车站、公园、大型商场、重点文物保护单位等", .subject, "应当按照有关规定和标准配备安保人员以及物防和技防设施设备，制定应急处置方案，定期组织演练"⟩
theorem rule_04113739a785_23 (e : Evidence) :
    review check_04113739a785_23 e = .supports ↔ e.scope check_04113739a785_23.lead = .yes ∧
      e.subject check_04113739a785_23.lead = .yes ∧ frameMatches check_04113739a785_23 e = .yes ∧ e.excepted = .no ∧
      found check_04113739a785_23 e true = true ∧ found check_04113739a785_23 e false = false :=
  support_iff check_04113739a785_23 e
example : tests check_04113739a785_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第五十九条（节选）　市、县（区）、乡（镇）人民政府和自然资源行政主管部门应加强工作协调，实现城乡规划管理信息共享，建立工作联动机制，依法进行城乡规划编制、审批、实施、修改的监督检查。
单字义务词与主语或事项与履行记录
-/
def check_e7117aa80d4e_59 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府和自然资源行政主管部门", .subject, "应加强工作协调，实现城乡规划管理信息共享，建立工作联动机制，依法进行城乡规划编制、审批、实施、修改的监督检查"⟩
theorem rule_e7117aa80d4e_59 (e : Evidence) :
    review check_e7117aa80d4e_59 e = .supports ↔ e.scope check_e7117aa80d4e_59.lead = .yes ∧
      e.subject check_e7117aa80d4e_59.lead = .yes ∧ frameMatches check_e7117aa80d4e_59 e = .yes ∧ e.excepted = .no ∧
      found check_e7117aa80d4e_59 e true = true ∧ found check_e7117aa80d4e_59 e false = false :=
  support_iff check_e7117aa80d4e_59 e
example : tests check_e7117aa80d4e_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第十三条（节选）　水利工程管理范围内的土地应向土地管理部门申领《土地使用证》。
单字义务词与主语或事项与履行记录
-/
def check_f6f1d07f3e52_13 : Rule :=
  ⟨"水利工程管理范围内的土地", .subject, "应向土地管理部门申领《土地使用证》"⟩
theorem rule_f6f1d07f3e52_13 (e : Evidence) :
    review check_f6f1d07f3e52_13 e = .supports ↔ e.scope check_f6f1d07f3e52_13.lead = .yes ∧
      e.subject check_f6f1d07f3e52_13.lead = .yes ∧ frameMatches check_f6f1d07f3e52_13 e = .yes ∧ e.excepted = .no ∧
      found check_f6f1d07f3e52_13 e true = true ∧ found check_f6f1d07f3e52_13 e false = false :=
  support_iff check_f6f1d07f3e52_13 e
example : tests check_f6f1d07f3e52_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第六十一条（节选）　业主产生的建筑垃圾等非生活垃圾应自行做到日产日清；
单字义务词与主语或事项与履行记录
-/
def check_6ce3c5d2fad8_61 : Rule :=
  ⟨"业主产生的建筑垃圾等非生活垃圾", .subject, "应自行做到日产日清"⟩
theorem rule_6ce3c5d2fad8_61 (e : Evidence) :
    review check_6ce3c5d2fad8_61 e = .supports ↔ e.scope check_6ce3c5d2fad8_61.lead = .yes ∧
      e.subject check_6ce3c5d2fad8_61.lead = .yes ∧ frameMatches check_6ce3c5d2fad8_61 e = .yes ∧ e.excepted = .no ∧
      found check_6ce3c5d2fad8_61 e true = true ∧ found check_6ce3c5d2fad8_61 e false = false :=
  support_iff check_6ce3c5d2fad8_61 e
example : tests check_6ce3c5d2fad8_61 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

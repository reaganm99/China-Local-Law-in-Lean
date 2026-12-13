import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第四十六条（节选）　物业共有部分的经营收益及其使用情况应当每半年公布一次。
主语或事项与履行记录
-/
def check_da7643d3e17b_46 : Rule :=
  ⟨"物业共有部分的经营收益及其使用情况", .subject, "应当每半年公布一次"⟩
theorem rule_da7643d3e17b_46 (e : Evidence) :
    review check_da7643d3e17b_46 e = .supports ↔ e.scope check_da7643d3e17b_46.lead = .yes ∧
      e.subject check_da7643d3e17b_46.lead = .yes ∧ frameMatches check_da7643d3e17b_46 e = .yes ∧ e.excepted = .no ∧
      found check_da7643d3e17b_46 e true = true ∧ found check_da7643d3e17b_46 e false = false :=
  support_iff check_da7643d3e17b_46 e
example : tests check_da7643d3e17b_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第十一条（节选）　新建、改建、扩建公共建筑、商业街区、居住区、旅游区、大（中）型建筑等建设项目，建设单位应当按照建设项目停车位配建指标和相关设计方案配建、增建停车场。
主语或事项与履行记录
-/
def check_eda5b6702c72_11 : Rule :=
  ⟨"新建、改建、扩建公共建筑、商业街区、居住区、旅游区、大（中）型建筑等建设项目，建设单位", .subject, "应当按照建设项目停车位配建指标和相关设计方案配建、增建停车场"⟩
theorem rule_eda5b6702c72_11 (e : Evidence) :
    review check_eda5b6702c72_11 e = .supports ↔ e.scope check_eda5b6702c72_11.lead = .yes ∧
      e.subject check_eda5b6702c72_11.lead = .yes ∧ frameMatches check_eda5b6702c72_11 e = .yes ∧ e.excepted = .no ∧
      found check_eda5b6702c72_11 e true = true ∧ found check_eda5b6702c72_11 e false = false :=
  support_iff check_eda5b6702c72_11 e
example : tests check_eda5b6702c72_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第二十五条（节选）　敷设各类管线应当避让现有树木，按照有关技术规范保持安全净距。
主语或事项与履行记录
-/
def check_9a0586dae762_25 : Rule :=
  ⟨"敷设各类管线", .subject, "应当避让现有树木，按照有关技术规范保持安全净距"⟩
theorem rule_9a0586dae762_25 (e : Evidence) :
    review check_9a0586dae762_25 e = .supports ↔ e.scope check_9a0586dae762_25.lead = .yes ∧
      e.subject check_9a0586dae762_25.lead = .yes ∧ frameMatches check_9a0586dae762_25 e = .yes ∧ e.excepted = .no ∧
      found check_9a0586dae762_25 e true = true ∧ found check_9a0586dae762_25 e false = false :=
  support_iff check_9a0586dae762_25 e
example : tests check_9a0586dae762_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第二十九条（节选）　市、县（市、区）精神文明建设指导委员会及其办事机构应当在文明行为促进工作中，充分利用孝文化资源优势，挖掘孝文化时代内涵，传承和弘扬孝文化，推动形成孝老爱亲、崇德向善的社会风尚。
主语或事项与履行记录
-/
def check_f8042fac423a_29 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会及其办事机构", .subject, "应当在文明行为促进工作中，充分利用孝文化资源优势，挖掘孝文化时代内涵，传承和弘扬孝文化，推动形成孝老爱亲、崇德向善的社会风尚"⟩
theorem rule_f8042fac423a_29 (e : Evidence) :
    review check_f8042fac423a_29 e = .supports ↔ e.scope check_f8042fac423a_29.lead = .yes ∧
      e.subject check_f8042fac423a_29.lead = .yes ∧ frameMatches check_f8042fac423a_29 e = .yes ∧ e.excepted = .no ∧
      found check_f8042fac423a_29 e true = true ∧ found check_f8042fac423a_29 e false = false :=
  support_iff check_f8042fac423a_29 e
example : tests check_f8042fac423a_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

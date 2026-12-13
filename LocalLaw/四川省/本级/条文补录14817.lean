import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第六条（节选）　企业接受政府专项资金资助的技术创新项目，应当接受政府对该项目的监管。
主语或事项与履行记录
-/
def check_6672fb9fa0a5_6 : Rule :=
  ⟨"企业接受政府专项资金资助的技术创新项目，", .subject, "应当接受政府对该项目的监管"⟩
theorem rule_6672fb9fa0a5_6 (e : Evidence) :
    review check_6672fb9fa0a5_6 e = .supports ↔ e.scope check_6672fb9fa0a5_6.lead = .yes ∧
      e.subject check_6672fb9fa0a5_6.lead = .yes ∧ frameMatches check_6672fb9fa0a5_6 e = .yes ∧ e.excepted = .no ∧
      found check_6672fb9fa0a5_6 e true = true ∧ found check_6672fb9fa0a5_6 e false = false :=
  support_iff check_6672fb9fa0a5_6 e
example : tests check_6672fb9fa0a5_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三十八条（节选）　各类基础设施、公共设施、重大建设项目的选址布局，应当符合城镇体系规划和有关城市、镇的总体规划。
主语或事项与履行记录
-/
def check_8797dac80494_38 : Rule :=
  ⟨"各类基础设施、公共设施、重大建设项目的选址布局，", .subject, "应当符合城镇体系规划和有关城市、镇的总体规划"⟩
theorem rule_8797dac80494_38 (e : Evidence) :
    review check_8797dac80494_38 e = .supports ↔ e.scope check_8797dac80494_38.lead = .yes ∧
      e.subject check_8797dac80494_38.lead = .yes ∧ frameMatches check_8797dac80494_38 e = .yes ∧ e.excepted = .no ∧
      found check_8797dac80494_38 e true = true ∧ found check_8797dac80494_38 e false = false :=
  support_iff check_8797dac80494_38 e
example : tests check_8797dac80494_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十九条（节选）　电气设备的金属外壳，应当按照技术标准采取安全保护措施。
主语或事项与履行记录
-/
def check_57de30009e03_39 : Rule :=
  ⟨"电气设备的金属外壳，", .subject, "应当按照技术标准采取安全保护措施"⟩
theorem rule_57de30009e03_39 (e : Evidence) :
    review check_57de30009e03_39 e = .supports ↔ e.scope check_57de30009e03_39.lead = .yes ∧
      e.subject check_57de30009e03_39.lead = .yes ∧ frameMatches check_57de30009e03_39 e = .yes ∧ e.excepted = .no ∧
      found check_57de30009e03_39 e true = true ∧ found check_57de30009e03_39 e false = false :=
  support_iff check_57de30009e03_39 e
example : tests check_57de30009e03_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

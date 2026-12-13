import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第三十九条（节选）　生态环境、畜牧水产和水行政等部门在职责范围内履行监督管理职责，应当检查河流、湖泊、水库池塘等的农业水污染情况，即时制止污染行为，采取措施防止水污染的再次发生。
主语或事项与履行记录
-/
def check_9dc5c5065217_39 : Rule :=
  ⟨"生态环境、畜牧水产和水行政等部门在职责范围内履行监督管理职责，", .subject, "应当检查河流、湖泊、水库池塘等的农业水污染情况，即时制止污染行为，采取措施防止水污染的再次发生"⟩
theorem rule_9dc5c5065217_39 (e : Evidence) :
    review check_9dc5c5065217_39 e = .supports ↔ e.scope check_9dc5c5065217_39.lead = .yes ∧
      e.subject check_9dc5c5065217_39.lead = .yes ∧ frameMatches check_9dc5c5065217_39 e = .yes ∧ e.excepted = .no ∧
      found check_9dc5c5065217_39 e true = true ∧ found check_9dc5c5065217_39 e false = false :=
  support_iff check_9dc5c5065217_39 e
example : tests check_9dc5c5065217_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第七条（节选）　环城公园的保护、建设、利用和管理，应当符合环城公园规划。
主语或事项与履行记录
-/
def check_f0ff3d26269a_7 : Rule :=
  ⟨"环城公园的保护、建设、利用和管理，", .subject, "应当符合环城公园规划"⟩
theorem rule_f0ff3d26269a_7 (e : Evidence) :
    review check_f0ff3d26269a_7 e = .supports ↔ e.scope check_f0ff3d26269a_7.lead = .yes ∧
      e.subject check_f0ff3d26269a_7.lead = .yes ∧ frameMatches check_f0ff3d26269a_7 e = .yes ∧ e.excepted = .no ∧
      found check_f0ff3d26269a_7 e true = true ∧ found check_f0ff3d26269a_7 e false = false :=
  support_iff check_f0ff3d26269a_7 e
example : tests check_f0ff3d26269a_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第六条（节选）　新闻、出版、广播、电视等有关单位和媒体，应当加强道路交通安全法律、法规的宣传，播发道路交通安全管理信息，引导公众积极维护交通安全。
主语或事项与履行记录
-/
def check_c8b59d605363_6 : Rule :=
  ⟨"新闻、出版、广播、电视等有关单位和媒体，", .subject, "应当加强道路交通安全法律、法规的宣传，播发道路交通安全管理信息，引导公众积极维护交通安全"⟩
theorem rule_c8b59d605363_6 (e : Evidence) :
    review check_c8b59d605363_6 e = .supports ↔ e.scope check_c8b59d605363_6.lead = .yes ∧
      e.subject check_c8b59d605363_6.lead = .yes ∧ frameMatches check_c8b59d605363_6 e = .yes ∧ e.excepted = .no ∧
      found check_c8b59d605363_6 e true = true ∧ found check_c8b59d605363_6 e false = false :=
  support_iff check_c8b59d605363_6 e
example : tests check_c8b59d605363_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

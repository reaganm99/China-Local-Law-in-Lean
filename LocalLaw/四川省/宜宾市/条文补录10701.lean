import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第二十四条（节选）　敷设非金属管线的地下管线工程，应当同步布设示踪装置、金属标识、电子标签等辅助探测装置。
主语或事项与履行记录
-/
def check_5791222809b9_24 : Rule :=
  ⟨"敷设非金属管线的地下管线工程，", .subject, "应当同步布设示踪装置、金属标识、电子标签等辅助探测装置"⟩
theorem rule_5791222809b9_24 (e : Evidence) :
    review check_5791222809b9_24 e = .supports ↔ e.scope check_5791222809b9_24.lead = .yes ∧
      e.subject check_5791222809b9_24.lead = .yes ∧ frameMatches check_5791222809b9_24 e = .yes ∧ e.excepted = .no ∧
      found check_5791222809b9_24 e true = true ∧ found check_5791222809b9_24 e false = false :=
  support_iff check_5791222809b9_24 e
example : tests check_5791222809b9_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第三十五条（节选）　功能突出、需要永久保留的山体植被、公园、湿地、生态廊道等城镇绿地，应当作为重点绿地进行保护。
主语或事项与履行记录
-/
def check_861b96fa9ff0_35 : Rule :=
  ⟨"功能突出、需要永久保留的山体植被、公园、湿地、生态廊道等城镇绿地，", .subject, "应当作为重点绿地进行保护"⟩
theorem rule_861b96fa9ff0_35 (e : Evidence) :
    review check_861b96fa9ff0_35 e = .supports ↔ e.scope check_861b96fa9ff0_35.lead = .yes ∧
      e.subject check_861b96fa9ff0_35.lead = .yes ∧ frameMatches check_861b96fa9ff0_35 e = .yes ∧ e.excepted = .no ∧
      found check_861b96fa9ff0_35 e true = true ∧ found check_861b96fa9ff0_35 e false = false :=
  support_iff check_861b96fa9ff0_35 e
example : tests check_861b96fa9ff0_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第十五条（节选）　李庄古镇保护范围内已建成的妨碍视线通廊的多层、高层建（构）筑物和破坏历史风貌的建（构）筑物，应当依法有计划予以降层改造或者拆除。
主语或事项与履行记录
-/
def check_d25f127fa427_15 : Rule :=
  ⟨"李庄古镇保护范围内已建成的妨碍视线通廊的多层、高层建（构）筑物和破坏历史风貌的建（构）筑物，", .subject, "应当依法有计划予以降层改造或者拆除"⟩
theorem rule_d25f127fa427_15 (e : Evidence) :
    review check_d25f127fa427_15 e = .supports ↔ e.scope check_d25f127fa427_15.lead = .yes ∧
      e.subject check_d25f127fa427_15.lead = .yes ∧ frameMatches check_d25f127fa427_15 e = .yes ∧ e.excepted = .no ∧
      found check_d25f127fa427_15 e true = true ∧ found check_d25f127fa427_15 e false = false :=
  support_iff check_d25f127fa427_15 e
example : tests check_d25f127fa427_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第十四条（节选）　翠屏山内应当限制工程建设。
主语或事项与履行记录
-/
def check_17c773133541_14 : Rule :=
  ⟨"翠屏山内", .subject, "应当限制工程建设"⟩
theorem rule_17c773133541_14 (e : Evidence) :
    review check_17c773133541_14 e = .supports ↔ e.scope check_17c773133541_14.lead = .yes ∧
      e.subject check_17c773133541_14.lead = .yes ∧ frameMatches check_17c773133541_14 e = .yes ∧ e.excepted = .no ∧
      found check_17c773133541_14 e true = true ∧ found check_17c773133541_14 e false = false :=
  support_iff check_17c773133541_14 e
example : tests check_17c773133541_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第十七条（节选）　传统村落保护发展规划的编制，应当与国土空间规划、村庄规划及其他专项规划相互衔接，处理好保护和发展的关系，合理安排村（居）民住宅建设用地。
主语或事项与履行记录
-/
def check_26db3c0682d0_17 : Rule :=
  ⟨"传统村落保护发展规划的编制，", .subject, "应当与国土空间规划、村庄规划及其他专项规划相互衔接，处理好保护和发展的关系，合理安排村（居）民住宅建设用地"⟩
theorem rule_26db3c0682d0_17 (e : Evidence) :
    review check_26db3c0682d0_17 e = .supports ↔ e.scope check_26db3c0682d0_17.lead = .yes ∧
      e.subject check_26db3c0682d0_17.lead = .yes ∧ frameMatches check_26db3c0682d0_17 e = .yes ∧ e.excepted = .no ∧
      found check_26db3c0682d0_17 e true = true ∧ found check_26db3c0682d0_17 e false = false :=
  support_iff check_26db3c0682d0_17 e
example : tests check_26db3c0682d0_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第十一条（节选）　农村地区公共充电网络应当与城市公共充电网络融合发展，促进充电基础设施在农村地区有效覆盖。
主语或事项与履行记录
-/
def check_3d6189a46710_11 : Rule :=
  ⟨"农村地区公共充电网络", .subject, "应当与城市公共充电网络融合发展，促进充电基础设施在农村地区有效覆盖"⟩
theorem rule_3d6189a46710_11 (e : Evidence) :
    review check_3d6189a46710_11 e = .supports ↔ e.scope check_3d6189a46710_11.lead = .yes ∧
      e.subject check_3d6189a46710_11.lead = .yes ∧ frameMatches check_3d6189a46710_11 e = .yes ∧ e.excepted = .no ∧
      found check_3d6189a46710_11 e true = true ∧ found check_3d6189a46710_11 e false = false :=
  support_iff check_3d6189a46710_11 e
example : tests check_3d6189a46710_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第十二条（节选）　制定、调整立法规划和立法计划，在通过前应当报经自治区人民代表大会常务委员会主任会议同意。
主语或事项与履行记录
-/
def check_625dff11d637_12 : Rule :=
  ⟨"制定、调整立法规划和立法计划，在通过前", .subject, "应当报经自治区人民代表大会常务委员会主任会议同意"⟩
theorem rule_625dff11d637_12 (e : Evidence) :
    review check_625dff11d637_12 e = .supports ↔ e.scope check_625dff11d637_12.lead = .yes ∧
      e.subject check_625dff11d637_12.lead = .yes ∧ frameMatches check_625dff11d637_12 e = .yes ∧ e.excepted = .no ∧
      found check_625dff11d637_12 e true = true ∧ found check_625dff11d637_12 e false = false :=
  support_iff check_625dff11d637_12 e
example : tests check_625dff11d637_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

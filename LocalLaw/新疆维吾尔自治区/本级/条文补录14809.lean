import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二十三条（节选）　被撤销监护人资格的加害人，应当依法继续承担相应的赡养、扶养、抚养等费用。
主语或事项与履行记录
-/
def check_52977c5b15ff_23 : Rule :=
  ⟨"被撤销监护人资格的加害人，", .subject, "应当依法继续承担相应的赡养、扶养、抚养等费用"⟩
theorem rule_52977c5b15ff_23 (e : Evidence) :
    review check_52977c5b15ff_23 e = .supports ↔ e.scope check_52977c5b15ff_23.lead = .yes ∧
      e.subject check_52977c5b15ff_23.lead = .yes ∧ frameMatches check_52977c5b15ff_23 e = .yes ∧ e.excepted = .no ∧
      found check_52977c5b15ff_23 e true = true ∧ found check_52977c5b15ff_23 e false = false :=
  support_iff check_52977c5b15ff_23 e
example : tests check_52977c5b15ff_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十八条（节选）　信息网络接入单位、服务提供者及上网场所应当依法履行安全管理责任。
主语或事项与履行记录
-/
def check_3daff42bd4b6_28 : Rule :=
  ⟨"信息网络接入单位、服务提供者及上网场所", .subject, "应当依法履行安全管理责任"⟩
theorem rule_3daff42bd4b6_28 (e : Evidence) :
    review check_3daff42bd4b6_28 e = .supports ↔ e.scope check_3daff42bd4b6_28.lead = .yes ∧
      e.subject check_3daff42bd4b6_28.lead = .yes ∧ frameMatches check_3daff42bd4b6_28 e = .yes ∧ e.excepted = .no ∧
      found check_3daff42bd4b6_28 e true = true ∧ found check_3daff42bd4b6_28 e false = false :=
  support_iff check_3daff42bd4b6_28 e
example : tests check_3daff42bd4b6_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第十八条（节选）　监管场所应当将艾滋病防治宣传教育纳入被监管人员出入监所教育、常规教育计划，采取多种形式保证被监管人员都能接受艾滋病防治知识教育。
主语或事项与履行记录
-/
def check_ff72401dd178_18 : Rule :=
  ⟨"监管场所", .subject, "应当将艾滋病防治宣传教育纳入被监管人员出入监所教育、常规教育计划，采取多种形式保证被监管人员都能接受艾滋病防治知识教育"⟩
theorem rule_ff72401dd178_18 (e : Evidence) :
    review check_ff72401dd178_18 e = .supports ↔ e.scope check_ff72401dd178_18.lead = .yes ∧
      e.subject check_ff72401dd178_18.lead = .yes ∧ frameMatches check_ff72401dd178_18 e = .yes ∧ e.excepted = .no ∧
      found check_ff72401dd178_18 e true = true ∧ found check_ff72401dd178_18 e false = false :=
  support_iff check_ff72401dd178_18 e
example : tests check_ff72401dd178_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

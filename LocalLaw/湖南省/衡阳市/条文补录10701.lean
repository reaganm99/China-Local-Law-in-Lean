import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第三条（节选）　制定地方性法规，应当遵循《中华人民共和国立法法》规定、原则和精神，坚持和发展全过程人民民主，保证宪法、法律、行政法规以及本省的省级地方性法规在本行政区域的遵守和执行。
主语或事项与履行记录
-/
def check_1085f4ddfce7_3 : Rule :=
  ⟨"制定地方性法规，", .subject, "应当遵循《中华人民共和国立法法》规定、原则和精神，坚持和发展全过程人民民主，保证宪法、法律、行政法规以及本省的省级地方性法规在本行政区域的遵守和执行"⟩
theorem rule_1085f4ddfce7_3 (e : Evidence) :
    review check_1085f4ddfce7_3 e = .supports ↔ e.scope check_1085f4ddfce7_3.lead = .yes ∧
      e.subject check_1085f4ddfce7_3.lead = .yes ∧ frameMatches check_1085f4ddfce7_3 e = .yes ∧ e.excepted = .no ∧
      found check_1085f4ddfce7_3 e true = true ∧ found check_1085f4ddfce7_3 e false = false :=
  support_iff check_1085f4ddfce7_3 e
example : tests check_1085f4ddfce7_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第二十二条（节选）　市、县（市、区）精神文明建设工作机构应当利用新时代文明实践中心（所、站、基地）开展文明宣传工作，通过报刊杂志、广播电视、网络媒体、广告设施等媒介，褒扬文明行为，加强舆论监督，推介先进典型，按照规定数量或者比例发布公益广告。
主语或事项与履行记录
-/
def check_5c08062ae83b_22 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构", .subject, "应当利用新时代文明实践中心（所、站、基地）开展文明宣传工作，通过报刊杂志、广播电视、网络媒体、广告设施等媒介，褒扬文明行为，加强舆论监督，推介先进典型，按照规定数量或者比例发布公益广告"⟩
theorem rule_5c08062ae83b_22 (e : Evidence) :
    review check_5c08062ae83b_22 e = .supports ↔ e.scope check_5c08062ae83b_22.lead = .yes ∧
      e.subject check_5c08062ae83b_22.lead = .yes ∧ frameMatches check_5c08062ae83b_22 e = .yes ∧ e.excepted = .no ∧
      found check_5c08062ae83b_22 e true = true ∧ found check_5c08062ae83b_22 e false = false :=
  support_iff check_5c08062ae83b_22 e
example : tests check_5c08062ae83b_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第二十三条（节选）　各级人民政府、街道办事处、村（居）民委员会应当利用公共图书馆、新时代文明实践中心（所、站、基地）、农家书屋，组织全民阅读活动，提高公民文明素养，提升衡阳文明形象。
主语或事项与履行记录
-/
def check_5c08062ae83b_23 : Rule :=
  ⟨"各级人民政府、街道办事处、村（居）民委员会", .subject, "应当利用公共图书馆、新时代文明实践中心（所、站、基地）、农家书屋，组织全民阅读活动，提高公民文明素养，提升衡阳文明形象"⟩
theorem rule_5c08062ae83b_23 (e : Evidence) :
    review check_5c08062ae83b_23 e = .supports ↔ e.scope check_5c08062ae83b_23.lead = .yes ∧
      e.subject check_5c08062ae83b_23.lead = .yes ∧ frameMatches check_5c08062ae83b_23 e = .yes ∧ e.excepted = .no ∧
      found check_5c08062ae83b_23 e true = true ∧ found check_5c08062ae83b_23 e false = false :=
  support_iff check_5c08062ae83b_23 e
example : tests check_5c08062ae83b_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

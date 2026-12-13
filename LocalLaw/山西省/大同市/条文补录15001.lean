import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第二十六条（节选）　市、县（区）人民政府对市再生资源回收体系建设规划确定的再生资源集散交易市场建设项目，应当在立项、建设用地、资金等方面给予扶持。
主语或事项与履行记录
-/
def check_b32ac3500a45_26 : Rule :=
  ⟨"市、县（区）人民政府对市再生资源回收体系建设规划确定的再生资源集散交易市场建设项目，", .subject, "应当在立项、建设用地、资金等方面给予扶持"⟩
theorem rule_b32ac3500a45_26 (e : Evidence) :
    review check_b32ac3500a45_26 e = .supports ↔ e.scope check_b32ac3500a45_26.lead = .yes ∧
      e.subject check_b32ac3500a45_26.lead = .yes ∧ frameMatches check_b32ac3500a45_26 e = .yes ∧ e.excepted = .no ∧
      found check_b32ac3500a45_26 e true = true ∧ found check_b32ac3500a45_26 e false = false :=
  support_iff check_b32ac3500a45_26 e
example : tests check_b32ac3500a45_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第七条（节选）　次深层、深层地下空间作为资源严格保护控制，在次深层、深层规划建设的重大地下设施，应当组织专业论证。
主语或事项与履行记录
-/
def check_d8950c058a24_7 : Rule :=
  ⟨"次深层、深层地下空间作为资源严格保护控制，在次深层、深层规划建设的重大地下设施，", .subject, "应当组织专业论证"⟩
theorem rule_d8950c058a24_7 (e : Evidence) :
    review check_d8950c058a24_7 e = .supports ↔ e.scope check_d8950c058a24_7.lead = .yes ∧
      e.subject check_d8950c058a24_7.lead = .yes ∧ frameMatches check_d8950c058a24_7 e = .yes ∧ e.excepted = .no ∧
      found check_d8950c058a24_7 e true = true ∧ found check_d8950c058a24_7 e false = false :=
  support_iff check_d8950c058a24_7 e
example : tests check_d8950c058a24_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

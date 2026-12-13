import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第三十三条（节选）　生产、使用、存储、排放有毒有害大气污染物的企业事业单位，应当实行环境风险管理，按规定建立环境风险预警体系，定期对排放口和周边环境进行监测，防范环境风险。
明确要求的主语或事项与履行记录
-/
def check_326ad5b7b7fa_33 : Rule :=
  ⟨"生产、使用、存储、排放有毒有害大气污染物的企业事业单位，", .subject, "应当实行环境风险管理，按规定建立环境风险预警体系，定期对排放口和周边环境进行监测，防范环境风险"⟩
theorem rule_326ad5b7b7fa_33 (e : Evidence) :
    review check_326ad5b7b7fa_33 e = .supports ↔ e.scope check_326ad5b7b7fa_33.lead = .yes ∧
      e.subject check_326ad5b7b7fa_33.lead = .yes ∧ frameMatches check_326ad5b7b7fa_33 e = .yes ∧ e.excepted = .no ∧
      found check_326ad5b7b7fa_33 e true = true ∧ found check_326ad5b7b7fa_33 e false = false :=
  support_iff check_326ad5b7b7fa_33 e
example : tests check_326ad5b7b7fa_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第三十条（节选）　综合保税区应当持续优化创新创业环境，吸引创新创业主体入驻，精准对接市场需求，提供保税加工、保税物流、保税服务等业务服务，开拓跨境电商、大宗商品进出口等新兴领域。
主语或事项与履行记录
-/
def check_ca920355f6b8_30 : Rule :=
  ⟨"综合保税区", .subject, "应当持续优化创新创业环境，吸引创新创业主体入驻，精准对接市场需求，提供保税加工、保税物流、保税服务等业务服务，开拓跨境电商、大宗商品进出口等新兴领域"⟩
theorem rule_ca920355f6b8_30 (e : Evidence) :
    review check_ca920355f6b8_30 e = .supports ↔ e.scope check_ca920355f6b8_30.lead = .yes ∧
      e.subject check_ca920355f6b8_30.lead = .yes ∧ frameMatches check_ca920355f6b8_30 e = .yes ∧ e.excepted = .no ∧
      found check_ca920355f6b8_30 e true = true ∧ found check_ca920355f6b8_30 e false = false :=
  support_iff check_ca920355f6b8_30 e
example : tests check_ca920355f6b8_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第六条（节选）　制定地方性法规应当从实际出发，丰富立法形式，并根据内容选择适当的立法体例。
主语或事项与履行记录
-/
def check_91a94061c1d1_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，丰富立法形式，并根据内容选择适当的立法体例"⟩
theorem rule_91a94061c1d1_6 (e : Evidence) :
    review check_91a94061c1d1_6 e = .supports ↔ e.scope check_91a94061c1d1_6.lead = .yes ∧
      e.subject check_91a94061c1d1_6.lead = .yes ∧ frameMatches check_91a94061c1d1_6 e = .yes ∧ e.excepted = .no ∧
      found check_91a94061c1d1_6 e true = true ∧ found check_91a94061c1d1_6 e false = false :=
  support_iff check_91a94061c1d1_6 e
example : tests check_91a94061c1d1_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

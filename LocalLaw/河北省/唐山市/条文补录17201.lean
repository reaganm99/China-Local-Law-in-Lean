import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三十条（节选）　市、县级人民政府规划和建设本辖区公共交通网络，应当兼顾全域旅游发展的需要，不断改善旅游交通运输环境，开通景区（点）公共交通线路，配套建设公共交通停车场（站）、交通标识和旅游集散站及其他交通设施；
明确要求的主语或事项与履行记录
-/
def check_7d91180beef9_30 : Rule :=
  ⟨"市、县级人民政府规划和建设本辖区公共交通网络，", .subject, "应当兼顾全域旅游发展的需要，不断改善旅游交通运输环境，开通景区（点）公共交通线路，配套建设公共交通停车场（站）、交通标识和旅游集散站及其他交通设施"⟩
theorem rule_7d91180beef9_30 (e : Evidence) :
    review check_7d91180beef9_30 e = .supports ↔ e.scope check_7d91180beef9_30.lead = .yes ∧
      e.subject check_7d91180beef9_30.lead = .yes ∧ frameMatches check_7d91180beef9_30 e = .yes ∧ e.excepted = .no ∧
      found check_7d91180beef9_30 e true = true ∧ found check_7d91180beef9_30 e false = false :=
  support_iff check_7d91180beef9_30 e
example : tests check_7d91180beef9_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四十一条（节选）　拟建、在建的住宅小区和人员密集场所，应当按照规定设置电动自行车、电动摩托车、电动汽车停放、充电场所，配置符合用电安全要求的充电设施，采取防火分隔措施。
主语或事项与履行记录
-/
def check_c72ecc48ed37_41 : Rule :=
  ⟨"拟建、在建的住宅小区和人员密集场所，", .subject, "应当按照规定设置电动自行车、电动摩托车、电动汽车停放、充电场所，配置符合用电安全要求的充电设施，采取防火分隔措施"⟩
theorem rule_c72ecc48ed37_41 (e : Evidence) :
    review check_c72ecc48ed37_41 e = .supports ↔ e.scope check_c72ecc48ed37_41.lead = .yes ∧
      e.subject check_c72ecc48ed37_41.lead = .yes ∧ frameMatches check_c72ecc48ed37_41 e = .yes ∧ e.excepted = .no ∧
      found check_c72ecc48ed37_41 e true = true ∧ found check_c72ecc48ed37_41 e false = false :=
  support_iff check_c72ecc48ed37_41 e
example : tests check_c72ecc48ed37_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二条（节选）　本自治区行政区域内的机关、团体、企业事业单位以及其他组织和公民，应当遵守本条例。
主语或事项与履行记录
-/
def check_64d571494e35_2 : Rule :=
  ⟨"本自治区行政区域内的机关、团体、企业事业单位以及其他组织和公民，", .subject, "应当遵守本条例"⟩
theorem rule_64d571494e35_2 (e : Evidence) :
    review check_64d571494e35_2 e = .supports ↔ e.scope check_64d571494e35_2.lead = .yes ∧
      e.subject check_64d571494e35_2.lead = .yes ∧ frameMatches check_64d571494e35_2 e = .yes ∧ e.excepted = .no ∧
      found check_64d571494e35_2 e true = true ∧ found check_64d571494e35_2 e false = false :=
  support_iff check_64d571494e35_2 e
example : tests check_64d571494e35_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

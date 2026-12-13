import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第二十六条（节选）　广播、电视、报刊、网络媒体、手机客户端和户外广告设施经营管理单位应当刊播公益广告，褒扬和宣传文明行为、先进人物事迹，依法依规曝光和批评不文明行为。
主语或事项与履行记录
-/
def check_b11a3c6d4e53_26 : Rule :=
  ⟨"广播、电视、报刊、网络媒体、手机客户端和户外广告设施经营管理单位", .subject, "应当刊播公益广告，褒扬和宣传文明行为、先进人物事迹，依法依规曝光和批评不文明行为"⟩
theorem rule_b11a3c6d4e53_26 (e : Evidence) :
    review check_b11a3c6d4e53_26 e = .supports ↔ e.scope check_b11a3c6d4e53_26.lead = .yes ∧
      e.subject check_b11a3c6d4e53_26.lead = .yes ∧ frameMatches check_b11a3c6d4e53_26 e = .yes ∧ e.excepted = .no ∧
      found check_b11a3c6d4e53_26 e true = true ∧ found check_b11a3c6d4e53_26 e false = false :=
  support_iff check_b11a3c6d4e53_26 e
example : tests check_b11a3c6d4e53_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第十二条（节选）　在铁山水库饮用水水源保护区内应当严格生产、生活垃圾和其他废弃物收集管理，合理设置垃圾收纳设施，定期集中收集，及时运出保护区范围进行无害化处理。
主语或事项与履行记录
-/
def check_827314f744c9_12 : Rule :=
  ⟨"在铁山水库饮用水水源保护区内", .subject, "应当严格生产、生活垃圾和其他废弃物收集管理，合理设置垃圾收纳设施，定期集中收集，及时运出保护区范围进行无害化处理"⟩
theorem rule_827314f744c9_12 (e : Evidence) :
    review check_827314f744c9_12 e = .supports ↔ e.scope check_827314f744c9_12.lead = .yes ∧
      e.subject check_827314f744c9_12.lead = .yes ∧ frameMatches check_827314f744c9_12 e = .yes ∧ e.excepted = .no ∧
      found check_827314f744c9_12 e true = true ∧ found check_827314f744c9_12 e false = false :=
  support_iff check_827314f744c9_12 e
example : tests check_827314f744c9_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

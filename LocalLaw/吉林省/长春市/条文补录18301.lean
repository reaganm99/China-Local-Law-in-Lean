import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十三条（节选）　市人民检察院检察长的辞职，须报经省人民检察院检察长提请省人民代表大会常务委员会批准。
单字义务词与主语或事项与履行记录
-/
def check_ca8334b4bb06_13 : Rule :=
  ⟨"市人民检察院检察长的辞职，", .subject, "须报经省人民检察院检察长提请省人民代表大会常务委员会批准"⟩
theorem rule_ca8334b4bb06_13 (e : Evidence) :
    review check_ca8334b4bb06_13 e = .supports ↔ e.scope check_ca8334b4bb06_13.lead = .yes ∧
      e.subject check_ca8334b4bb06_13.lead = .yes ∧ frameMatches check_ca8334b4bb06_13 e = .yes ∧ e.excepted = .no ∧
      found check_ca8334b4bb06_13 e true = true ∧ found check_ca8334b4bb06_13 e false = false :=
  support_iff check_ca8334b4bb06_13 e
example : tests check_ca8334b4bb06_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十四条（节选）　决定撤销市中级人民法院院长的职务，须报经省高级人民法院提请省人民代表大会常务委员会批准；
单字义务词与主语或事项与履行记录
-/
def check_ca8334b4bb06_14 : Rule :=
  ⟨"决定撤销市中级人民法院院长的职务，", .subject, "须报经省高级人民法院提请省人民代表大会常务委员会批准"⟩
theorem rule_ca8334b4bb06_14 (e : Evidence) :
    review check_ca8334b4bb06_14 e = .supports ↔ e.scope check_ca8334b4bb06_14.lead = .yes ∧
      e.subject check_ca8334b4bb06_14.lead = .yes ∧ frameMatches check_ca8334b4bb06_14 e = .yes ∧ e.excepted = .no ∧
      found check_ca8334b4bb06_14 e true = true ∧ found check_ca8334b4bb06_14 e false = false :=
  support_iff check_ca8334b4bb06_14 e
example : tests check_ca8334b4bb06_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第三条（节选）　凡在我市行政区域内从事农业技术推广服务活动均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_f2cfa542b52f_3 : Rule :=
  ⟨"凡在我市行政区域内从事农业技术推广服务活动均", .subject, "须遵守本条例"⟩
theorem rule_f2cfa542b52f_3 (e : Evidence) :
    review check_f2cfa542b52f_3 e = .supports ↔ e.scope check_f2cfa542b52f_3.lead = .yes ∧
      e.subject check_f2cfa542b52f_3.lead = .yes ∧ frameMatches check_f2cfa542b52f_3 e = .yes ∧ e.excepted = .no ∧
      found check_f2cfa542b52f_3 e true = true ∧ found check_f2cfa542b52f_3 e false = false :=
  support_iff check_f2cfa542b52f_3 e
example : tests check_f2cfa542b52f_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第三条（节选）　本市行政区域内从事农业机械管理、销售维修、经营服务、推广培训等活动的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_9a302beea501_3 : Rule :=
  ⟨"本市行政区域内从事农业机械管理、销售维修、经营服务、推广培训等活动的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_9a302beea501_3 (e : Evidence) :
    review check_9a302beea501_3 e = .supports ↔ e.scope check_9a302beea501_3.lead = .yes ∧
      e.subject check_9a302beea501_3.lead = .yes ∧ frameMatches check_9a302beea501_3 e = .yes ∧ e.excepted = .no ∧
      found check_9a302beea501_3 e true = true ∧ found check_9a302beea501_3 e false = false :=
  support_iff check_9a302beea501_3 e
example : tests check_9a302beea501_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

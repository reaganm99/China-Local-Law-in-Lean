import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第十二条（节选）　市、县（市、区）人民政府和工业园区管理机构应当深入实施绿色制造工程，推进绿色低碳工业园区建设，推动节能环保材料和新能源技术的研发和推广应用，组织开展园区资源集约和综合利用，推动循环化建设和改造，推进清洁生产，引导园区产业向绿色、低碳、循环方向发展。
主语或事项与履行记录
-/
def check_116f64bd05ae_12 : Rule :=
  ⟨"市、县（市、区）人民政府和工业园区管理机构", .subject, "应当深入实施绿色制造工程，推进绿色低碳工业园区建设，推动节能环保材料和新能源技术的研发和推广应用，组织开展园区资源集约和综合利用，推动循环化建设和改造，推进清洁生产，引导园区产业向绿色、低碳、循环方向发展"⟩
theorem rule_116f64bd05ae_12 (e : Evidence) :
    review check_116f64bd05ae_12 e = .supports ↔ e.scope check_116f64bd05ae_12.lead = .yes ∧
      e.subject check_116f64bd05ae_12.lead = .yes ∧ frameMatches check_116f64bd05ae_12 e = .yes ∧ e.excepted = .no ∧
      found check_116f64bd05ae_12 e true = true ∧ found check_116f64bd05ae_12 e false = false :=
  support_iff check_116f64bd05ae_12 e
example : tests check_116f64bd05ae_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十九条（节选）　市、县（市、区）人民政府和工业园区管理机构应当加强与粤港澳大湾区的交流合作，积极探索建立产业联动机制，推动市场规则衔接和政务服务协作，全面提升开放合作综合服务能力。
主语或事项与履行记录
-/
def check_116f64bd05ae_29 : Rule :=
  ⟨"市、县（市、区）人民政府和工业园区管理机构", .subject, "应当加强与粤港澳大湾区的交流合作，积极探索建立产业联动机制，推动市场规则衔接和政务服务协作，全面提升开放合作综合服务能力"⟩
theorem rule_116f64bd05ae_29 (e : Evidence) :
    review check_116f64bd05ae_29 e = .supports ↔ e.scope check_116f64bd05ae_29.lead = .yes ∧
      e.subject check_116f64bd05ae_29.lead = .yes ∧ frameMatches check_116f64bd05ae_29 e = .yes ∧ e.excepted = .no ∧
      found check_116f64bd05ae_29 e true = true ∧ found check_116f64bd05ae_29 e false = false :=
  support_iff check_116f64bd05ae_29 e
example : tests check_116f64bd05ae_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第二十九条（节选）　对需要取得施工许可的村庄建设工程，应当依法向住房和城乡建设主管部门申请领取施工许可证。
主语或事项与履行记录
-/
def check_598401ebae92_29 : Rule :=
  ⟨"对需要取得施工许可的村庄建设工程，", .subject, "应当依法向住房和城乡建设主管部门申请领取施工许可证"⟩
theorem rule_598401ebae92_29 (e : Evidence) :
    review check_598401ebae92_29 e = .supports ↔ e.scope check_598401ebae92_29.lead = .yes ∧
      e.subject check_598401ebae92_29.lead = .yes ∧ frameMatches check_598401ebae92_29 e = .yes ∧ e.excepted = .no ∧
      found check_598401ebae92_29 e true = true ∧ found check_598401ebae92_29 e false = false :=
  support_iff check_598401ebae92_29 e
example : tests check_598401ebae92_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第二十二条（节选）　磨刀山遗址的合理利用，应当坚持不改变原状的原则，保存、延续遗址的真实性和文化价值，符合磨刀山遗址保护规划，防止对遗址历史风貌和自然环境产生破坏性影响。
主语或事项与履行记录
-/
def check_ff5339fdfd24_22 : Rule :=
  ⟨"磨刀山遗址的合理利用，", .subject, "应当坚持不改变原状的原则，保存、延续遗址的真实性和文化价值，符合磨刀山遗址保护规划，防止对遗址历史风貌和自然环境产生破坏性影响"⟩
theorem rule_ff5339fdfd24_22 (e : Evidence) :
    review check_ff5339fdfd24_22 e = .supports ↔ e.scope check_ff5339fdfd24_22.lead = .yes ∧
      e.subject check_ff5339fdfd24_22.lead = .yes ∧ frameMatches check_ff5339fdfd24_22 e = .yes ∧ e.excepted = .no ∧
      found check_ff5339fdfd24_22 e true = true ∧ found check_ff5339fdfd24_22 e false = false :=
  support_iff check_ff5339fdfd24_22 e
example : tests check_ff5339fdfd24_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

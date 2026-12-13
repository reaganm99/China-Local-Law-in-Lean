import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第二十三条（节选）　市、南汀河流域县区农业农村行政部门应当加大科技投入，指导和监督生产经营者科学、合理施用化肥，规范使用安全、高效、低毒和低残留农药以及易降解地膜，防治农业面源污染。
明确要求的主语或事项与履行记录
-/
def check_48c4a5102875_23 : Rule :=
  ⟨"市、南汀河流域县区农业农村行政部门", .subject, "应当加大科技投入，指导和监督生产经营者科学、合理施用化肥，规范使用安全、高效、低毒和低残留农药以及易降解地膜，防治农业面源污染"⟩
theorem rule_48c4a5102875_23 (e : Evidence) :
    review check_48c4a5102875_23 e = .supports ↔ e.scope check_48c4a5102875_23.lead = .yes ∧
      e.subject check_48c4a5102875_23.lead = .yes ∧ frameMatches check_48c4a5102875_23 e = .yes ∧ e.excepted = .no ∧
      found check_48c4a5102875_23 e true = true ∧ found check_48c4a5102875_23 e false = false :=
  support_iff check_48c4a5102875_23 e
example : tests check_48c4a5102875_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第三十三条（节选）　乡村公共场所、集贸市场、畜禽养殖（屠宰）场（区）、废旧物品收购摊点、旅游景区（景点）、商店、餐馆、饮食摊（点）等场所的经营者、管理者应当采取防范和灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物措施。
明确要求的主语或事项与履行记录
-/
def check_8ddda9670c42_33 : Rule :=
  ⟨"乡村公共场所、集贸市场、畜禽养殖（屠宰）场（区）、废旧物品收购摊点、旅游景区（景点）、商店、餐馆、饮食摊（点）等场所的经营者、管理者", .subject, "应当采取防范和灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物措施"⟩
theorem rule_8ddda9670c42_33 (e : Evidence) :
    review check_8ddda9670c42_33 e = .supports ↔ e.scope check_8ddda9670c42_33.lead = .yes ∧
      e.subject check_8ddda9670c42_33.lead = .yes ∧ frameMatches check_8ddda9670c42_33 e = .yes ∧ e.excepted = .no ∧
      found check_8ddda9670c42_33 e true = true ∧ found check_8ddda9670c42_33 e false = false :=
  support_iff check_8ddda9670c42_33 e
example : tests check_8ddda9670c42_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第十一条（节选）　公园和广场应当在条件允许情况下设置应急避难场所，配备应急医疗救护、物资储备、应急棚宿区、应急厕所、供水供电、消防等主要应急避险设施并做好日常维护。
明确要求的主语或事项与履行记录
-/
def check_9884e0b93c7b_11 : Rule :=
  ⟨"公园和广场", .subject, "应当在条件允许情况下设置应急避难场所，配备应急医疗救护、物资储备、应急棚宿区、应急厕所、供水供电、消防等主要应急避险设施并做好日常维护"⟩
theorem rule_9884e0b93c7b_11 (e : Evidence) :
    review check_9884e0b93c7b_11 e = .supports ↔ e.scope check_9884e0b93c7b_11.lead = .yes ∧
      e.subject check_9884e0b93c7b_11.lead = .yes ∧ frameMatches check_9884e0b93c7b_11 e = .yes ∧ e.excepted = .no ∧
      found check_9884e0b93c7b_11 e true = true ∧ found check_9884e0b93c7b_11 e false = false :=
  support_iff check_9884e0b93c7b_11 e
example : tests check_9884e0b93c7b_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第四十二条（节选）　精神病患者、智障者、学龄前儿童、醉酒者等应当由其监护人或者健康成年人陪同乘坐城市轨道交通。
明确要求的主语或事项与履行记录
-/
def check_cbeff2c52096_42 : Rule :=
  ⟨"精神病患者、智障者、学龄前儿童、醉酒者等", .subject, "应当由其监护人或者健康成年人陪同乘坐城市轨道交通"⟩
theorem rule_cbeff2c52096_42 (e : Evidence) :
    review check_cbeff2c52096_42 e = .supports ↔ e.scope check_cbeff2c52096_42.lead = .yes ∧
      e.subject check_cbeff2c52096_42.lead = .yes ∧ frameMatches check_cbeff2c52096_42 e = .yes ∧ e.excepted = .no ∧
      found check_cbeff2c52096_42 e true = true ∧ found check_cbeff2c52096_42 e false = false :=
  support_iff check_cbeff2c52096_42 e
example : tests check_cbeff2c52096_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第十九条（节选）　市人民政府和嵩县、栾川县人民政府农业农村部门应当采取有效措施，指导农业生产者科学、合理施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量施用，降低农业面源污染。
明确要求的主语或事项与履行记录
-/
def check_3cf0aa85e823_19 : Rule :=
  ⟨"市人民政府和嵩县、栾川县人民政府农业农村部门", .subject, "应当采取有效措施，指导农业生产者科学、合理施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量施用，降低农业面源污染"⟩
theorem rule_3cf0aa85e823_19 (e : Evidence) :
    review check_3cf0aa85e823_19 e = .supports ↔ e.scope check_3cf0aa85e823_19.lead = .yes ∧
      e.subject check_3cf0aa85e823_19.lead = .yes ∧ frameMatches check_3cf0aa85e823_19 e = .yes ∧ e.excepted = .no ∧
      found check_3cf0aa85e823_19 e true = true ∧ found check_3cf0aa85e823_19 e false = false :=
  support_iff check_3cf0aa85e823_19 e
example : tests check_3cf0aa85e823_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

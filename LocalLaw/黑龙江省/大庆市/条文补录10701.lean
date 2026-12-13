import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第四十条（节选）　市、县（区）精神文明建设指导委员会工作机构应当会同有关主管部门，在新闻媒体定期对社会反响强烈、群众反映集中的不文明行为，依法予以曝光。
主语或事项与履行记录
-/
def check_7db97db6278d_40 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会工作机构", .subject, "应当会同有关主管部门，在新闻媒体定期对社会反响强烈、群众反映集中的不文明行为，依法予以曝光"⟩
theorem rule_7db97db6278d_40 (e : Evidence) :
    review check_7db97db6278d_40 e = .supports ↔ e.scope check_7db97db6278d_40.lead = .yes ∧
      e.subject check_7db97db6278d_40.lead = .yes ∧ frameMatches check_7db97db6278d_40 e = .yes ∧ e.excepted = .no ∧
      found check_7db97db6278d_40 e true = true ∧ found check_7db97db6278d_40 e false = false :=
  support_iff check_7db97db6278d_40 e
example : tests check_7db97db6278d_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第四十一条（节选）　物业服务合同应当对物业管理区域内的住宅、别墅、公寓、车库（位）、商场、商服、酒店、写字楼、公益性用房等，分类确定服务事项、服务质量、服务费用的标准和收取办法。
主语或事项与履行记录
-/
def check_cbae8a51b995_41 : Rule :=
  ⟨"物业服务合同", .subject, "应当对物业管理区域内的住宅、别墅、公寓、车库（位）、商场、商服、酒店、写字楼、公益性用房等，分类确定服务事项、服务质量、服务费用的标准和收取办法"⟩
theorem rule_cbae8a51b995_41 (e : Evidence) :
    review check_cbae8a51b995_41 e = .supports ↔ e.scope check_cbae8a51b995_41.lead = .yes ∧
      e.subject check_cbae8a51b995_41.lead = .yes ∧ frameMatches check_cbae8a51b995_41 e = .yes ∧ e.excepted = .no ∧
      found check_cbae8a51b995_41 e true = true ∧ found check_cbae8a51b995_41 e false = false :=
  support_iff check_cbae8a51b995_41 e
example : tests check_cbae8a51b995_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

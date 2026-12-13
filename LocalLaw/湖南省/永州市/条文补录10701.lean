import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第三十一条（节选）　保护对象的合理利用，应当充分挖掘文化内涵，支持开展文化创意、休闲旅游、文化研究、传统手工业、非物质文化遗产传播、文化体验、开办展馆和博物馆等特色经营活动或者公益活动。
主语或事项与履行记录
-/
def check_a45f5beba1f6_31 : Rule :=
  ⟨"保护对象的合理利用，", .subject, "应当充分挖掘文化内涵，支持开展文化创意、休闲旅游、文化研究、传统手工业、非物质文化遗产传播、文化体验、开办展馆和博物馆等特色经营活动或者公益活动"⟩
theorem rule_a45f5beba1f6_31 (e : Evidence) :
    review check_a45f5beba1f6_31 e = .supports ↔ e.scope check_a45f5beba1f6_31.lead = .yes ∧
      e.subject check_a45f5beba1f6_31.lead = .yes ∧ frameMatches check_a45f5beba1f6_31 e = .yes ∧ e.excepted = .no ∧
      found check_a45f5beba1f6_31 e true = true ∧ found check_a45f5beba1f6_31 e false = false :=
  support_iff check_a45f5beba1f6_31 e
example : tests check_a45f5beba1f6_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第三十一条（节选）　市、县（市、区）精神文明建设指导委员会及其工作机构，市、县（市、区）人民政府及其有关部门应当指导、支持基层自治组织、行业协会、住宅小区业主委员会等，依法制定自律章程、服务规范、村规民约、居民公约、业主公约等自律自治规范，推动相关单位、行业和基层文明行为促进工作。
主语或事项与履行记录
-/
def check_3ac8cd2d41a5_31 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会及其工作机构，市、县（市、区）人民政府及其有关部门", .subject, "应当指导、支持基层自治组织、行业协会、住宅小区业主委员会等，依法制定自律章程、服务规范、村规民约、居民公约、业主公约等自律自治规范，推动相关单位、行业和基层文明行为促进工作"⟩
theorem rule_3ac8cd2d41a5_31 (e : Evidence) :
    review check_3ac8cd2d41a5_31 e = .supports ↔ e.scope check_3ac8cd2d41a5_31.lead = .yes ∧
      e.subject check_3ac8cd2d41a5_31.lead = .yes ∧ frameMatches check_3ac8cd2d41a5_31 e = .yes ∧ e.excepted = .no ∧
      found check_3ac8cd2d41a5_31 e true = true ∧ found check_3ac8cd2d41a5_31 e false = false :=
  support_iff check_3ac8cd2d41a5_31 e
example : tests check_3ac8cd2d41a5_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第十七条（节选）　厨余垃圾、其他垃圾应当每日定时收集、运输，日产日清。
主语或事项与履行记录
-/
def check_e5618af11904_17 : Rule :=
  ⟨"厨余垃圾、其他垃圾", .subject, "应当每日定时收集、运输，日产日清"⟩
theorem rule_e5618af11904_17 (e : Evidence) :
    review check_e5618af11904_17 e = .supports ↔ e.scope check_e5618af11904_17.lead = .yes ∧
      e.subject check_e5618af11904_17.lead = .yes ∧ frameMatches check_e5618af11904_17 e = .yes ∧ e.excepted = .no ∧
      found check_e5618af11904_17 e true = true ∧ found check_e5618af11904_17 e false = false :=
  support_iff check_e5618af11904_17 e
example : tests check_e5618af11904_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

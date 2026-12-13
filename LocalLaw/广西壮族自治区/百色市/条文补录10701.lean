import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第六条（节选）　市、县（市、区）人民政府开展海绵城市规划建设应当结合山在城中、山水融城的城镇现状，顺应自然肌理、地形和水系关系，保护和利用城市自然山体、河湖、湿地、坑塘、耕地、林地、草地等生态空间。
主语或事项与履行记录
-/
def check_0201aaa4c06d_6 : Rule :=
  ⟨"市、县（市、区）人民政府开展海绵城市规划建设", .subject, "应当结合山在城中、山水融城的城镇现状，顺应自然肌理、地形和水系关系，保护和利用城市自然山体、河湖、湿地、坑塘、耕地、林地、草地等生态空间"⟩
theorem rule_0201aaa4c06d_6 (e : Evidence) :
    review check_0201aaa4c06d_6 e = .supports ↔ e.scope check_0201aaa4c06d_6.lead = .yes ∧
      e.subject check_0201aaa4c06d_6.lead = .yes ∧ frameMatches check_0201aaa4c06d_6 e = .yes ∧ e.excepted = .no ∧
      found check_0201aaa4c06d_6 e true = true ∧ found check_0201aaa4c06d_6 e false = false :=
  support_iff check_0201aaa4c06d_6 e
example : tests check_0201aaa4c06d_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第十九条（节选）　水库饮用水水源保护区内的水资源利用应当优先保护水生态环境，保障城乡居民生活用水，兼顾防洪、发电等方面的需要，合理分配水资源。
主语或事项与履行记录
-/
def check_1f6e60c8bd0c_19 : Rule :=
  ⟨"水库饮用水水源保护区内的水资源利用", .subject, "应当优先保护水生态环境，保障城乡居民生活用水，兼顾防洪、发电等方面的需要，合理分配水资源"⟩
theorem rule_1f6e60c8bd0c_19 (e : Evidence) :
    review check_1f6e60c8bd0c_19 e = .supports ↔ e.scope check_1f6e60c8bd0c_19.lead = .yes ∧
      e.subject check_1f6e60c8bd0c_19.lead = .yes ∧ frameMatches check_1f6e60c8bd0c_19 e = .yes ∧ e.excepted = .no ∧
      found check_1f6e60c8bd0c_19 e true = true ∧ found check_1f6e60c8bd0c_19 e false = false :=
  support_iff check_1f6e60c8bd0c_19 e
example : tests check_1f6e60c8bd0c_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十一条（节选）　市、边境县（市）人民政府文化和旅游主管部门应当深入挖掘、阐释边境地区非物质文化遗产代表性项目的重要价值，建设边境地区非物质文化遗产保护传承展示平台，加强边境地区非物质文化遗产交流活动，提升边境地区非物质文化遗产保护传承工作水平。
主语或事项与履行记录
-/
def check_7c6bd195432b_21 : Rule :=
  ⟨"市、边境县（市）人民政府文化和旅游主管部门", .subject, "应当深入挖掘、阐释边境地区非物质文化遗产代表性项目的重要价值，建设边境地区非物质文化遗产保护传承展示平台，加强边境地区非物质文化遗产交流活动，提升边境地区非物质文化遗产保护传承工作水平"⟩
theorem rule_7c6bd195432b_21 (e : Evidence) :
    review check_7c6bd195432b_21 e = .supports ↔ e.scope check_7c6bd195432b_21.lead = .yes ∧
      e.subject check_7c6bd195432b_21.lead = .yes ∧ frameMatches check_7c6bd195432b_21 e = .yes ∧ e.excepted = .no ∧
      found check_7c6bd195432b_21 e true = true ∧ found check_7c6bd195432b_21 e false = false :=
  support_iff check_7c6bd195432b_21 e
example : tests check_7c6bd195432b_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

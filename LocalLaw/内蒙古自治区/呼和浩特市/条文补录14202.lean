import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第十二条（节选）　房地产开发企业进行商品房销售，应当向买受人明示《商品房销售管理办法》《商品房买卖合同示范文本》和房屋销售价格。
主语或事项与履行记录
-/
def check_fc7e751185bc_12 : Rule :=
  ⟨"房地产开发企业进行商品房销售，", .subject, "应当向买受人明示《商品房销售管理办法》《商品房买卖合同示范文本》和房屋销售价格"⟩
theorem rule_fc7e751185bc_12 (e : Evidence) :
    review check_fc7e751185bc_12 e = .supports ↔ e.scope check_fc7e751185bc_12.lead = .yes ∧
      e.subject check_fc7e751185bc_12.lead = .yes ∧ frameMatches check_fc7e751185bc_12 e = .yes ∧ e.excepted = .no ∧
      found check_fc7e751185bc_12 e true = true ∧ found check_fc7e751185bc_12 e false = false :=
  support_iff check_fc7e751185bc_12 e
example : tests check_fc7e751185bc_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第六条（节选）　出租汽车经营者和驾驶员，应当安全运营，文明服务，规范经营，依法纳税，公平竞争。
主语或事项与履行记录
-/
def check_36f1bc958b6e_6 : Rule :=
  ⟨"出租汽车经营者和驾驶员，", .subject, "应当安全运营，文明服务，规范经营，依法纳税，公平竞争"⟩
theorem rule_36f1bc958b6e_6 (e : Evidence) :
    review check_36f1bc958b6e_6 e = .supports ↔ e.scope check_36f1bc958b6e_6.lead = .yes ∧
      e.subject check_36f1bc958b6e_6.lead = .yes ∧ frameMatches check_36f1bc958b6e_6 e = .yes ∧ e.excepted = .no ∧
      found check_36f1bc958b6e_6 e true = true ∧ found check_36f1bc958b6e_6 e false = false :=
  support_iff check_36f1bc958b6e_6 e
example : tests check_36f1bc958b6e_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第十三条（节选）　对符合条件的优先保护类耕地应当划为永久基本农田，实行严格保护，确保其面积不减少，耕地污染程度不上升。
主语或事项与履行记录
-/
def check_869544b9b7d2_13 : Rule :=
  ⟨"对符合条件的优先保护类耕地", .subject, "应当划为永久基本农田，实行严格保护，确保其面积不减少，耕地污染程度不上升"⟩
theorem rule_869544b9b7d2_13 (e : Evidence) :
    review check_869544b9b7d2_13 e = .supports ↔ e.scope check_869544b9b7d2_13.lead = .yes ∧
      e.subject check_869544b9b7d2_13.lead = .yes ∧ frameMatches check_869544b9b7d2_13 e = .yes ∧ e.excepted = .no ∧
      found check_869544b9b7d2_13 e true = true ∧ found check_869544b9b7d2_13 e false = false :=
  support_iff check_869544b9b7d2_13 e
example : tests check_869544b9b7d2_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

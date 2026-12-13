import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第二十一条（节选）　报刊、杂志、广播、电视、网络、移动客户端等媒体和文艺团体应当宣传文明行为促进工作，传播文明行为，曝光不文明现象，刊播公益广告，宣传先进典型，发挥榜样示范引导作用，营造全社会鼓励和促进文明行为的氛围。
主语或事项与履行记录
-/
def check_70fe7d2fcdf7_21 : Rule :=
  ⟨"报刊、杂志、广播、电视、网络、移动客户端等媒体和文艺团体", .subject, "应当宣传文明行为促进工作，传播文明行为，曝光不文明现象，刊播公益广告，宣传先进典型，发挥榜样示范引导作用，营造全社会鼓励和促进文明行为的氛围"⟩
theorem rule_70fe7d2fcdf7_21 (e : Evidence) :
    review check_70fe7d2fcdf7_21 e = .supports ↔ e.scope check_70fe7d2fcdf7_21.lead = .yes ∧
      e.subject check_70fe7d2fcdf7_21.lead = .yes ∧ frameMatches check_70fe7d2fcdf7_21 e = .yes ∧ e.excepted = .no ∧
      found check_70fe7d2fcdf7_21 e true = true ∧ found check_70fe7d2fcdf7_21 e false = false :=
  support_iff check_70fe7d2fcdf7_21 e
example : tests check_70fe7d2fcdf7_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第十六条（节选）　公民是自己健康的第一责任人，应当树立和践行对自己健康负责的健康管理理念，加强健康自我管理，养成文明健康的卫生习惯，保持个人和家庭卫生，自觉遵守公共环境卫生规定，爱护公共卫生基础设施。
主语或事项与履行记录
-/
def check_bb1eab8ac1fa_16 : Rule :=
  ⟨"公民是自己健康的第一责任人，", .subject, "应当树立和践行对自己健康负责的健康管理理念，加强健康自我管理，养成文明健康的卫生习惯，保持个人和家庭卫生，自觉遵守公共环境卫生规定，爱护公共卫生基础设施"⟩
theorem rule_bb1eab8ac1fa_16 (e : Evidence) :
    review check_bb1eab8ac1fa_16 e = .supports ↔ e.scope check_bb1eab8ac1fa_16.lead = .yes ∧
      e.subject check_bb1eab8ac1fa_16.lead = .yes ∧ frameMatches check_bb1eab8ac1fa_16 e = .yes ∧ e.excepted = .no ∧
      found check_bb1eab8ac1fa_16 e true = true ∧ found check_bb1eab8ac1fa_16 e false = false :=
  support_iff check_bb1eab8ac1fa_16 e
example : tests check_bb1eab8ac1fa_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

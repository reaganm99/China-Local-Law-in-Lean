import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第三十条（节选）　建设单位组织施工时，应当严格按照审定的修建性详细规划或者规划方案组织定位、放线，
参照事件与行动次序核对
-/
def check_162beafa22b5_30 : Rule :=
  ⟨"建设单位组织施工", .during, .duty, "严格按照审定的修建性详细规划或者规划方案组织定位、放线"⟩
theorem rule_162beafa22b5_30 (e : Evidence) :
    review check_162beafa22b5_30 e = present check_162beafa22b5_30.mode ↔ matched check_162beafa22b5_30 e :=
  present_iff check_162beafa22b5_30 e
example : tests check_162beafa22b5_30 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第二十二条（节选）　房地产开发企业销售商品房时，应当向买受人出示商品房预售许可证或者现房销售备案登记证明，
参照事件与行动次序核对
-/
def check_9fb75a0608cc_22 : Rule :=
  ⟨"房地产开发企业销售商品房", .during, .duty, "向买受人出示商品房预售许可证或者现房销售备案登记证明"⟩
theorem rule_9fb75a0608cc_22 (e : Evidence) :
    review check_9fb75a0608cc_22 e = present check_9fb75a0608cc_22.mode ↔ matched check_9fb75a0608cc_22 e :=
  present_iff check_9fb75a0608cc_22 e
example : tests check_9fb75a0608cc_22 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第二十七条（节选）　电子商务平台经营者提供旅游交易服务的，应当核实旅游经营者的营业执照和旅行社业务经营许可证等信息，
条件与行为同案核对
-/
def check_282bce5024c0_27 : Rule :=
  ⟨"电子商务平台经营者提供旅游交易服务", .condition, .duty, "核实旅游经营者的营业执照和旅行社业务经营许可证等信息"⟩
theorem rule_282bce5024c0_27 (e : Evidence) :
    review check_282bce5024c0_27 e = present check_282bce5024c0_27.mode ↔ matched check_282bce5024c0_27 e :=
  present_iff check_282bce5024c0_27 e
example : tests check_282bce5024c0_27 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

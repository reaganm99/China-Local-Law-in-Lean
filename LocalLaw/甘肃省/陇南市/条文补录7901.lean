import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第二十八条（节选）　携带犬只在户外活动应当遵守下列规定：（一）在犬只颈部佩戴犬牌；（二）携带大中型、烈性犬只应当由完全民事行为能力人牵引并为犬只佩戴嘴套；（三）用犬绳牵引犬只，犬绳长度应当控制在一点五米以内；（四）即时有效制止犬只狂吠、追咬、伤害他人；（五）在楼道、电梯及其他人员密集场所，应当怀抱犬只或者收紧犬绳防止犬只伤人，同行人员不愿同行时，携带犬只人员应当主动避让；（六）注意避让行人，尤其是老年人、残疾人、孕妇和儿童;（七）不得乘坐除出租车、网约车以外的公共交通工具，乘坐出租车、网约车的，应当征得驾驶人同意；（八）为犬只佩戴粪兜或者携带清洁用具，即时清理犬只排泄物。
逐项履行和适用性核对
-/
def check_e400bf82e349_28 : Rule :=
  ⟨"携带犬只在户外活动应当遵守下列规定：", .joint, "在犬只颈部佩戴犬牌", "携带大中型、烈性犬只应当由完全民事行为能力人牵引并为犬只佩戴嘴套", ["用犬绳牵引犬只，犬绳长度应当控制在一点五米以内",
   "即时有效制止犬只狂吠、追咬、伤害他人",
   "在楼道、电梯及其他人员密集场所，应当怀抱犬只或者收紧犬绳防止犬只伤人，同行人员不愿同行时，携带犬只人员应当主动避让",
   "注意避让行人，尤其是老年人、残疾人、孕妇和儿童",
   "不得乘坐除出租车、网约车以外的公共交通工具，乘坐出租车、网约车的，应当征得驾驶人同意",
   "为犬只佩戴粪兜或者携带清洁用具，即时清理犬只排泄物"]⟩
theorem rule_e400bf82e349_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e400bf82e349_28 s xs = hit check_e400bf82e349_28.mode ↔
      s = .yes ∧ xs.length = count check_e400bf82e349_28 ∧ witness check_e400bf82e349_28.mode ∈ xs :=
  hit_iff check_e400bf82e349_28 s xs
example : tests check_e400bf82e349_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement

import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第五十一条（节选）　单位和个人在推进科技成果转化工作过程中，出现失误或者偏差，已履行勤勉尽责义务且没有牟取非法利益，同时符合下列条件之一的，不作负面评价，不追究相关责任：（一）对财政资金支持探索性强、风险性高的科技成果转化项目，经主管部门组织专家评审后，科技成果完成人及实施主体未完成预期目标的；（二）利用财政资金设立的研究开发机构、高等院校通过在技术交易市场挂牌交易、拍卖等方式确定科技成果价格，或者通过协议定价并按照规定在本单位公示，单位负责人不承担因科技成果转化后续价格变化产生的决策责任；
按引导语核对前两项的归属
-/
def check_736701d5a470_51 : Rule :=
  ⟨"单位和个人在推进科技成果转化工作过程中，出现失误或者偏差，已履行勤勉尽责义务且没有牟取非法利益，同时符合下列条件之一的，不作负面评价，不追究相关责任", .member, "对财政资金支持探索性强、风险性高的科技成果转化项目，经主管部门组织专家评审后，科技成果完成人及实施主体未完成预期目标的", "利用财政资金设立的研究开发机构、高等院校通过在技术交易市场挂牌交易、拍卖等方式确定科技成果价格，或者通过协议定价并按照规定在本单位公示，单位负责人不承担因科技成果转化后续价格变化产生的决策责任"⟩
theorem rule_736701d5a470_51 (e : Evidence) (i : Position) :
    review check_736701d5a470_51 e i = .listed ↔
    e.applies check_736701d5a470_51 i (words check_736701d5a470_51 i) = .yes ∧
    e.fact check_736701d5a470_51 i (words check_736701d5a470_51 i) = .yes :=
  positive_iff check_736701d5a470_51 e i
example : tests check_736701d5a470_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

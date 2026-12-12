import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第二十条（节选）　自治州、县（市）人民政府民族事务部门负责民族团结进步具体工作的主要职责是：（一）全面宣传贯彻党和国家的民族法律法规和政策，认真落实各级党委、人民政府关于促进民族团结进步事业发展的决策部署；（二）组织实施民族团结进步工作规划，组织协调开展民族团结进步重大活动；
列举前两项归类核对
-/
def check_663943060dda_20 : Rule :=
  ⟨"自治州、县（市）人民政府民族事务部门负责民族团结进步具体工作的主要职责是", .member, "全面宣传贯彻党和国家的民族法律法规和政策，认真落实各级党委、人民政府关于促进民族团结进步事业发展的决策部署", "组织实施民族团结进步工作规划，组织协调开展民族团结进步重大活动"⟩
theorem rule_663943060dda_20 (e : Evidence) (i : Position) :
    review check_663943060dda_20 e i = .listed ↔
    e.applies check_663943060dda_20 i (words check_663943060dda_20 i) = .yes ∧
    e.fact check_663943060dda_20 i (words check_663943060dda_20 i) = .yes :=
  positive_iff check_663943060dda_20 e i
example : tests check_663943060dda_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第三条（节选）　自治州、县（市）禁毒委员会负责组织、协调、指导开展本行政区域禁毒工作，并履行下列职责：（一）制定禁毒工作措施和禁毒工作规划、年度工作目标，明确奖惩措施，抓好责任落实；（二）建立健全禁毒协调合作机制和联席会议、信息共享等制度，协调解决禁毒工作中的重大问题；
列举前两项归类核对
-/
def check_baacb5e44359_3 : Rule :=
  ⟨"自治州、县（市）禁毒委员会负责组织、协调、指导开展本行政区域禁毒工作，并履行下列职责", .member, "制定禁毒工作措施和禁毒工作规划、年度工作目标，明确奖惩措施，抓好责任落实", "建立健全禁毒协调合作机制和联席会议、信息共享等制度，协调解决禁毒工作中的重大问题"⟩
theorem rule_baacb5e44359_3 (e : Evidence) (i : Position) :
    review check_baacb5e44359_3 e i = .listed ↔
    e.applies check_baacb5e44359_3 i (words check_baacb5e44359_3 i) = .yes ∧
    e.fact check_baacb5e44359_3 i (words check_baacb5e44359_3 i) = .yes :=
  positive_iff check_baacb5e44359_3 e i
example : tests check_baacb5e44359_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

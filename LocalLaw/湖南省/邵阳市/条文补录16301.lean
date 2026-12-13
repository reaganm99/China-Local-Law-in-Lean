import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第七条（节选）　公民应当恪守社会公德，遵循公共场所文明礼仪，自觉遵守下列规定：（一）在公共场所着装整洁得体，举止文明，使用礼貌用语，轻声接打电话，不大声喧哗，不追逐打闹；（二）等候公共服务、使用公共设施、参加公共活动时依次排队，上下楼梯时靠右侧通行，乘坐升降电梯时先出后进，礼让老、弱、病、残、孕和携带婴幼儿的人员；
按引导语核对前两项义务
-/
def check_e495f8387536_7 : Rule :=
  ⟨"公民应当恪守社会公德，遵循公共场所文明礼仪，自觉遵守下列规定", .must, "在公共场所着装整洁得体，举止文明，使用礼貌用语，轻声接打电话，不大声喧哗，不追逐打闹", "等候公共服务、使用公共设施、参加公共活动时依次排队，上下楼梯时靠右侧通行，乘坐升降电梯时先出后进，礼让老、弱、病、残、孕和携带婴幼儿的人员"⟩
theorem rule_e495f8387536_7 (e : Evidence) (i : Position) :
    review check_e495f8387536_7 e i = .fulfilled ↔
    e.applies check_e495f8387536_7 i (words check_e495f8387536_7 i) = .yes ∧
    e.fact check_e495f8387536_7 i (words check_e495f8387536_7 i) = .yes :=
  positive_iff check_e495f8387536_7 e i
example : tests check_e495f8387536_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第十五条（节选）　倡导下列绿色健康生活文明行为：（一）移风易俗，文明节俭操办婚庆、治丧和祭祀事宜，抵制封建迷信活动；（二）低碳生活，节约水、电、气等公共资源，减少使用一次性消费用品，优先使用节能和可循环利用的产品；
按引导语核对前两项的归属
-/
def check_e495f8387536_15 : Rule :=
  ⟨"倡导下列绿色健康生活文明行为", .member, "移风易俗，文明节俭操办婚庆、治丧和祭祀事宜，抵制封建迷信活动", "低碳生活，节约水、电、气等公共资源，减少使用一次性消费用品，优先使用节能和可循环利用的产品"⟩
theorem rule_e495f8387536_15 (e : Evidence) (i : Position) :
    review check_e495f8387536_15 e i = .listed ↔
    e.applies check_e495f8387536_15 i (words check_e495f8387536_15 i) = .yes ∧
    e.fact check_e495f8387536_15 i (words check_e495f8387536_15 i) = .yes :=
  positive_iff check_e495f8387536_15 e i
example : tests check_e495f8387536_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第十四条（节选）　在促进绿色健康的文明生活方式方面，应当遵守下列行为规范：（一）倡导健康活动，鼓励参与全民阅读、全民健身、爱国卫生活动；（二）倡导生活简约适度、绿色低碳，优先选择步行、骑自行车、乘坐公共交通工具等环保出行方式；倡导移风易俗，文明祭扫，文明节俭操办婚丧事宜，自觉抵制“黄赌毒”，不参加封建迷信或者其他低俗活动；
按共同前提逐项核对前两项归属
-/
def check_73fb3fb68f61_14 : Rule :=
  ⟨"在促进绿色健康的文明生活方式方面，应当遵守下列行为规范", .member, "倡导健康活动，鼓励参与全民阅读、全民健身、爱国卫生活动", "倡导生活简约适度、绿色低碳，优先选择步行、骑自行车、乘坐公共交通工具等环保出行方式；倡导移风易俗，文明祭扫，文明节俭操办婚丧事宜，自觉抵制“黄赌毒”，不参加封建迷信或者其他低俗活动"⟩
theorem rule_73fb3fb68f61_14 (e : Evidence) (i : Position) :
    review check_73fb3fb68f61_14 e i = .listed ↔
    e.applies check_73fb3fb68f61_14 i (words check_73fb3fb68f61_14 i) = .yes ∧
    e.fact check_73fb3fb68f61_14 i (words check_73fb3fb68f61_14 i) = .yes :=
  positive_iff check_73fb3fb68f61_14 e i
example : tests check_73fb3fb68f61_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

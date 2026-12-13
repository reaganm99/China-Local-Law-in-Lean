import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第九条（节选）　公民应当遵守下列公共场所文明行为规范：（一）遵守公共礼仪，着装得体，言行举止文明，不大声喧哗，使用手机和其他电子设备时控制音量；（二）等候服务时自觉排队，乘坐电梯、自动扶梯和上下楼梯时依次有序；
按引导语核对前两项义务
-/
def check_1ad5a704dfeb_9 : Rule :=
  ⟨"公民应当遵守下列公共场所文明行为规范", .must, "遵守公共礼仪，着装得体，言行举止文明，不大声喧哗，使用手机和其他电子设备时控制音量", "等候服务时自觉排队，乘坐电梯、自动扶梯和上下楼梯时依次有序"⟩
theorem rule_1ad5a704dfeb_9 (e : Evidence) (i : Position) :
    review check_1ad5a704dfeb_9 e i = .fulfilled ↔
    e.applies check_1ad5a704dfeb_9 i (words check_1ad5a704dfeb_9 i) = .yes ∧
    e.fact check_1ad5a704dfeb_9 i (words check_1ad5a704dfeb_9 i) = .yes :=
  positive_iff check_1ad5a704dfeb_9 e i
example : tests check_1ad5a704dfeb_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第十七条（节选）　倡导下列公益文明行为：（一）参加社会志愿服务、公益捐赠等活动；（二）见义勇为；
按引导语核对前两项的归属
-/
def check_1ad5a704dfeb_17 : Rule :=
  ⟨"倡导下列公益文明行为", .member, "参加社会志愿服务、公益捐赠等活动", "见义勇为"⟩
theorem rule_1ad5a704dfeb_17 (e : Evidence) (i : Position) :
    review check_1ad5a704dfeb_17 e i = .listed ↔
    e.applies check_1ad5a704dfeb_17 i (words check_1ad5a704dfeb_17 i) = .yes ∧
    e.fact check_1ad5a704dfeb_17 i (words check_1ad5a704dfeb_17 i) = .yes :=
  positive_iff check_1ad5a704dfeb_17 e i
example : tests check_1ad5a704dfeb_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

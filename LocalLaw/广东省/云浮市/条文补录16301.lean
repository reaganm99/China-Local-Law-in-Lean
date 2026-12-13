import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第九条（节选）　在维护公共场所文明方面，自觉遵守下列规定：（一）在公共场所着装整洁得体，言行举止文明有礼；（二）等候公共服务、使用公共设施、参加公共活动相互礼让，遵守秩序；乘坐公共交通工具时不得抢占他人座位,主动为老弱病残孕、携带婴幼儿和其他有需要的乘客让座；
按引导语核对前两项的归属
-/
def check_d797307f3cdf_9 : Rule :=
  ⟨"在维护公共场所文明方面，自觉遵守下列规定", .member, "在公共场所着装整洁得体，言行举止文明有礼", "等候公共服务、使用公共设施、参加公共活动相互礼让，遵守秩序；乘坐公共交通工具时不得抢占他人座位,主动为老弱病残孕、携带婴幼儿和其他有需要的乘客让座"⟩
theorem rule_d797307f3cdf_9 (e : Evidence) (i : Position) :
    review check_d797307f3cdf_9 e i = .listed ↔
    e.applies check_d797307f3cdf_9 i (words check_d797307f3cdf_9 i) = .yes ∧
    e.fact check_d797307f3cdf_9 i (words check_d797307f3cdf_9 i) = .yes :=
  positive_iff check_d797307f3cdf_9 e i
example : tests check_d797307f3cdf_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第十条（节选）　在维护公共卫生方面，自觉遵守下列规定：（一）维护公共场所、公共设施干净、整洁；（二）不得随地吐痰、吐口香糖、便溺、乱扔废弃物；
按引导语核对前两项的归属
-/
def check_d797307f3cdf_10 : Rule :=
  ⟨"在维护公共卫生方面，自觉遵守下列规定", .member, "维护公共场所、公共设施干净、整洁", "不得随地吐痰、吐口香糖、便溺、乱扔废弃物"⟩
theorem rule_d797307f3cdf_10 (e : Evidence) (i : Position) :
    review check_d797307f3cdf_10 e i = .listed ↔
    e.applies check_d797307f3cdf_10 i (words check_d797307f3cdf_10 i) = .yes ∧
    e.fact check_d797307f3cdf_10 i (words check_d797307f3cdf_10 i) = .yes :=
  positive_iff check_d797307f3cdf_10 e i
example : tests check_d797307f3cdf_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第十四条（节选）　在养犬方面，自觉遵守下列规定：（一）管理好所养犬只，避免干扰他人正常生活；（二）不得放任犬只自行出户，携带犬只外出，由成年人用牵引带牵领并佩戴口嚼、嘴套，或者装入笼内，主动避让行人，即时清理动物粪便等排泄物；
按引导语核对前两项的归属
-/
def check_d797307f3cdf_14 : Rule :=
  ⟨"在养犬方面，自觉遵守下列规定", .member, "管理好所养犬只，避免干扰他人正常生活", "不得放任犬只自行出户，携带犬只外出，由成年人用牵引带牵领并佩戴口嚼、嘴套，或者装入笼内，主动避让行人，即时清理动物粪便等排泄物"⟩
theorem rule_d797307f3cdf_14 (e : Evidence) (i : Position) :
    review check_d797307f3cdf_14 e i = .listed ↔
    e.applies check_d797307f3cdf_14 i (words check_d797307f3cdf_14 i) = .yes ∧
    e.fact check_d797307f3cdf_14 i (words check_d797307f3cdf_14 i) = .yes :=
  positive_iff check_d797307f3cdf_14 e i
example : tests check_d797307f3cdf_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

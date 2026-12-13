import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第十八条（节选）　以下区域路段不得设置道路停车泊位：（一）快速路主路，主干路、次干路交叉口渐变段的起点开始的路段，若交叉口未展宽则距离交叉口停止线五十米以内的路段；（二）人行横道、非机动车道；
按引导语核对前两项禁止事项
-/
def check_8f469c6285a3_18 : Rule :=
  ⟨"以下区域路段不得设置道路停车泊位", .ban, "快速路主路，主干路、次干路交叉口渐变段的起点开始的路段，若交叉口未展宽则距离交叉口停止线五十米以内的路段", "人行横道、非机动车道"⟩
theorem rule_8f469c6285a3_18 (e : Evidence) (i : Position) :
    review check_8f469c6285a3_18 e i = .prohibited ↔
    e.applies check_8f469c6285a3_18 i (words check_8f469c6285a3_18 i) = .yes ∧
    e.fact check_8f469c6285a3_18 i (words check_8f469c6285a3_18 i) = .yes :=
  positive_iff check_8f469c6285a3_18 e i
example : tests check_8f469c6285a3_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第九条（节选）　在公共文明行为方面，遵守下列行为规范：（一）在公共场所衣着整洁得体，言行举止文明；（二）等候服务时应当自觉排队；
按引导语核对前两项的归属
-/
def check_13543cb89a2a_9 : Rule :=
  ⟨"在公共文明行为方面，遵守下列行为规范", .member, "在公共场所衣着整洁得体，言行举止文明", "等候服务时应当自觉排队"⟩
theorem rule_13543cb89a2a_9 (e : Evidence) (i : Position) :
    review check_13543cb89a2a_9 e i = .listed ↔
    e.applies check_13543cb89a2a_9 i (words check_13543cb89a2a_9 i) = .yes ∧
    e.fact check_13543cb89a2a_9 i (words check_13543cb89a2a_9 i) = .yes :=
  positive_iff check_13543cb89a2a_9 e i
example : tests check_13543cb89a2a_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第十六条（节选）　鼓励以下文明行为：（一）采取合法、适当的方式，实施与自身能力相符的见义勇为行为；（二）开展扶贫、济困、助残、救灾等慈善公益活动；
按引导语核对前两项的归属
-/
def check_13543cb89a2a_16 : Rule :=
  ⟨"鼓励以下文明行为", .member, "采取合法、适当的方式，实施与自身能力相符的见义勇为行为", "开展扶贫、济困、助残、救灾等慈善公益活动"⟩
theorem rule_13543cb89a2a_16 (e : Evidence) (i : Position) :
    review check_13543cb89a2a_16 e i = .listed ↔
    e.applies check_13543cb89a2a_16 i (words check_13543cb89a2a_16 i) = .yes ∧
    e.fact check_13543cb89a2a_16 i (words check_13543cb89a2a_16 i) = .yes :=
  positive_iff check_13543cb89a2a_16 e i
example : tests check_13543cb89a2a_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第三十六条（节选）　物业服务内容主要包括下列事项：（一）物业共用部位、共用设施设备的使用、管理和维护；（二）公共区域环境卫生的维护；
按引导语核对前两项的归属
-/
def check_1e496df3e292_36 : Rule :=
  ⟨"物业服务内容主要包括下列事项", .member, "物业共用部位、共用设施设备的使用、管理和维护", "公共区域环境卫生的维护"⟩
theorem rule_1e496df3e292_36 (e : Evidence) (i : Position) :
    review check_1e496df3e292_36 e i = .listed ↔
    e.applies check_1e496df3e292_36 i (words check_1e496df3e292_36 i) = .yes ∧
    e.fact check_1e496df3e292_36 i (words check_1e496df3e292_36 i) = .yes :=
  positive_iff check_1e496df3e292_36 e i
example : tests check_1e496df3e292_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

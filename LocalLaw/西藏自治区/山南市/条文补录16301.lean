import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第十二条（节选）　遵守下列文明行为：（一）自觉维护祖国统一和民族团结，促进各民族之间交往交流交融，相互尊重、相互包容、相互学习、相互帮助；（二）尊重公序良俗、优良文化传统；
按引导语核对前两项的归属
-/
def check_7e072be06668_12 : Rule :=
  ⟨"遵守下列文明行为", .member, "自觉维护祖国统一和民族团结，促进各民族之间交往交流交融，相互尊重、相互包容、相互学习、相互帮助", "尊重公序良俗、优良文化传统"⟩
theorem rule_7e072be06668_12 (e : Evidence) (i : Position) :
    review check_7e072be06668_12 e i = .listed ↔
    e.applies check_7e072be06668_12 i (words check_7e072be06668_12 i) = .yes ∧
    e.fact check_7e072be06668_12 i (words check_7e072be06668_12 i) = .yes :=
  positive_iff check_7e072be06668_12 e i
example : tests check_7e072be06668_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第十三条（节选）　鼓励下列文明行为：（一）见义勇为；（二）参与赈灾捐赠、无偿献血、扶贫济困等公益活动；
按引导语核对前两项的归属
-/
def check_7e072be06668_13 : Rule :=
  ⟨"鼓励下列文明行为", .member, "见义勇为", "参与赈灾捐赠、无偿献血、扶贫济困等公益活动"⟩
theorem rule_7e072be06668_13 (e : Evidence) (i : Position) :
    review check_7e072be06668_13 e i = .listed ↔
    e.applies check_7e072be06668_13 i (words check_7e072be06668_13 i) = .yes ∧
    e.fact check_7e072be06668_13 i (words check_7e072be06668_13 i) = .yes :=
  positive_iff check_7e072be06668_13 e i
example : tests check_7e072be06668_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第十八条（节选）　公民应当爱护公共环境卫生，不得实施下列不文明行为：（一）在禁止吸烟的场所吸烟；（二）在公共区域或者公共设施上涂写、刻画、张贴小广告等；
按引导语核对前两项的归属
-/
def check_7e072be06668_18 : Rule :=
  ⟨"公民应当爱护公共环境卫生，不得实施下列不文明行为", .member, "在禁止吸烟的场所吸烟", "在公共区域或者公共设施上涂写、刻画、张贴小广告等"⟩
theorem rule_7e072be06668_18 (e : Evidence) (i : Position) :
    review check_7e072be06668_18 e i = .listed ↔
    e.applies check_7e072be06668_18 i (words check_7e072be06668_18 i) = .yes ∧
    e.fact check_7e072be06668_18 i (words check_7e072be06668_18 i) = .yes :=
  positive_iff check_7e072be06668_18 e i
example : tests check_7e072be06668_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

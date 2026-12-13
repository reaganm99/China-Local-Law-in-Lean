import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第二十八条（节选）　供热设施保修期满后的维护、管理和更新改造责任，按照下列规定划分：（一）共用供热设施（含住宅楼外的供热设施和住宅楼内的共用供热设施）由供热单位负责维护、管理，需要更新改造的，由供热单位承担费用；（二）未分户供热的住宅热用户室内供热设施，由供热单位负责维护、管理，热用户擅自拆改的部分除外。已经分户供热的住宅热用户室内供热设施，由热用户负责日常管理，委托供热单位负责维护的，供热单位不得以热用户室内装修遮挡散热器、改动室内供热设施为由拒绝提供服务，维护和更换的费用由热用户承担，但因供热事故造成的除外；
按引导语核对前两项的归属
-/
def check_61d3247671f5_28 : Rule :=
  ⟨"供热设施保修期满后的维护、管理和更新改造责任，按照下列规定划分", .member, "共用供热设施（含住宅楼外的供热设施和住宅楼内的共用供热设施）由供热单位负责维护、管理，需要更新改造的，由供热单位承担费用", "未分户供热的住宅热用户室内供热设施，由供热单位负责维护、管理，热用户擅自拆改的部分除外。已经分户供热的住宅热用户室内供热设施，由热用户负责日常管理，委托供热单位负责维护的，供热单位不得以热用户室内装修遮挡散热器、改动室内供热设施为由拒绝提供服务，维护和更换的费用由热用户承担，但因供热事故造成的除外"⟩
theorem rule_61d3247671f5_28 (e : Evidence) (i : Position) :
    review check_61d3247671f5_28 e i = .listed ↔
    e.applies check_61d3247671f5_28 i (words check_61d3247671f5_28 i) = .yes ∧
    e.fact check_61d3247671f5_28 i (words check_61d3247671f5_28 i) = .yes :=
  positive_iff check_61d3247671f5_28 e i
example : tests check_61d3247671f5_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第十条（节选）　公民应当维护公共环境卫生，遵守下列行为规范：（一）不随地吐痰、便溺，不乱扔瓜果皮核、纸屑、烟蒂、包装袋等废弃物；（二）不在禁止吸烟的场所吸烟，在非禁烟区吸烟时主动避开他人；
按引导语核对前两项的归属
-/
def check_7584c1216666_10 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列行为规范", .member, "不随地吐痰、便溺，不乱扔瓜果皮核、纸屑、烟蒂、包装袋等废弃物", "不在禁止吸烟的场所吸烟，在非禁烟区吸烟时主动避开他人"⟩
theorem rule_7584c1216666_10 (e : Evidence) (i : Position) :
    review check_7584c1216666_10 e i = .listed ↔
    e.applies check_7584c1216666_10 i (words check_7584c1216666_10 i) = .yes ∧
    e.fact check_7584c1216666_10 i (words check_7584c1216666_10 i) = .yes :=
  positive_iff check_7584c1216666_10 e i
example : tests check_7584c1216666_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第十九条（节选）　倡导和鼓励下列文明行为：（一）低碳生活，节约水、电、油、气等公共资源；（二）绿色出行，优先选择步行、骑车或者乘坐公共交通工具；
按引导语核对前两项的归属
-/
def check_7584c1216666_19 : Rule :=
  ⟨"倡导和鼓励下列文明行为", .member, "低碳生活，节约水、电、油、气等公共资源", "绿色出行，优先选择步行、骑车或者乘坐公共交通工具"⟩
theorem rule_7584c1216666_19 (e : Evidence) (i : Position) :
    review check_7584c1216666_19 e i = .listed ↔
    e.applies check_7584c1216666_19 i (words check_7584c1216666_19 i) = .yes ∧
    e.fact check_7584c1216666_19 i (words check_7584c1216666_19 i) = .yes :=
  positive_iff check_7584c1216666_19 e i
example : tests check_7584c1216666_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第三十条（节选）　徽州古城保护范围内禁止下列行为：（一）随地吐痰、乱扔果皮、纸屑、烟头和其他废弃物。随地便溺、抛洒冥纸和焚烧垃圾；（二）违反规定倾倒污水、垃圾、粪便；
按引导语核对前两项禁止事项
-/
def check_e00c3f7fa86a_30 : Rule :=
  ⟨"徽州古城保护范围内禁止下列行为", .ban, "随地吐痰、乱扔果皮、纸屑、烟头和其他废弃物。随地便溺、抛洒冥纸和焚烧垃圾", "违反规定倾倒污水、垃圾、粪便"⟩
theorem rule_e00c3f7fa86a_30 (e : Evidence) (i : Position) :
    review check_e00c3f7fa86a_30 e i = .prohibited ↔
    e.applies check_e00c3f7fa86a_30 i (words check_e00c3f7fa86a_30 i) = .yes ∧
    e.fact check_e00c3f7fa86a_30 i (words check_e00c3f7fa86a_30 i) = .yes :=
  positive_iff check_e00c3f7fa86a_30 e i
example : tests check_e00c3f7fa86a_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第三十一条（节选）　徽州古城保护范围内，实施下列行为应当经徽州古城保护管理机构按照规划审查:（一）城市建筑物、设施以及树木上悬挂、张贴宣传品；（二）临时摆设摊点；
按引导语核对前两项的归属
-/
def check_e00c3f7fa86a_31 : Rule :=
  ⟨"徽州古城保护范围内，实施下列行为应当经徽州古城保护管理机构按照规划审查", .member, "城市建筑物、设施以及树木上悬挂、张贴宣传品", "临时摆设摊点"⟩
theorem rule_e00c3f7fa86a_31 (e : Evidence) (i : Position) :
    review check_e00c3f7fa86a_31 e i = .listed ↔
    e.applies check_e00c3f7fa86a_31 i (words check_e00c3f7fa86a_31 i) = .yes ∧
    e.fact check_e00c3f7fa86a_31 i (words check_e00c3f7fa86a_31 i) = .yes :=
  positive_iff check_e00c3f7fa86a_31 e i
example : tests check_e00c3f7fa86a_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第十条（节选）　倡导下列文明行为：（一）遵守公共秩序和公共礼仪，爱护公共财物；（二）注重家庭家教家风，尊老爱幼，扶弱助残，家庭和睦，邻里团结；
按引导语核对前两项的归属
-/
def check_96bf4bd3dc1d_10 : Rule :=
  ⟨"倡导下列文明行为", .member, "遵守公共秩序和公共礼仪，爱护公共财物", "注重家庭家教家风，尊老爱幼，扶弱助残，家庭和睦，邻里团结"⟩
theorem rule_96bf4bd3dc1d_10 (e : Evidence) (i : Position) :
    review check_96bf4bd3dc1d_10 e i = .listed ↔
    e.applies check_96bf4bd3dc1d_10 i (words check_96bf4bd3dc1d_10 i) = .yes ∧
    e.fact check_96bf4bd3dc1d_10 i (words check_96bf4bd3dc1d_10 i) = .yes :=
  positive_iff check_96bf4bd3dc1d_10 e i
example : tests check_96bf4bd3dc1d_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

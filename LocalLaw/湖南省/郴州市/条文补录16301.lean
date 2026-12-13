import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二十一条（节选）　在历史文化名城、名镇、名村保护范围内，禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_4b5aa0d8d87f_21 : Rule :=
  ⟨"在历史文化名城、名镇、名村保护范围内，禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_4b5aa0d8d87f_21 (e : Evidence) (i : Position) :
    review check_4b5aa0d8d87f_21 e i = .prohibited ↔
    e.applies check_4b5aa0d8d87f_21 i (words check_4b5aa0d8d87f_21 i) = .yes ∧
    e.fact check_4b5aa0d8d87f_21 i (words check_4b5aa0d8d87f_21 i) = .yes :=
  positive_iff check_4b5aa0d8d87f_21 e i
example : tests check_4b5aa0d8d87f_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第八条（节选）　应当遵守的公共秩序文明行为规范：（一）在公共场所着装整洁得体，言行举止文明，不得干扰他人；（二）等候公共服务、使用公共设施、参加公共活动时，依次排队，礼让老、弱、病、残、孕和携带婴幼儿的人员；
按引导语核对前两项的归属
-/
def check_d2315485ce1c_8 : Rule :=
  ⟨"应当遵守的公共秩序文明行为规范", .member, "在公共场所着装整洁得体，言行举止文明，不得干扰他人", "等候公共服务、使用公共设施、参加公共活动时，依次排队，礼让老、弱、病、残、孕和携带婴幼儿的人员"⟩
theorem rule_d2315485ce1c_8 (e : Evidence) (i : Position) :
    review check_d2315485ce1c_8 e i = .listed ↔
    e.applies check_d2315485ce1c_8 i (words check_d2315485ce1c_8 i) = .yes ∧
    e.fact check_d2315485ce1c_8 i (words check_d2315485ce1c_8 i) = .yes :=
  positive_iff check_d2315485ce1c_8 e i
example : tests check_d2315485ce1c_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

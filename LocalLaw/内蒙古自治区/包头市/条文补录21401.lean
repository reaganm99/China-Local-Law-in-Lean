import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十七条（节选）　科技创业服务中心及其入驻企业享受开发区的优惠政策。
特定人享有权益或待遇的条件
-/
def check_5fef78e1f209_27 : Rule :=
  ⟨"本条适用范围与共同条件", "科技创业服务中心及其入驻企业", "", "开发区的优惠政策", .right⟩
theorem rule_5fef78e1f209_27 (e : Evidence) :
    review check_5fef78e1f209_27 e = outcome check_5fef78e1f209_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fef78e1f209_27.context = .yes ∧ e.party check_5fef78e1f209_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fef78e1f209_27.action = .yes ∧ qualification check_5fef78e1f209_27 e = .yes :=
  review_iff check_5fef78e1f209_27 e
example : tests check_5fef78e1f209_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第十五条（节选）　赡养人有义务耕种或者委托他人耕种老年人承包的田地，照管或者委托他人照管老年人的林木和牲畜等，收益归老年人所有。
特定人义务与承担记录
-/
def check_a54a85d9a01c_15 : Rule :=
  ⟨"赡养人", "本分句依上下文确定的适用主体", "", "耕种或者委托他人耕种老年人承包的田地，照管或者委托他人照管老年人的林木和牲畜等，收益归老年人所有", .duty⟩
theorem rule_a54a85d9a01c_15 (e : Evidence) :
    review check_a54a85d9a01c_15 e = outcome check_a54a85d9a01c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a54a85d9a01c_15.context = .yes ∧ e.party check_a54a85d9a01c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a54a85d9a01c_15.action = .yes ∧ qualification check_a54a85d9a01c_15 e = .yes :=
  review_iff check_a54a85d9a01c_15 e
example : tests check_a54a85d9a01c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第八条（节选）　任何单位和个人都有义务保护饮用水水源和相关设施，并有权对污染饮用水水源和破坏饮用水水源保护设施的行为，向人民政府及有关部门投诉、举报。
特定人义务与承担记录
-/
def check_bf934df222ff_8 : Rule :=
  ⟨"任何单位和个人都", "本分句依上下文确定的适用主体", "", "保护饮用水水源和相关设施", .duty⟩
theorem rule_bf934df222ff_8 (e : Evidence) :
    review check_bf934df222ff_8 e = outcome check_bf934df222ff_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf934df222ff_8.context = .yes ∧ e.party check_bf934df222ff_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf934df222ff_8.action = .yes ∧ qualification check_bf934df222ff_8 e = .yes :=
  review_iff check_bf934df222ff_8 e
example : tests check_bf934df222ff_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

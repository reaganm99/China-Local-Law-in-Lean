import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第三十七条（节选）　老年人持身份证、优待证或者其他有效证件享受优待服务。
特定人享有权益或待遇的条件
-/
def check_9463d9cc8fa7_37 : Rule :=
  ⟨"老年人持身份证、优待证或者其他有效证件", "本分句依上下文确定的适用主体", "", "优待服务", .right⟩
theorem rule_9463d9cc8fa7_37 (e : Evidence) :
    review check_9463d9cc8fa7_37 e = outcome check_9463d9cc8fa7_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9463d9cc8fa7_37.context = .yes ∧ e.party check_9463d9cc8fa7_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9463d9cc8fa7_37.action = .yes ∧ qualification check_9463d9cc8fa7_37 e = .yes :=
  review_iff check_9463d9cc8fa7_37 e
example : tests check_9463d9cc8fa7_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十四条（节选）　在汽开区兴办与汽车产业相关联的企业，享受国家和省、市人民政府给予的有关优惠政策。
特定人享有权益或待遇的条件
-/
def check_9a4f77c01dfc_24 : Rule :=
  ⟨"在汽开区兴办与汽车产业相关联的企业，", "本分句依上下文确定的适用主体", "", "国家和省、市人民政府给予的有关优惠政策", .right⟩
theorem rule_9a4f77c01dfc_24 (e : Evidence) :
    review check_9a4f77c01dfc_24 e = outcome check_9a4f77c01dfc_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a4f77c01dfc_24.context = .yes ∧ e.party check_9a4f77c01dfc_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a4f77c01dfc_24.action = .yes ∧ qualification check_9a4f77c01dfc_24 e = .yes :=
  review_iff check_9a4f77c01dfc_24 e
example : tests check_9a4f77c01dfc_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

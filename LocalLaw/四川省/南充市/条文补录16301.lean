import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第二十六条（节选）　禁止以下影响海绵设施正常安全运行的行为：（一）损坏或者擅自移动海绵设施区域的警示标识或者监测预警装置；（二）损坏或者擅自挖掘、拆除、改动、占用海绵设施；
按引导语核对前两项禁止事项
-/
def check_5e3af66f11c0_26 : Rule :=
  ⟨"禁止以下影响海绵设施正常安全运行的行为", .ban, "损坏或者擅自移动海绵设施区域的警示标识或者监测预警装置", "损坏或者擅自挖掘、拆除、改动、占用海绵设施"⟩
theorem rule_5e3af66f11c0_26 (e : Evidence) (i : Position) :
    review check_5e3af66f11c0_26 e i = .prohibited ↔
    e.applies check_5e3af66f11c0_26 i (words check_5e3af66f11c0_26 i) = .yes ∧
    e.fact check_5e3af66f11c0_26 i (words check_5e3af66f11c0_26 i) = .yes :=
  positive_iff check_5e3af66f11c0_26 e i
example : tests check_5e3af66f11c0_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第三十七条（节选）　本条例下列用语含义：（一）建设项目，是指按照本条例规定落实海绵城市建设技术标准和规范的新建、改建、扩建项目。（二）合流制排水系统，是指将生活污水、工业废水和雨水混合在同渠内排出的排水系统。该系统又可分为直排式合流制排水系统和截流式排水系统。
按引导语核对前两项的归属
-/
def check_5e3af66f11c0_37 : Rule :=
  ⟨"本条例下列用语含义", .member, "建设项目，是指按照本条例规定落实海绵城市建设技术标准和规范的新建、改建、扩建项目", "合流制排水系统，是指将生活污水、工业废水和雨水混合在同渠内排出的排水系统。该系统又可分为直排式合流制排水系统和截流式排水系统"⟩
theorem rule_5e3af66f11c0_37 (e : Evidence) (i : Position) :
    review check_5e3af66f11c0_37 e i = .listed ↔
    e.applies check_5e3af66f11c0_37 i (words check_5e3af66f11c0_37 i) = .yes ∧
    e.fact check_5e3af66f11c0_37 i (words check_5e3af66f11c0_37 i) = .yes :=
  positive_iff check_5e3af66f11c0_37 e i
example : tests check_5e3af66f11c0_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

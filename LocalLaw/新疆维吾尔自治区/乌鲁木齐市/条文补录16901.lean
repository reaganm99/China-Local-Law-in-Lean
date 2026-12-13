import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第十七条（节选）　公共停车场管理者应当遵守下列规定：（一）在停车场出入口设置醒目的停车场标志并标明开放时间、停车泊位数量和收费标准；（二）保证标志、标线及交通安全设施正常使用；
按共同前提逐项核对前两项归属
-/
def check_3d742c8d7643_17 : Rule :=
  ⟨"公共停车场管理者应当遵守下列规定", .member, "在停车场出入口设置醒目的停车场标志并标明开放时间、停车泊位数量和收费标准", "保证标志、标线及交通安全设施正常使用"⟩
theorem rule_3d742c8d7643_17 (e : Evidence) (i : Position) :
    review check_3d742c8d7643_17 e i = .listed ↔
    e.applies check_3d742c8d7643_17 i (words check_3d742c8d7643_17 i) = .yes ∧
    e.fact check_3d742c8d7643_17 i (words check_3d742c8d7643_17 i) = .yes :=
  positive_iff check_3d742c8d7643_17 e i
example : tests check_3d742c8d7643_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

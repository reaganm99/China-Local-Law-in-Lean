import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第十八条（节选）　地下管线建设单位应当按照有关标准和要求以及下列规定，设置地下管线标志：（一）在管线本体或者规定位置设置标志；（二）以非开挖方式敷设地下管线的，设置地面永久性标志；
按引导语核对前两项的归属
-/
def check_d8dcdb765c55_18 : Rule :=
  ⟨"地下管线建设单位应当按照有关标准和要求以及下列规定，设置地下管线标志", .member, "在管线本体或者规定位置设置标志", "以非开挖方式敷设地下管线的，设置地面永久性标志"⟩
theorem rule_d8dcdb765c55_18 (e : Evidence) (i : Position) :
    review check_d8dcdb765c55_18 e i = .listed ↔
    e.applies check_d8dcdb765c55_18 i (words check_d8dcdb765c55_18 i) = .yes ∧
    e.fact check_d8dcdb765c55_18 i (words check_d8dcdb765c55_18 i) = .yes :=
  positive_iff check_d8dcdb765c55_18 e i
example : tests check_d8dcdb765c55_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第二十五条（节选）　任何单位和个人不得实施下列危及地下管线安全、妨碍地下管线正常使用的行为：（一）擅自占压地下管线及其养护管理通道；（二）损坏地下管线；
按引导语核对前两项禁止事项
-/
def check_d8dcdb765c55_25 : Rule :=
  ⟨"任何单位和个人不得实施下列危及地下管线安全、妨碍地下管线正常使用的行为", .ban, "擅自占压地下管线及其养护管理通道", "损坏地下管线"⟩
theorem rule_d8dcdb765c55_25 (e : Evidence) (i : Position) :
    review check_d8dcdb765c55_25 e i = .prohibited ↔
    e.applies check_d8dcdb765c55_25 i (words check_d8dcdb765c55_25 i) = .yes ∧
    e.fact check_d8dcdb765c55_25 i (words check_d8dcdb765c55_25 i) = .yes :=
  positive_iff check_d8dcdb765c55_25 e i
example : tests check_d8dcdb765c55_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第十一条（节选）　永泰城址保护对象包括：（一）城墙、南城门、护城河、涝池、文物建筑院落、水井、古树名木、石碑石刻、永泰小学等遗迹；（二）周边烽火台、校场、岳家祖坟、老虎城等遗存；
列举前两项归类核对
-/
def check_375f46d7720c_11 : Rule :=
  ⟨"永泰城址保护对象包括", .member, "城墙、南城门、护城河、涝池、文物建筑院落、水井、古树名木、石碑石刻、永泰小学等遗迹", "周边烽火台、校场、岳家祖坟、老虎城等遗存"⟩
theorem rule_375f46d7720c_11 (e : Evidence) (i : Position) :
    review check_375f46d7720c_11 e i = .listed ↔
    e.applies check_375f46d7720c_11 i (words check_375f46d7720c_11 i) = .yes ∧
    e.fact check_375f46d7720c_11 i (words check_375f46d7720c_11 i) = .yes :=
  positive_iff check_375f46d7720c_11 e i
example : tests check_375f46d7720c_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

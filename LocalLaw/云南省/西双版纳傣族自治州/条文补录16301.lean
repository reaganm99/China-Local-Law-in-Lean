import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第二十一条（节选）　单位和个人应当自觉维护乡村清洁，禁止下列行为：（一）随意堆放、倾倒、抛撒、焚烧生活垃圾；（二）随意倾倒、堆放、丢弃、遗撒建筑垃圾、工业废渣、渣土等；
按引导语核对前两项的归属
-/
def check_7444f6a4f3d9_21 : Rule :=
  ⟨"单位和个人应当自觉维护乡村清洁，禁止下列行为", .member, "随意堆放、倾倒、抛撒、焚烧生活垃圾", "随意倾倒、堆放、丢弃、遗撒建筑垃圾、工业废渣、渣土等"⟩
theorem rule_7444f6a4f3d9_21 (e : Evidence) (i : Position) :
    review check_7444f6a4f3d9_21 e i = .listed ↔
    e.applies check_7444f6a4f3d9_21 i (words check_7444f6a4f3d9_21 i) = .yes ∧
    e.fact check_7444f6a4f3d9_21 i (words check_7444f6a4f3d9_21 i) = .yes :=
  positive_iff check_7444f6a4f3d9_21 e i
example : tests check_7444f6a4f3d9_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

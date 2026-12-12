import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第十四条（节选）　立法规划和立法计划中的立法项目来源包括：（一）市人民代表大会代表提出的议案、建议；（二）有权提出地方性法规案的机关提出的立法建议项目；
列举前两项归类核对
-/
def check_5839faa4836e_14 : Rule :=
  ⟨"立法规划和立法计划中的立法项目来源包括", .member, "市人民代表大会代表提出的议案、建议", "有权提出地方性法规案的机关提出的立法建议项目"⟩
theorem rule_5839faa4836e_14 (e : Evidence) (i : Position) :
    review check_5839faa4836e_14 e i = .listed ↔
    e.applies check_5839faa4836e_14 i (words check_5839faa4836e_14 i) = .yes ∧
    e.fact check_5839faa4836e_14 i (words check_5839faa4836e_14 i) = .yes :=
  positive_iff check_5839faa4836e_14 e i
example : tests check_5839faa4836e_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第七条（节选）　浚县古城保护管理机构履行浚县古城保护具体职责：（一）研究制定并督促落实古城保护工作计划、实施方案；（二）统筹管理和使用古城修缮项目资金；
列举前两项归类核对
-/
def check_a41118621cb2_7 : Rule :=
  ⟨"浚县古城保护管理机构履行浚县古城保护具体职责", .member, "研究制定并督促落实古城保护工作计划、实施方案", "统筹管理和使用古城修缮项目资金"⟩
theorem rule_a41118621cb2_7 (e : Evidence) (i : Position) :
    review check_a41118621cb2_7 e i = .listed ↔
    e.applies check_a41118621cb2_7 i (words check_a41118621cb2_7 i) = .yes ∧
    e.fact check_a41118621cb2_7 i (words check_a41118621cb2_7 i) = .yes :=
  positive_iff check_a41118621cb2_7 e i
example : tests check_a41118621cb2_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第十三条（节选）　浚县古城保护对象包括：（一）明清古城墙、文治阁、文庙、碧霞宫、云溪桥等各级文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物；（二）黎阳仓、阳明书院等具有历史文化价值的遗址、遗迹、遗存；
列举前两项归类核对
-/
def check_a41118621cb2_13 : Rule :=
  ⟨"浚县古城保护对象包括", .member, "明清古城墙、文治阁、文庙、碧霞宫、云溪桥等各级文物保护单位，以及尚未核定公布为文物保护单位的不可移动文物", "黎阳仓、阳明书院等具有历史文化价值的遗址、遗迹、遗存"⟩
theorem rule_a41118621cb2_13 (e : Evidence) (i : Position) :
    review check_a41118621cb2_13 e i = .listed ↔
    e.applies check_a41118621cb2_13 i (words check_a41118621cb2_13 i) = .yes ∧
    e.fact check_a41118621cb2_13 i (words check_a41118621cb2_13 i) = .yes :=
  positive_iff check_a41118621cb2_13 e i
example : tests check_a41118621cb2_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

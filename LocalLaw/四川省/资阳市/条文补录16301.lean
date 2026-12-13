import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十一条（节选）　公民应当爱护公共环境、加强公共卫生，遵守下列行为规范：（一）不随地吐痰、吐口香糖、便溺，咳嗽喷嚏遮掩口鼻；（二）不乱扔塑料袋、烟蒂等废弃物，分类收集、定点投放生活垃圾；
按引导语核对前两项义务
-/
def check_8467c397cbfe_11 : Rule :=
  ⟨"公民应当爱护公共环境、加强公共卫生，遵守下列行为规范", .must, "不随地吐痰、吐口香糖、便溺，咳嗽喷嚏遮掩口鼻", "不乱扔塑料袋、烟蒂等废弃物，分类收集、定点投放生活垃圾"⟩
theorem rule_8467c397cbfe_11 (e : Evidence) (i : Position) :
    review check_8467c397cbfe_11 e i = .fulfilled ↔
    e.applies check_8467c397cbfe_11 i (words check_8467c397cbfe_11 i) = .yes ∧
    e.fact check_8467c397cbfe_11 i (words check_8467c397cbfe_11 i) = .yes :=
  positive_iff check_8467c397cbfe_11 e i
example : tests check_8467c397cbfe_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十六条（节选）　倡导和鼓励下列行为：（一）文明用餐，厉行节约、反对浪费，提倡使用公筷公勺；（二）绿色出行，优先选择步行、骑行或者乘坐公共交通工具；
按引导语核对前两项的归属
-/
def check_8467c397cbfe_16 : Rule :=
  ⟨"倡导和鼓励下列行为", .member, "文明用餐，厉行节约、反对浪费，提倡使用公筷公勺", "绿色出行，优先选择步行、骑行或者乘坐公共交通工具"⟩
theorem rule_8467c397cbfe_16 (e : Evidence) (i : Position) :
    review check_8467c397cbfe_16 e i = .listed ↔
    e.applies check_8467c397cbfe_16 i (words check_8467c397cbfe_16 i) = .yes ∧
    e.fact check_8467c397cbfe_16 i (words check_8467c397cbfe_16 i) = .yes :=
  positive_iff check_8467c397cbfe_16 e i
example : tests check_8467c397cbfe_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

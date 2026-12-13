import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三十一条（节选）　公民、法人和其他组织应当维护公共环境卫生，遵守下列文明行为规范：（一）保持公共场所干净整洁，按照规定分类投放生活垃圾，不得随地吐痰、便溺，不得随意丢弃果皮、纸屑、烟蒂、口香糖、塑料袋等废弃物，不得在室内公共场所、室内工作场所、公共交通工具内吸烟，不得在公共场所和公共设施上随意涂写、刻划，不得擅自散发、张贴小广告、小卡片等宣传品；（二）文明如厕，及时冲水，不得占用残障人士专用卫生间，不得在公共厕所墙壁上或者有关设施上涂写、刻画；
按引导语核对前两项的归属
-/
def check_44829883b391_31 : Rule :=
  ⟨"公民、法人和其他组织应当维护公共环境卫生，遵守下列文明行为规范", .member, "保持公共场所干净整洁，按照规定分类投放生活垃圾，不得随地吐痰、便溺，不得随意丢弃果皮、纸屑、烟蒂、口香糖、塑料袋等废弃物，不得在室内公共场所、室内工作场所、公共交通工具内吸烟，不得在公共场所和公共设施上随意涂写、刻划，不得擅自散发、张贴小广告、小卡片等宣传品", "文明如厕，及时冲水，不得占用残障人士专用卫生间，不得在公共厕所墙壁上或者有关设施上涂写、刻画"⟩
theorem rule_44829883b391_31 (e : Evidence) (i : Position) :
    review check_44829883b391_31 e i = .listed ↔
    e.applies check_44829883b391_31 i (words check_44829883b391_31 i) = .yes ∧
    e.fact check_44829883b391_31 i (words check_44829883b391_31 i) = .yes :=
  positive_iff check_44829883b391_31 e i
example : tests check_44829883b391_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第二十八条（节选）　驾驶电动车禁止下列行为：（一）逆向行驶或者超速行驶;（二）牵引动物或者不使用容器搭载动物；
按引导语核对前两项禁止事项
-/
def check_f3ddab4cf500_28 : Rule :=
  ⟨"驾驶电动车禁止下列行为", .ban, "逆向行驶或者超速行驶", "牵引动物或者不使用容器搭载动物"⟩
theorem rule_f3ddab4cf500_28 (e : Evidence) (i : Position) :
    review check_f3ddab4cf500_28 e i = .prohibited ↔
    e.applies check_f3ddab4cf500_28 i (words check_f3ddab4cf500_28 i) = .yes ∧
    e.fact check_f3ddab4cf500_28 i (words check_f3ddab4cf500_28 i) = .yes :=
  positive_iff check_f3ddab4cf500_28 e i
example : tests check_f3ddab4cf500_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement

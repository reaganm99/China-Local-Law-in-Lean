import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第十四条（节选）　在巴遗址遗迹保护范围内，禁止下列行为：（一）建坟、建窑、取土、采砂（石）等改变遗址遗迹环境、地形地貌现状；（二）擅自采集遗存文物；
按引导语核对前两项禁止事项
-/
def check_0938bb995836_14 : Rule :=
  ⟨"在巴遗址遗迹保护范围内，禁止下列行为", .ban, "建坟、建窑、取土、采砂（石）等改变遗址遗迹环境、地形地貌现状", "擅自采集遗存文物"⟩
theorem rule_0938bb995836_14 (e : Evidence) (i : Position) :
    review check_0938bb995836_14 e i = .prohibited ↔
    e.applies check_0938bb995836_14 i (words check_0938bb995836_14 i) = .yes ∧
    e.fact check_0938bb995836_14 i (words check_0938bb995836_14 i) = .yes :=
  positive_iff check_0938bb995836_14 e i
example : tests check_0938bb995836_14 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第十条（节选）　公民应当自觉遵守下列公共环境卫生、安全行为规范：（一）不随地吐痰、便溺、丢垃圾、倒污水，减少垃圾生成，实施分类投放。（二）不攀折树竹花草，不践踏、损毁园林绿地。
按引导语核对前两项义务
-/
def check_18b744163704_10 : Rule :=
  ⟨"公民应当自觉遵守下列公共环境卫生、安全行为规范", .must, "不随地吐痰、便溺、丢垃圾、倒污水，减少垃圾生成，实施分类投放", "不攀折树竹花草，不践踏、损毁园林绿地"⟩
theorem rule_18b744163704_10 (e : Evidence) (i : Position) :
    review check_18b744163704_10 e i = .fulfilled ↔
    e.applies check_18b744163704_10 i (words check_18b744163704_10 i) = .yes ∧
    e.fact check_18b744163704_10 i (words check_18b744163704_10 i) = .yes :=
  positive_iff check_18b744163704_10 e i
example : tests check_18b744163704_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement

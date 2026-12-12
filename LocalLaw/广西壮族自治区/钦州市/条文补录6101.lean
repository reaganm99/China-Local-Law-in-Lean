import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第二十六条（节选）　青年水闸东西干渠补水、灌溉和排涝应当按照下列要求科学合理开展：（一）与周边分散的景观和生态资源较好的池塘、沟渠等水域进行连通，构建完备的水网体系，实现水流贯通互补；（二）制定干渠农业灌溉用水调度方案，保证农业灌溉用水的流量调配；
列举前两项分别核对
-/
def check_47ceeebc13d5_26 : Rule :=
  ⟨"青年水闸东西干渠补水、灌溉和排涝应当按照下列要求科学合理开展", .must, "与周边分散的景观和生态资源较好的池塘、沟渠等水域进行连通，构建完备的水网体系，实现水流贯通互补", "制定干渠农业灌溉用水调度方案，保证农业灌溉用水的流量调配"⟩
theorem rule_47ceeebc13d5_26 (e : Evidence) (i : Position) :
    review check_47ceeebc13d5_26 e i = .fulfilled ↔
    e.applies check_47ceeebc13d5_26 i (words check_47ceeebc13d5_26 i) = .yes ∧
    e.fact check_47ceeebc13d5_26 i (words check_47ceeebc13d5_26 i) = .yes :=
  positive_iff check_47ceeebc13d5_26 e i
example : tests check_47ceeebc13d5_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement

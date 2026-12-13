import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第六条（节选）　传统村落所在地乡（镇）人民政府履行下列职责：（一）配合做好传统村落保护发展规划的编制和实施；（二）负责传统村落的管理、维护和风貌整治；
列举前两项归类核对
-/
def check_2523b0ec3d4b_6 : Rule :=
  ⟨"传统村落所在地乡（镇）人民政府履行下列职责", .member, "配合做好传统村落保护发展规划的编制和实施", "负责传统村落的管理、维护和风貌整治"⟩
theorem rule_2523b0ec3d4b_6 (e : Evidence) (i : Position) :
    review check_2523b0ec3d4b_6 e i = .listed ↔
    e.applies check_2523b0ec3d4b_6 i (words check_2523b0ec3d4b_6 i) = .yes ∧
    e.fact check_2523b0ec3d4b_6 i (words check_2523b0ec3d4b_6 i) = .yes :=
  positive_iff check_2523b0ec3d4b_6 e i
example : tests check_2523b0ec3d4b_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第二十四条（节选）　在城镇道路、人行道、桥梁、地下通道等公共交通及设施上，禁止下列行为：（一）在未施划停车标识的区域停放车辆；（二）堆放物品阻碍道路通行；
列举前两项禁止核对
-/
def check_925c3ed63582_24 : Rule :=
  ⟨"在城镇道路、人行道、桥梁、地下通道等公共交通及设施上，禁止下列行为", .ban, "在未施划停车标识的区域停放车辆", "堆放物品阻碍道路通行"⟩
theorem rule_925c3ed63582_24 (e : Evidence) (i : Position) :
    review check_925c3ed63582_24 e i = .prohibited ↔
    e.applies check_925c3ed63582_24 i (words check_925c3ed63582_24 i) = .yes ∧
    e.fact check_925c3ed63582_24 i (words check_925c3ed63582_24 i) = .yes :=
  positive_iff check_925c3ed63582_24 e i
example : tests check_925c3ed63582_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四十六条（节选）　各类贸易市场管理应当符合下列要求：（一）贸易市场的设置应当符合城镇规划；（二）保持市场周边环境整洁，无场外经营、堆放货物、车辆乱停现象；
列举前两项分别核对
-/
def check_925c3ed63582_46 : Rule :=
  ⟨"各类贸易市场管理应当符合下列要求", .must, "贸易市场的设置应当符合城镇规划", "保持市场周边环境整洁，无场外经营、堆放货物、车辆乱停现象"⟩
theorem rule_925c3ed63582_46 (e : Evidence) (i : Position) :
    review check_925c3ed63582_46 e i = .fulfilled ↔
    e.applies check_925c3ed63582_46 i (words check_925c3ed63582_46 i) = .yes ∧
    e.fact check_925c3ed63582_46 i (words check_925c3ed63582_46 i) = .yes :=
  positive_iff check_925c3ed63582_46 e i
example : tests check_925c3ed63582_46 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement

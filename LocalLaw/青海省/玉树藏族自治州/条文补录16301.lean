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
第二十五条（节选）　在传统村落保护范围内，禁止下列行为：（一）破坏传统格局和历史风貌的开山、采石、取土、开矿等活动；（二）占用传统村落保护发展规划确定保留的生态绿地、河湖水系、道路等自然景观和历史环境要素；
按引导语核对前两项禁止事项
-/
def check_2523b0ec3d4b_25 : Rule :=
  ⟨"在传统村落保护范围内，禁止下列行为", .ban, "破坏传统格局和历史风貌的开山、采石、取土、开矿等活动", "占用传统村落保护发展规划确定保留的生态绿地、河湖水系、道路等自然景观和历史环境要素"⟩
theorem rule_2523b0ec3d4b_25 (e : Evidence) (i : Position) :
    review check_2523b0ec3d4b_25 e i = .prohibited ↔
    e.applies check_2523b0ec3d4b_25 i (words check_2523b0ec3d4b_25 i) = .yes ∧
    e.fact check_2523b0ec3d4b_25 i (words check_2523b0ec3d4b_25 i) = .yes :=
  positive_iff check_2523b0ec3d4b_25 e i
example : tests check_2523b0ec3d4b_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十九条（节选）　未经主管部门批准，不得擅自在建（构）筑物上从事下列行为：（一）在外墙面新开、改开门窗或者破窗改门；（二）在走廊、过道、阴阳台、屋顶等部位乱搭乱建、乱拉乱挂、乱堆乱放；
按引导语核对前两项的归属
-/
def check_925c3ed63582_19 : Rule :=
  ⟨"未经主管部门批准，不得擅自在建（构）筑物上从事下列行为", .member, "在外墙面新开、改开门窗或者破窗改门", "在走廊、过道、阴阳台、屋顶等部位乱搭乱建、乱拉乱挂、乱堆乱放"⟩
theorem rule_925c3ed63582_19 (e : Evidence) (i : Position) :
    review check_925c3ed63582_19 e i = .listed ↔
    e.applies check_925c3ed63582_19 i (words check_925c3ed63582_19 i) = .yes ∧
    e.fact check_925c3ed63582_19 i (words check_925c3ed63582_19 i) = .yes :=
  positive_iff check_925c3ed63582_19 e i
example : tests check_925c3ed63582_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三十六条（节选）　城镇排水设施及其安全区划范围内禁止下列行为：（一）堵塞、损坏排水设施；（二）擅自接入、改建和占（跨）压排水设施；
按引导语核对前两项禁止事项
-/
def check_925c3ed63582_36 : Rule :=
  ⟨"城镇排水设施及其安全区划范围内禁止下列行为", .ban, "堵塞、损坏排水设施", "擅自接入、改建和占（跨）压排水设施"⟩
theorem rule_925c3ed63582_36 (e : Evidence) (i : Position) :
    review check_925c3ed63582_36 e i = .prohibited ↔
    e.applies check_925c3ed63582_36 i (words check_925c3ed63582_36 i) = .yes ∧
    e.fact check_925c3ed63582_36 i (words check_925c3ed63582_36 i) = .yes :=
  positive_iff check_925c3ed63582_36 e i
example : tests check_925c3ed63582_36 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第六十五条（节选）　违反本条例第二十七条规定，有下列行为的，责令停止侵害、限期改正，可以并处罚款；造成损失的，应当负赔偿责任：（一）向公园、湿地保护区排放生活污水、倾倒废弃物的，处二百元以上二千元以下的罚款；（二）损坏城镇绿化设施的，处二百元以上一千元以下的罚款；
按引导语核对前两项的归属
-/
def check_925c3ed63582_65 : Rule :=
  ⟨"违反本条例第二十七条规定，有下列行为的，责令停止侵害、限期改正，可以并处罚款；造成损失的，应当负赔偿责任", .member, "向公园、湿地保护区排放生活污水、倾倒废弃物的，处二百元以上二千元以下的罚款", "损坏城镇绿化设施的，处二百元以上一千元以下的罚款"⟩
theorem rule_925c3ed63582_65 (e : Evidence) (i : Position) :
    review check_925c3ed63582_65 e i = .listed ↔
    e.applies check_925c3ed63582_65 i (words check_925c3ed63582_65 i) = .yes ∧
    e.fact check_925c3ed63582_65 i (words check_925c3ed63582_65 i) = .yes :=
  positive_iff check_925c3ed63582_65 e i
example : tests check_925c3ed63582_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

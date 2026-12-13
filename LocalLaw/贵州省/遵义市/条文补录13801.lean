import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第十五条（节选）　婚丧嫁娶、商务活动等集体用餐的组织者应当自觉抵制铺张浪费、攀比等陋习，合理选择用餐形式、餐品种类和数量，从简用餐，避免造成浪费。
适用语境与履行义务
-/
def check_ae4a7c487d4c_15 : Rule :=
  ⟨"婚丧嫁娶、商务活动等集体用餐的组织者", "婚丧嫁娶、商务活动等集体用餐的组织者", "", "自觉抵制铺张浪费、攀比等陋习，合理选择用餐形式、餐品种类和数量，从简用餐，避免造成浪费", .duty⟩
theorem rule_ae4a7c487d4c_15 (e : Evidence) :
    review check_ae4a7c487d4c_15 e = outcome check_ae4a7c487d4c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae4a7c487d4c_15.context = .yes ∧ e.party check_ae4a7c487d4c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae4a7c487d4c_15.action = .yes ∧ qualification check_ae4a7c487d4c_15 e = .yes :=
  review_iff check_ae4a7c487d4c_15 e
example : tests check_ae4a7c487d4c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第十一条（节选）　任何单位和个人都有保护市辖区集中式饮用水水源的义务，对污染饮用水水源、破坏饮用水水环境及其保护设施的行为，有权进行劝阻和举报。
适用语境与行使权利
-/
def check_45ea263bbe27_11 : Rule :=
  ⟨"任何单位和个人都有保护市辖区集中式饮用水水源的义务，对污染饮用水水源、破坏饮用水水环境及其保护设施的行为", "任何单位和个人都有保护市辖区集中式饮用水水源的义务，对污染饮用水水源、破坏饮用水水环境及其保护设施的行为", "", "进行劝阻和举报", .right⟩
theorem rule_45ea263bbe27_11 (e : Evidence) :
    review check_45ea263bbe27_11 e = outcome check_45ea263bbe27_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_45ea263bbe27_11.context = .yes ∧ e.party check_45ea263bbe27_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45ea263bbe27_11.action = .yes ∧ qualification check_45ea263bbe27_11 e = .yes :=
  review_iff check_45ea263bbe27_11 e
example : tests check_45ea263bbe27_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十条（节选）　市、县级人民政府应当按照现代山地特色高效农业发展规划，坚持生态优先、绿色发展，优化农业产业布局，推动产业发展集约化、差异化、适度规模化。
适用语境与履行义务
-/
def check_6e353f3c5383_10 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "按照现代山地特色高效农业发展规划，坚持生态优先、绿色发展，优化农业产业布局，推动产业发展集约化、差异化、适度规模化", .duty⟩
theorem rule_6e353f3c5383_10 (e : Evidence) :
    review check_6e353f3c5383_10 e = outcome check_6e353f3c5383_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e353f3c5383_10.context = .yes ∧ e.party check_6e353f3c5383_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e353f3c5383_10.action = .yes ∧ qualification check_6e353f3c5383_10 e = .yes :=
  review_iff check_6e353f3c5383_10 e
example : tests check_6e353f3c5383_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第十三条（节选）　红高粱生产环境保护区内应当科学种植养殖，优化农业产业结构，发展生态循环农业，防治农业面源污染。
适用语境与履行义务
-/
def check_784c67c78cf2_13 : Rule :=
  ⟨"红高粱生产环境保护区内", "红高粱生产环境保护区内", "", "科学种植养殖，优化农业产业结构，发展生态循环农业，防治农业面源污染", .duty⟩
theorem rule_784c67c78cf2_13 (e : Evidence) :
    review check_784c67c78cf2_13 e = outcome check_784c67c78cf2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_784c67c78cf2_13.context = .yes ∧ e.party check_784c67c78cf2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_784c67c78cf2_13.action = .yes ∧ qualification check_784c67c78cf2_13 e = .yes :=
  review_iff check_784c67c78cf2_13 e
example : tests check_784c67c78cf2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第二十一条（节选）　州、县（市）人民政府应当加强特色建筑、传统民居建造技术工匠、人才培养，鼓励、支持职业技术院校、建筑、文化研究等机构培养工匠型建筑技术人才。
明示主体的整句履行义务
-/
def check_0425870c453e_21 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "加强特色建筑、传统民居建造技术工匠、人才培养，鼓励、支持职业技术院校、建筑、文化研究等机构培养工匠型建筑技术人才", .duty⟩
theorem rule_0425870c453e_21 (e : Evidence) :
    review check_0425870c453e_21 e = outcome check_0425870c453e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0425870c453e_21.context = .yes ∧ e.party check_0425870c453e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0425870c453e_21.action = .yes ∧ qualification check_0425870c453e_21 e = .yes :=
  review_iff check_0425870c453e_21 e
example : tests check_0425870c453e_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《楚雄彝族自治州城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da
原文节选
第十七条（节选）　州、县（市）、乡（镇）人民政府应当统筹规划建设道路、电力、通信、供水、教育、文化、医疗卫生、养老、防洪排涝、垃圾和污水收集处理等设施，逐步推进水、电、路、通信等基础设施城乡联网。
明示主体的整句履行义务
-/
def check_64ed5c446ae3_17 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "州、县（市）、乡（镇）人民政府", "", "统筹规划建设道路、电力、通信、供水、教育、文化、医疗卫生、养老、防洪排涝、垃圾和污水收集处理等设施，逐步推进水、电、路、通信等基础设施城乡联网", .duty⟩
theorem rule_64ed5c446ae3_17 (e : Evidence) :
    review check_64ed5c446ae3_17 e = outcome check_64ed5c446ae3_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ed5c446ae3_17.context = .yes ∧ e.party check_64ed5c446ae3_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ed5c446ae3_17.action = .yes ∧ qualification check_64ed5c446ae3_17 e = .yes :=
  review_iff check_64ed5c446ae3_17 e
example : tests check_64ed5c446ae3_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

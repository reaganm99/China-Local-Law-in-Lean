import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三十七条（节选）　不符合基本条件的议案，大会秘书处和省人民代表大会常务委员会代表工作机构可以建议提案人进行修改、完善，或者改作代表建议、批评和意见提出。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_e331197abdc3_37 : Rule :=
  ⟨"不符合基本条件的议案", "大会秘书处和省人民代表大会常务委员会代表工作机构", "", "建议提案人进行修改、完善，或者改作代表建议、批评和意见提出", .choice⟩
theorem rule_e331197abdc3_37 (e : Evidence) :
    review check_e331197abdc3_37 e = outcome check_e331197abdc3_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e331197abdc3_37.context = .yes ∧ e.party check_e331197abdc3_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e331197abdc3_37.action = .yes ∧ qualification check_e331197abdc3_37 e = .yes :=
  review_iff check_e331197abdc3_37 e
example : tests check_e331197abdc3_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第三条（节选）　计划审查监督工作应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，坚持正确监督、有效监督、依法监督，立足新发展阶段，贯彻新发展理念，服务构建新发展格局，因地制宜发展新质生产力，加快建设经济强省、美丽河北，促进高质量发展。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_d0deee9a156b_3 : Rule :=
  ⟨"计划审查监督工作", "计划审查监督工作", "", "坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，坚持正确监督、有效监督、依法监督，立足新发展阶段，贯彻新发展理念，服务构建新发展格局，因地制宜发展新质生产力，加快建设经济强省、美丽河北，促进高质量发展", .duty⟩
theorem rule_d0deee9a156b_3 (e : Evidence) :
    review check_d0deee9a156b_3 e = outcome check_d0deee9a156b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0deee9a156b_3.context = .yes ∧ e.party check_d0deee9a156b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0deee9a156b_3.action = .yes ∧ qualification check_d0deee9a156b_3 e = .yes :=
  review_iff check_d0deee9a156b_3 e
example : tests check_d0deee9a156b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第三条（节选）　节约用水工作应当坚持节水优先、空间均衡、系统治理、两手发力的治水思路，遵循统筹规划、科学配置，总量控制、高效利用，因地制宜、分类指导的原则，依法管水，节约用水，落实水资源刚性约束制度，建立健全党委领导、政府主导、部门履职、市场调节、公众参与的机制。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_353a25516855_3 : Rule :=
  ⟨"节约用水工作", "节约用水工作", "", "坚持节水优先、空间均衡、系统治理、两手发力的治水思路，遵循统筹规划、科学配置，总量控制、高效利用，因地制宜、分类指导的原则，依法管水，节约用水，落实水资源刚性约束制度，建立健全党委领导、政府主导、部门履职、市场调节、公众参与的机制", .duty⟩
theorem rule_353a25516855_3 (e : Evidence) :
    review check_353a25516855_3 e = outcome check_353a25516855_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_353a25516855_3.context = .yes ∧ e.party check_353a25516855_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_353a25516855_3.action = .yes ∧ qualification check_353a25516855_3 e = .yes :=
  review_iff check_353a25516855_3 e
example : tests check_353a25516855_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

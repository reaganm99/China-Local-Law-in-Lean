import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第四条（节选）　“景德镇制”陶瓷保护应当遵循政府引导、行业自律，品牌保护、规范使用，公众参与、申请自愿的原则。
适用语境与履行义务
-/
def check_efecfacbb795_4 : Rule :=
  ⟨"“景德镇制”陶瓷保护", "“景德镇制”陶瓷保护", "", "遵循政府引导、行业自律，品牌保护、规范使用，公众参与、申请自愿的原则", .duty⟩
theorem rule_efecfacbb795_4 (e : Evidence) :
    review check_efecfacbb795_4 e = outcome check_efecfacbb795_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_efecfacbb795_4.context = .yes ∧ e.party check_efecfacbb795_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efecfacbb795_4.action = .yes ∧ qualification check_efecfacbb795_4 e = .yes :=
  review_iff check_efecfacbb795_4 e
example : tests check_efecfacbb795_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第九条（节选）　“景德镇制”陶瓷标准的制定应当在陶瓷生产技术发展水平和社会实践经验的基础上，保证“景德镇制”陶瓷标准的科学性、规范性、时效性，体现景德镇陶瓷产品的原产地、生产工艺、质量等特定品质。
适用语境与履行义务
-/
def check_efecfacbb795_9 : Rule :=
  ⟨"“景德镇制”陶瓷标准的制定", "“景德镇制”陶瓷标准的制定", "", "在陶瓷生产技术发展水平和社会实践经验的基础上，保证“景德镇制”陶瓷标准的科学性、规范性、时效性，体现景德镇陶瓷产品的原产地、生产工艺、质量等特定品质", .duty⟩
theorem rule_efecfacbb795_9 (e : Evidence) :
    review check_efecfacbb795_9 e = outcome check_efecfacbb795_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_efecfacbb795_9.context = .yes ∧ e.party check_efecfacbb795_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efecfacbb795_9.action = .yes ∧ qualification check_efecfacbb795_9 e = .yes :=
  review_iff check_efecfacbb795_9 e
example : tests check_efecfacbb795_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立不文明行为投诉、举报、受理、处理工作机制。
适用语境与履行义务
-/
def check_1a007cf594d0_25 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "建立不文明行为投诉、举报、受理、处理工作机制", .duty⟩
theorem rule_1a007cf594d0_25 (e : Evidence) :
    review check_1a007cf594d0_25 e = outcome check_1a007cf594d0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a007cf594d0_25.context = .yes ∧ e.party check_1a007cf594d0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a007cf594d0_25.action = .yes ∧ qualification check_1a007cf594d0_25 e = .yes :=
  review_iff check_1a007cf594d0_25 e
example : tests check_1a007cf594d0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

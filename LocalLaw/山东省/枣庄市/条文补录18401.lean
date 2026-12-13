import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第十五条（节选）　公安、交通运输、住房和城乡建设、城市管理等部门或者镇人民政府、街道办事处应当根据各自职责在学校门前及周边道路设置规范的警告、限速、禁鸣、让行等交通标志、标线，
首项明确行为的履行义务
-/
def check_97450335b7fc_15 : Rule :=
  ⟨"本条适用范围与共同条件", "公安、交通运输、住房和城乡建设、城市管理等部门或者镇人民政府、街道办事处", "", "根据各自职责在学校门前及周边道路设置规范的警告、限速、禁鸣、让行等交通标志、标线", .duty⟩
theorem rule_97450335b7fc_15 (e : Evidence) :
    review check_97450335b7fc_15 e = outcome check_97450335b7fc_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_97450335b7fc_15.context = .yes ∧ e.party check_97450335b7fc_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97450335b7fc_15.action = .yes ∧ qualification check_97450335b7fc_15 e = .yes :=
  review_iff check_97450335b7fc_15 e
example : tests check_97450335b7fc_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第九条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，依照法律规定的权限，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，
首项明确行为的选择办理
-/
def check_1a1ff0c24bb8_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，依照法律规定的权限，", "本分句依上下文确定的适用主体", "", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .choice⟩
theorem rule_1a1ff0c24bb8_9 (e : Evidence) :
    review check_1a1ff0c24bb8_9 e = outcome check_1a1ff0c24bb8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a1ff0c24bb8_9.context = .yes ∧ e.party check_1a1ff0c24bb8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a1ff0c24bb8_9.action = .yes ∧ qualification check_1a1ff0c24bb8_9 e = .yes :=
  review_iff check_1a1ff0c24bb8_9 e
example : tests check_1a1ff0c24bb8_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三十二条（节选）　文化和旅游、教育等部门应当挖掘铁道游击队、台儿庄大战、运河支队等具有代表性的爱国主义教育资源，
首项明确行为的履行义务
-/
def check_fbddfb168f8a_32 : Rule :=
  ⟨"本条适用范围与共同条件", "文化和旅游、教育等部门", "", "挖掘铁道游击队、台儿庄大战、运河支队等具有代表性的爱国主义教育资源", .duty⟩
theorem rule_fbddfb168f8a_32 (e : Evidence) :
    review check_fbddfb168f8a_32 e = outcome check_fbddfb168f8a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbddfb168f8a_32.context = .yes ∧ e.party check_fbddfb168f8a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbddfb168f8a_32.action = .yes ∧ qualification check_fbddfb168f8a_32 e = .yes :=
  review_iff check_fbddfb168f8a_32 e
example : tests check_fbddfb168f8a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

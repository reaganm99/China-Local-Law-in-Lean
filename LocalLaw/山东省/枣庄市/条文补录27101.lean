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
第三十二条（节选）　文化和旅游、新闻出版、公安、市场监督管理、网信等部门应当依法查处学校周边制售、传播含有宣扬淫秽、色情、暴力、邪教、迷信、赌博、引诱自杀等危害学生身心健康内容的图书、音像制品和网络信息等的单位和个人。
整句前提与履行义务
-/
def check_97450335b7fc_32 : Rule :=
  ⟨"文化和旅游、新闻出版、公安、市场监督管理、网信等部门", "文化和旅游、新闻出版、公安、市场监督管理、网信等部门", "依法", "查处学校周边制售、传播含有宣扬淫秽、色情、暴力、邪教、迷信、赌博、引诱自杀等危害学生身心健康内容的图书、音像制品和网络信息等的单位和个人", .duty⟩
theorem rule_97450335b7fc_32 (e : Evidence) :
    review check_97450335b7fc_32 e = outcome check_97450335b7fc_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_97450335b7fc_32.context = .yes ∧ e.party check_97450335b7fc_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97450335b7fc_32.action = .yes ∧ qualification check_97450335b7fc_32 e = .yes :=
  review_iff check_97450335b7fc_32 e
example : tests check_97450335b7fc_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement

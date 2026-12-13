import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十七条（节选）　兴义市人民政府和安龙县人民政府应当统一规划万峰湖休闲垂钓区域和禁止垂钓区域，合理布局建设符合生态环保和安全规范的休闲垂钓服务设施。
分句前提与独立义务核查
-/
def check_aa39033faa96_17 : Rule :=
  ⟨"本条适用范围与共同条件", "兴义市人民政府和安龙县人民政府", "统一", "规划万峰湖休闲垂钓区域和禁止垂钓区域", .duty⟩
theorem rule_aa39033faa96_17 (e : Evidence) :
    review check_aa39033faa96_17 e = outcome check_aa39033faa96_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa39033faa96_17.context = .yes ∧ e.party check_aa39033faa96_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa39033faa96_17.action = .yes ∧ qualification check_aa39033faa96_17 e = .yes :=
  review_iff check_aa39033faa96_17 e
example : tests check_aa39033faa96_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第十三条（节选）　自治州人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对自治条例、单行条例、地方性法规案进行统一审议，向主席团提出审议结果报告和自治条例、单行条例、地方性法规的草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团审议通过后，印发会议。
分句前提与独立义务核查
-/
def check_236d998a8ac7_13 : Rule :=
  ⟨"自治州人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对自治条例、单行条例、地方性法规案进行统一审议，向主席团提出审议结果报告和自治条例、单行条例、地方性法规的草案修改稿", "对重要的不同意见", "", "在审议结果报告中予以说明", .duty⟩
theorem rule_236d998a8ac7_13 (e : Evidence) :
    review check_236d998a8ac7_13 e = outcome check_236d998a8ac7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_236d998a8ac7_13.context = .yes ∧ e.party check_236d998a8ac7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_236d998a8ac7_13.action = .yes ∧ qualification check_236d998a8ac7_13 e = .yes :=
  review_iff check_236d998a8ac7_13 e
example : tests check_236d998a8ac7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

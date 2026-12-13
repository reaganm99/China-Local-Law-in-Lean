import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案经各代表团审议后，由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明。
指定事件之后的办理记录
-/
def check_76f97ed2bf2d_23 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案经各代表团审议", "由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明", .after⟩
theorem rule_76f97ed2bf2d_23 (e : Evidence) :
    recordedInPhase check_76f97ed2bf2d_23 e = true ↔ e.sameCase = true ∧
    e.context check_76f97ed2bf2d_23.anchor = .yes ∧ e.occurrence check_76f97ed2bf2d_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_76f97ed2bf2d_23.mode e = true :=
  timing_iff check_76f97ed2bf2d_23 e
example : tests check_76f97ed2bf2d_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第十三条（节选）　文物主管部门对于申报或者推荐的工业遗产项目进行调查、评估，提出工业遗产建议名录，采取公示、听证等方式征求所有权人、使用人以及社会公众意见后，经专家委员会评审认定，报市人民政府批准公布。
指定事件之后的办理记录
-/
def check_0e2179c0ff4c_13 : Rule :=
  ⟨"文物主管部门对于申报或者推荐的工业遗产项目进行调查、评估，提出工业遗产建议名录，采取公示、听证等方式征求所有权人、使用人以及社会公众意见", "经专家委员会评审认定，报市人民政府批准公布", .after⟩
theorem rule_0e2179c0ff4c_13 (e : Evidence) :
    recordedInPhase check_0e2179c0ff4c_13 e = true ↔ e.sameCase = true ∧
    e.context check_0e2179c0ff4c_13.anchor = .yes ∧ e.occurrence check_0e2179c0ff4c_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0e2179c0ff4c_13.mode e = true :=
  timing_iff check_0e2179c0ff4c_13 e
example : tests check_0e2179c0ff4c_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

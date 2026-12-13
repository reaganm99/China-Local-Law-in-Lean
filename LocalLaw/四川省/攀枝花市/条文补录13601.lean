import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第十一条（节选）　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，市人民政府生态环境主管部门会同教育等主管部门对可能产生噪声影响的活动，作出时间和区域的限制性规定，并于七日前向社会公告。
活动期间的办理记录
-/
def check_c131f019448e_11 : Rule :=
  ⟨"在举行中等学校招生考试、高等学校招生统一考试等特殊活动", "市人民政府生态环境主管部门会同教育等主管部门对可能产生噪声影响的活动，作出时间和区域的限制性规定，并于七日前向社会公告", .within⟩
theorem rule_c131f019448e_11 (e : Evidence) :
    recordedInPhase check_c131f019448e_11 e = true ↔ e.sameCase = true ∧
    e.context check_c131f019448e_11.anchor = .yes ∧ e.occurrence check_c131f019448e_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c131f019448e_11.mode e = true :=
  timing_iff check_c131f019448e_11 e
example : tests check_c131f019448e_11 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第四十八条（节选）　地方性法规公布后，及时在《攀枝花市人民代表大会常务委员会公报》、攀枝花人大网和《攀枝花日报》上刊载。
指定事件之后的办理记录
-/
def check_9f0735402250_48 : Rule :=
  ⟨"地方性法规公布", "及时在《攀枝花市人民代表大会常务委员会公报》、攀枝花人大网和《攀枝花日报》上刊载", .after⟩
theorem rule_9f0735402250_48 (e : Evidence) :
    recordedInPhase check_9f0735402250_48 e = true ↔ e.sameCase = true ∧
    e.context check_9f0735402250_48.anchor = .yes ∧ e.occurrence check_9f0735402250_48.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9f0735402250_48.mode e = true :=
  timing_iff check_9f0735402250_48 e
example : tests check_9f0735402250_48 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

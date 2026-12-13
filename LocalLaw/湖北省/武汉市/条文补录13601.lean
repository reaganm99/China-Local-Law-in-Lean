import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第十六条（节选）　宗教活动场所新建、改建、扩建，应当征得有权批准的人民政府宗教事务部门或者管委会的同意后，方可办理其他有关手续。
指定事件之后的办理记录
-/
def check_95f689ff31a6_16 : Rule :=
  ⟨"宗教活动场所新建、改建、扩建，应当征得有权批准的人民政府宗教事务部门或者管委会的同意", "方可办理其他有关手续", .after⟩
theorem rule_95f689ff31a6_16 (e : Evidence) :
    recordedInPhase check_95f689ff31a6_16 e = true ↔ e.sameCase = true ∧
    e.context check_95f689ff31a6_16.anchor = .yes ∧ e.occurrence check_95f689ff31a6_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_95f689ff31a6_16.mode e = true :=
  timing_iff check_95f689ff31a6_16 e
example : tests check_95f689ff31a6_16 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第二十六条（节选）　取得从业资格证的驾驶员，应当经交通运输主管部门从业资格注册后，方可从事客运出租汽车服务。
指定事件之后的办理记录
-/
def check_4def67cc9945_26 : Rule :=
  ⟨"取得从业资格证的驾驶员，应当经交通运输主管部门从业资格注册", "方可从事客运出租汽车服务", .after⟩
theorem rule_4def67cc9945_26 (e : Evidence) :
    recordedInPhase check_4def67cc9945_26 e = true ↔ e.sameCase = true ∧
    e.context check_4def67cc9945_26.anchor = .yes ∧ e.occurrence check_4def67cc9945_26.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4def67cc9945_26.mode e = true :=
  timing_iff check_4def67cc9945_26 e
example : tests check_4def67cc9945_26 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

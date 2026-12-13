import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第四十九条（节选）　本选区投票结束后，由监票、计票人员和选举委员会委派的人员核对投票人数和票数，作出记录，并由监票人签字。
指定事件之后的办理记录
-/
def check_6c08b68ed8d9_49 : Rule :=
  ⟨"本选区投票结束", "由监票、计票人员和选举委员会委派的人员核对投票人数和票数，作出记录，并由监票人签字", .after⟩
theorem rule_6c08b68ed8d9_49 (e : Evidence) :
    recordedInPhase check_6c08b68ed8d9_49 e = true ↔ e.sameCase = true ∧
    e.context check_6c08b68ed8d9_49.anchor = .yes ∧ e.occurrence check_6c08b68ed8d9_49.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6c08b68ed8d9_49.mode e = true :=
  timing_iff check_6c08b68ed8d9_49 e
example : tests check_6c08b68ed8d9_49 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第三十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，根据需要，常务委员会法制工作委员会可以会同常务委员会有关工作机构，对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
指定事件之前的办理记录
-/
def check_2f5eb3d9452c_36 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告", "根据需要，常务委员会法制工作委员会可以会同常务委员会有关工作机构，对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估", .before⟩
theorem rule_2f5eb3d9452c_36 (e : Evidence) :
    recordedInPhase check_2f5eb3d9452c_36 e = true ↔ e.sameCase = true ∧
    e.context check_2f5eb3d9452c_36.anchor = .yes ∧ e.occurrence check_2f5eb3d9452c_36.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2f5eb3d9452c_36.mode e = true :=
  timing_iff check_2f5eb3d9452c_36 e
example : tests check_2f5eb3d9452c_36 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第十九条（节选）　职工按照国家规定的退休年龄办理退休手续后，按照本条例的规定享受基本养老保险待遇。
指定事件之后的办理记录
-/
def check_8f06f2d45a09_19 : Rule :=
  ⟨"职工按照国家规定的退休年龄办理退休手续", "按照本条例的规定享受基本养老保险待遇", .after⟩
theorem rule_8f06f2d45a09_19 (e : Evidence) :
    recordedInPhase check_8f06f2d45a09_19 e = true ↔ e.sameCase = true ∧
    e.context check_8f06f2d45a09_19.anchor = .yes ∧ e.occurrence check_8f06f2d45a09_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8f06f2d45a09_19.mode e = true :=
  timing_iff check_8f06f2d45a09_19 e
example : tests check_8f06f2d45a09_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

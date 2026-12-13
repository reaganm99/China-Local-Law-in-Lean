import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第六条（节选）　在市人民代表大会闭会期间，根据市人大常委会主任会议的提名，任免市人民代表大会专门委员会的个别副主任委员和部分委员。
活动期间的办理记录
-/
def check_9fe493ce44e8_6 : Rule :=
  ⟨"在市人民代表大会闭会", "根据市人大常委会主任会议的提名，任免市人民代表大会专门委员会的个别副主任委员和部分委员", .within⟩
theorem rule_9fe493ce44e8_6 (e : Evidence) :
    recordedInPhase check_9fe493ce44e8_6 e = true ↔ e.sameCase = true ∧
    e.context check_9fe493ce44e8_6.anchor = .yes ∧ e.occurrence check_9fe493ce44e8_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9fe493ce44e8_6.mode e = true :=
  timing_iff check_9fe493ce44e8_6 e
example : tests check_9fe493ce44e8_6 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第八条（节选）　在市人民代表大会闭会期间，决定个别副市长的任免。
活动期间的办理记录
-/
def check_9fe493ce44e8_8 : Rule :=
  ⟨"在市人民代表大会闭会", "决定个别副市长的任免", .within⟩
theorem rule_9fe493ce44e8_8 (e : Evidence) :
    recordedInPhase check_9fe493ce44e8_8 e = true ↔ e.sameCase = true ∧
    e.context check_9fe493ce44e8_8.anchor = .yes ∧ e.occurrence check_9fe493ce44e8_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9fe493ce44e8_8.mode e = true :=
  timing_iff check_9fe493ce44e8_8 e
example : tests check_9fe493ce44e8_8 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第十六条（节选）　根据气温变化情况，经市人民政府批准后，供热期可以移前或者推后。
指定事件之后的办理记录
-/
def check_972a537b5bc5_16 : Rule :=
  ⟨"根据气温变化情况，经市人民政府批准", "供热期可以移前或者推后", .after⟩
theorem rule_972a537b5bc5_16 (e : Evidence) :
    recordedInPhase check_972a537b5bc5_16 e = true ↔ e.sameCase = true ∧
    e.context check_972a537b5bc5_16.anchor = .yes ∧ e.occurrence check_972a537b5bc5_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_972a537b5bc5_16.mode e = true :=
  timing_iff check_972a537b5bc5_16 e
example : tests check_972a537b5bc5_16 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第七条（节选）　建筑工程开工前，建设单位应向建筑施工企业提供工程的地质勘探、地下管线设施资料。
指定事件之前的办理记录
-/
def check_163982b22200_7 : Rule :=
  ⟨"建筑工程开工", "建设单位应向建筑施工企业提供工程的地质勘探、地下管线设施资料", .before⟩
theorem rule_163982b22200_7 (e : Evidence) :
    recordedInPhase check_163982b22200_7 e = true ↔ e.sameCase = true ∧
    e.context check_163982b22200_7.anchor = .yes ∧ e.occurrence check_163982b22200_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_163982b22200_7.mode e = true :=
  timing_iff check_163982b22200_7 e
example : tests check_163982b22200_7 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement

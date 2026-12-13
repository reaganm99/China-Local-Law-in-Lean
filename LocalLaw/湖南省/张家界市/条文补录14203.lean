import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第五十三条（节选）　本条例经湖南省人大常委会批准后，由张家界市人大常委会公布，自2018年5月1日起施行。
指定事件之后的办理记录
-/
def check_3511dabcf897_53 : Rule :=
  ⟨"本条例经湖南省人大常委会批准", "由张家界市人大常委会公布，自2018年5月1日起施行", .after⟩
theorem rule_3511dabcf897_53 (e : Evidence) :
    recordedInPhase check_3511dabcf897_53 e = true ↔ e.sameCase = true ∧
    e.context check_3511dabcf897_53.anchor = .yes ∧ e.occurrence check_3511dabcf897_53.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3511dabcf897_53.mode e = true :=
  timing_iff check_3511dabcf897_53 e
example : tests check_3511dabcf897_53 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第二十五条（节选）　本条例经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会公布，自2017年1月1日起施行。
指定事件之后的办理记录
-/
def check_2a96f01a021d_25 : Rule :=
  ⟨"本条例经省人民代表大会常务委员会批准", "由市人民代表大会常务委员会公布，自2017年1月1日起施行", .after⟩
theorem rule_2a96f01a021d_25 (e : Evidence) :
    recordedInPhase check_2a96f01a021d_25 e = true ↔ e.sameCase = true ∧
    e.context check_2a96f01a021d_25.anchor = .yes ∧ e.occurrence check_2a96f01a021d_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2a96f01a021d_25.mode e = true :=
  timing_iff check_2a96f01a021d_25 e
example : tests check_2a96f01a021d_25 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第三十九条（节选）　本条例经湖南省人民代表大会常务委员会批准后，由张家界市人民代表大会常务委员会公布，自2018年1月1日起施行。
指定事件之后的办理记录
-/
def check_9cc4ad6b4b80_39 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准", "由张家界市人民代表大会常务委员会公布，自2018年1月1日起施行", .after⟩
theorem rule_9cc4ad6b4b80_39 (e : Evidence) :
    recordedInPhase check_9cc4ad6b4b80_39 e = true ↔ e.sameCase = true ∧
    e.context check_9cc4ad6b4b80_39.anchor = .yes ∧ e.occurrence check_9cc4ad6b4b80_39.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9cc4ad6b4b80_39.mode e = true :=
  timing_iff check_9cc4ad6b4b80_39 e
example : tests check_9cc4ad6b4b80_39 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

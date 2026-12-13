import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第二十八条（节选）　本规定经湖南省人民代表大会常务委员会批准后，由长沙市人民代表大会常务委员会公布实施。
指定事件之后的办理记录
-/
def check_6a80de6dc6a8_28 : Rule :=
  ⟨"本规定经湖南省人民代表大会常务委员会批准", "由长沙市人民代表大会常务委员会公布实施", .after⟩
theorem rule_6a80de6dc6a8_28 (e : Evidence) :
    recordedInPhase check_6a80de6dc6a8_28 e = true ↔ e.sameCase = true ∧
    e.context check_6a80de6dc6a8_28.anchor = .yes ∧ e.occurrence check_6a80de6dc6a8_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6a80de6dc6a8_28.mode e = true :=
  timing_iff check_6a80de6dc6a8_28 e
example : tests check_6a80de6dc6a8_28 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第二十二条（节选）　本条例经湖南省人民代表大会常务委员会批准后，由长沙市人民代表大会常务委员会公布实施。
指定事件之后的办理记录
-/
def check_d68ae3c5c176_22 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准", "由长沙市人民代表大会常务委员会公布实施", .after⟩
theorem rule_d68ae3c5c176_22 (e : Evidence) :
    recordedInPhase check_d68ae3c5c176_22 e = true ↔ e.sameCase = true ∧
    e.context check_d68ae3c5c176_22.anchor = .yes ∧ e.occurrence check_d68ae3c5c176_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d68ae3c5c176_22.mode e = true :=
  timing_iff check_d68ae3c5c176_22 e
example : tests check_d68ae3c5c176_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第十八条（节选）　本条例经湖南省人民代表大会常务委员会批准后，由长沙市人民代表大会常务委员会公布施行。
指定事件之后的办理记录
-/
def check_ad31adc68c0c_18 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准", "由长沙市人民代表大会常务委员会公布施行", .after⟩
theorem rule_ad31adc68c0c_18 (e : Evidence) :
    recordedInPhase check_ad31adc68c0c_18 e = true ↔ e.sameCase = true ∧
    e.context check_ad31adc68c0c_18.anchor = .yes ∧ e.occurrence check_ad31adc68c0c_18.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ad31adc68c0c_18.mode e = true :=
  timing_iff check_ad31adc68c0c_18 e
example : tests check_ad31adc68c0c_18 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

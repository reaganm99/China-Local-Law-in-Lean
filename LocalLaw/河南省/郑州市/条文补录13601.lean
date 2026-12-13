import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第二十八条（节选）　参保人员按照国家规定办理退休、退职手续后，按照本条例的规定享受基本养老保险待遇。
指定事件之后的办理记录
-/
def check_4f0a86bc985c_28 : Rule :=
  ⟨"参保人员按照国家规定办理退休、退职手续", "按照本条例的规定享受基本养老保险待遇", .after⟩
theorem rule_4f0a86bc985c_28 (e : Evidence) :
    recordedInPhase check_4f0a86bc985c_28 e = true ↔ e.sameCase = true ∧
    e.context check_4f0a86bc985c_28.anchor = .yes ∧ e.occurrence check_4f0a86bc985c_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4f0a86bc985c_28.mode e = true :=
  timing_iff check_4f0a86bc985c_28 e
example : tests check_4f0a86bc985c_28 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第四十三条（节选）　市人民政府确定的城际公路的交通安全管理，向社会公告后，按照城市道路管理。
指定事件之后的办理记录
-/
def check_aa2dbb1b1725_43 : Rule :=
  ⟨"市人民政府确定的城际公路的交通安全管理，向社会公告", "按照城市道路管理", .after⟩
theorem rule_aa2dbb1b1725_43 (e : Evidence) :
    recordedInPhase check_aa2dbb1b1725_43 e = true ↔ e.sameCase = true ∧
    e.context check_aa2dbb1b1725_43.anchor = .yes ∧ e.occurrence check_aa2dbb1b1725_43.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_aa2dbb1b1725_43.mode e = true :=
  timing_iff check_aa2dbb1b1725_43 e
example : tests check_aa2dbb1b1725_43 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第十六条（节选）　考古发掘结束后，应向当地文物行政部门提供发掘情况、出土文物清单和保护意见。
指定事件之后的办理记录
-/
def check_77057484193a_16 : Rule :=
  ⟨"考古发掘结束", "应向当地文物行政部门提供发掘情况、出土文物清单和保护意见", .after⟩
theorem rule_77057484193a_16 (e : Evidence) :
    recordedInPhase check_77057484193a_16 e = true ↔ e.sameCase = true ∧
    e.context check_77057484193a_16.anchor = .yes ∧ e.occurrence check_77057484193a_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_77057484193a_16.mode e = true :=
  timing_iff check_77057484193a_16 e
example : tests check_77057484193a_16 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第三十三条（节选）　原使用土地的宗教团体、寺观教堂要求退还自用，符合国家有关规定，经协商、处理后，按市、县（市）人民政府的处理决定确认土地使用权。
指定事件之后的办理记录
-/
def check_3a24525bf72e_33 : Rule :=
  ⟨"原使用土地的宗教团体、寺观教堂要求退还自用，符合国家有关规定，经协商、处理", "按市、县（市）人民政府的处理决定确认土地使用权", .after⟩
theorem rule_3a24525bf72e_33 (e : Evidence) :
    recordedInPhase check_3a24525bf72e_33 e = true ↔ e.sameCase = true ∧
    e.context check_3a24525bf72e_33.anchor = .yes ∧ e.occurrence check_3a24525bf72e_33.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3a24525bf72e_33.mode e = true :=
  timing_iff check_3a24525bf72e_33 e
example : tests check_3a24525bf72e_33 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第七十一条（节选）　市人民政府规章签署公布后，及时在宝鸡市人民政府公报、中国政府法制信息网、宝鸡人民政府网以及宝鸡日报刊载。
指定事件之后的办理记录
-/
def check_b74a5cc24ea3_71 : Rule :=
  ⟨"市人民政府规章签署公布", "及时在宝鸡市人民政府公报、中国政府法制信息网、宝鸡人民政府网以及宝鸡日报刊载", .after⟩
theorem rule_b74a5cc24ea3_71 (e : Evidence) :
    recordedInPhase check_b74a5cc24ea3_71 e = true ↔ e.sameCase = true ∧
    e.context check_b74a5cc24ea3_71.anchor = .yes ∧ e.occurrence check_b74a5cc24ea3_71.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b74a5cc24ea3_71.mode e = true :=
  timing_iff check_b74a5cc24ea3_71 e
example : tests check_b74a5cc24ea3_71 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

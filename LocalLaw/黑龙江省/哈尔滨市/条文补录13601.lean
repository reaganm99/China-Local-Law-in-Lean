import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第十七条（节选）　以划拨方式依法取得中小学校用地使用权的非营利性民办中小学校终止办学时，市、县（市）自然资源和规划主管部门在接到教育行政主管部门通知后，报经本级人民政府批准，依法收回土地使用权。
指定事件之后的办理记录
-/
def check_88fd3e1c00e3_17 : Rule :=
  ⟨"以划拨方式依法取得中小学校用地使用权的非营利性民办中小学校终止办学时，市、县（市）自然资源和规划主管部门在接到教育行政主管部门通知", "报经本级人民政府批准，依法收回土地使用权", .after⟩
theorem rule_88fd3e1c00e3_17 (e : Evidence) :
    recordedInPhase check_88fd3e1c00e3_17 e = true ↔ e.sameCase = true ∧
    e.context check_88fd3e1c00e3_17.anchor = .yes ∧ e.occurrence check_88fd3e1c00e3_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_88fd3e1c00e3_17.mode e = true :=
  timing_iff check_88fd3e1c00e3_17 e
example : tests check_88fd3e1c00e3_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第三十三条（节选）　听证调查结束后，由听证主持人归纳主要分歧，组织听证陈述人围绕主要分歧进行辩论。
指定事件之后的办理记录
-/
def check_38db80434386_33 : Rule :=
  ⟨"听证调查结束", "由听证主持人归纳主要分歧，组织听证陈述人围绕主要分歧进行辩论", .after⟩
theorem rule_38db80434386_33 (e : Evidence) :
    recordedInPhase check_38db80434386_33 e = true ↔ e.sameCase = true ∧
    e.context check_38db80434386_33.anchor = .yes ∧ e.occurrence check_38db80434386_33.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_38db80434386_33.mode e = true :=
  timing_iff check_38db80434386_33 e
example : tests check_38db80434386_33 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第二十四条（节选）　承办人在案件执行完毕后，应当将案件所有材料立卷归档。
指定事件之后的办理记录
-/
def check_adafe324f6f5_24 : Rule :=
  ⟨"承办人在案件执行完毕", "应当将案件所有材料立卷归档", .after⟩
theorem rule_adafe324f6f5_24 (e : Evidence) :
    recordedInPhase check_adafe324f6f5_24 e = true ↔ e.sameCase = true ∧
    e.context check_adafe324f6f5_24.anchor = .yes ∧ e.occurrence check_adafe324f6f5_24.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_adafe324f6f5_24.mode e = true :=
  timing_iff check_adafe324f6f5_24 e
example : tests check_adafe324f6f5_24 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十九条（节选）　在城市、镇规划区内的建设工程取得建筑工程施工许可证或者开工报告批准文件后，建设单位或者个人应当按照建设工程规划许可要求，委托具有相应资质的测绘单位进行建设工程坐标放线。
指定事件之后的办理记录
-/
def check_8797dac80494_49 : Rule :=
  ⟨"在城市、镇规划区内的建设工程取得建筑工程施工许可证或者开工报告批准文件", "建设单位或者个人应当按照建设工程规划许可要求，委托具有相应资质的测绘单位进行建设工程坐标放线", .after⟩
theorem rule_8797dac80494_49 (e : Evidence) :
    recordedInPhase check_8797dac80494_49 e = true ↔ e.sameCase = true ∧
    e.context check_8797dac80494_49.anchor = .yes ∧ e.occurrence check_8797dac80494_49.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8797dac80494_49.mode e = true :=
  timing_iff check_8797dac80494_49 e
example : tests check_8797dac80494_49 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

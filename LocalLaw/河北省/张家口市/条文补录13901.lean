import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第四条（节选）　控制吸烟工作实行政府主导、限定场所、分类管理、单位负责、社会监督、公众参与的原则。
指定主体实际经办的核对
-/
def check_f76cb9b8cb10_4 : Rule :=
  ⟨"控制吸烟工作实行政府主导、限定场所、分类管理、单位", "控制吸烟工作实行政府主导、限定场所、分类管理、单位", "负责、社会监督、公众参与的原则", .routine⟩
theorem rule_f76cb9b8cb10_4 (e : Evidence) :
    completed check_f76cb9b8cb10_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_f76cb9b8cb10_4.scope = .yes ∧
    e.identity check_f76cb9b8cb10_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f76cb9b8cb10_4.office check_f76cb9b8cb10_4.task = .yes ∧
    e.recorded check_f76cb9b8cb10_4.office check_f76cb9b8cb10_4.task = .yes ∧ routeCheck check_f76cb9b8cb10_4.route e = .yes :=
  completed_iff check_f76cb9b8cb10_4 e
example : tests check_f76cb9b8cb10_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第二十条（节选）　鼓励公共、专用停车场建设单位按照有关技术规定和标准，配建无人值守、车辆号牌自动识别、车位占用状态识别和显示、剩余泊位统计、停车引导、智能计时、计费、付费等智能化管理设施。
指定主体实际经办的核对
-/
def check_7ffe1730425c_20 : Rule :=
  ⟨"鼓励公共、专用停车场建设单位", "鼓励公共、专用停车场建设单位", "按照有关技术规定和标准，配建无人值守、车辆号牌自动识别、车位占用状态识别和显示、剩余泊位统计、停车引导、智能计时、计费、付费等智能化管理设施", .routine⟩
theorem rule_7ffe1730425c_20 (e : Evidence) :
    completed check_7ffe1730425c_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_7ffe1730425c_20.scope = .yes ∧
    e.identity check_7ffe1730425c_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7ffe1730425c_20.office check_7ffe1730425c_20.task = .yes ∧
    e.recorded check_7ffe1730425c_20.office check_7ffe1730425c_20.task = .yes ∧ routeCheck check_7ffe1730425c_20.route e = .yes :=
  completed_iff check_7ffe1730425c_20 e
example : tests check_7ffe1730425c_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第八条（节选）　建立党建引领下的居（村）民委员会、业主委员会、物业服务人协调运行机制，充分调动居民参与积极性，形成社区治理合力。
指定主体实际经办的核对
-/
def check_499e39475d2a_8 : Rule :=
  ⟨"建立党建引领下的居（村）民委员会、业主委员会、物业服务人", "建立党建引领下的居（村）民委员会、业主委员会、物业服务人", "协调运行机制，充分调动居民参与积极性，形成社区治理合力", .routine⟩
theorem rule_499e39475d2a_8 (e : Evidence) :
    completed check_499e39475d2a_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_499e39475d2a_8.scope = .yes ∧
    e.identity check_499e39475d2a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_499e39475d2a_8.office check_499e39475d2a_8.task = .yes ∧
    e.recorded check_499e39475d2a_8.office check_499e39475d2a_8.task = .yes ∧ routeCheck check_499e39475d2a_8.route e = .yes :=
  completed_iff check_499e39475d2a_8 e
example : tests check_499e39475d2a_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

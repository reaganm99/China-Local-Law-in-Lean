import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第四条（节选）　自治州、县（市）精神文明建设指导机构领导、统筹推进文明行为促进工作。
指定主体实际经办的核对
-/
def check_14bbec03dc81_4 : Rule :=
  ⟨"自治州、县（市）精神文明建设指导机构", "自治州、县（市）精神文明建设指导机构", "领导、统筹推进文明行为促进工作", .routine⟩
theorem rule_14bbec03dc81_4 (e : Evidence) :
    completed check_14bbec03dc81_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_14bbec03dc81_4.scope = .yes ∧
    e.identity check_14bbec03dc81_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14bbec03dc81_4.office check_14bbec03dc81_4.task = .yes ∧
    e.recorded check_14bbec03dc81_4.office check_14bbec03dc81_4.task = .yes ∧ routeCheck check_14bbec03dc81_4.route e = .yes :=
  completed_iff check_14bbec03dc81_4 e
example : tests check_14bbec03dc81_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第六条（节选）　自治州、县（市）人民政府有关部门和乡（镇）人民政府按照各自职责，做好文明行为促进工作。
指定主体实际经办的核对
-/
def check_14bbec03dc81_6 : Rule :=
  ⟨"自治州、县（市）人民政府有关部门和乡（镇）人民政府", "自治州、县（市）人民政府有关部门和乡（镇）人民政府", "按照各自职责，做好文明行为促进工作", .routine⟩
theorem rule_14bbec03dc81_6 (e : Evidence) :
    completed check_14bbec03dc81_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_14bbec03dc81_6.scope = .yes ∧
    e.identity check_14bbec03dc81_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14bbec03dc81_6.office check_14bbec03dc81_6.task = .yes ∧
    e.recorded check_14bbec03dc81_6.office check_14bbec03dc81_6.task = .yes ∧ routeCheck check_14bbec03dc81_6.route e = .yes :=
  completed_iff check_14bbec03dc81_6 e
example : tests check_14bbec03dc81_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十三条（节选）　建设控制地带具体划定工作由自治州文物行政部门会同住房城乡建设部门组织开展。
指定主体共同办理的核对
-/
def check_af0ef165764b_13 : Rule :=
  ⟨"建设控制地带具体划定工作由", "自治州文物行政部门", "会同住房城乡建设部门组织开展", .coordination⟩
theorem rule_af0ef165764b_13 (e : Evidence) :
    completed check_af0ef165764b_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_af0ef165764b_13.scope = .yes ∧
    e.identity check_af0ef165764b_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_af0ef165764b_13.office check_af0ef165764b_13.task = .yes ∧
    e.recorded check_af0ef165764b_13.office check_af0ef165764b_13.task = .yes ∧ routeCheck check_af0ef165764b_13.route e = .yes :=
  completed_iff check_af0ef165764b_13 e
example : tests check_af0ef165764b_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第九条（节选）　自治州、县（市）人民政府其他有关部门按照职责分工，负责森林草原防灭火的有关工作。
指定主体实际经办的核对
-/
def check_16a9b8ecc40f_9 : Rule :=
  ⟨"自治州、县（市）人民政府其他有关部门", "自治州、县（市）人民政府其他有关部门", "按照职责分工，负责森林草原防灭火的有关工作", .routine⟩
theorem rule_16a9b8ecc40f_9 (e : Evidence) :
    completed check_16a9b8ecc40f_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_16a9b8ecc40f_9.scope = .yes ∧
    e.identity check_16a9b8ecc40f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_16a9b8ecc40f_9.office check_16a9b8ecc40f_9.task = .yes ∧
    e.recorded check_16a9b8ecc40f_9.office check_16a9b8ecc40f_9.task = .yes ∧ routeCheck check_16a9b8ecc40f_9.route e = .yes :=
  completed_iff check_16a9b8ecc40f_9 e
example : tests check_16a9b8ecc40f_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第五条（节选）　自治州、县（市）人民政府负责本行政区域内红色资源保护传承工作，将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划。
指定主体实际经办的核对
-/
def check_2f393b72f51d_5 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "负责本行政区域内红色资源保护传承工作，将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划", .routine⟩
theorem rule_2f393b72f51d_5 (e : Evidence) :
    completed check_2f393b72f51d_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f393b72f51d_5.scope = .yes ∧
    e.identity check_2f393b72f51d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f393b72f51d_5.office check_2f393b72f51d_5.task = .yes ∧
    e.recorded check_2f393b72f51d_5.office check_2f393b72f51d_5.task = .yes ∧ routeCheck check_2f393b72f51d_5.route e = .yes :=
  completed_iff check_2f393b72f51d_5 e
example : tests check_2f393b72f51d_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第十条（节选）　自治州、县（市）人民政府对在红色资源保护传承工作中作出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
指定主体实际经办的核对
-/
def check_2f393b72f51d_10 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "对在红色资源保护传承工作中作出突出贡献的组织和个人，按照有关规定给予表彰、奖励", .routine⟩
theorem rule_2f393b72f51d_10 (e : Evidence) :
    completed check_2f393b72f51d_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f393b72f51d_10.scope = .yes ∧
    e.identity check_2f393b72f51d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f393b72f51d_10.office check_2f393b72f51d_10.task = .yes ∧
    e.recorded check_2f393b72f51d_10.office check_2f393b72f51d_10.task = .yes ∧ routeCheck check_2f393b72f51d_10.route e = .yes :=
  completed_iff check_2f393b72f51d_10 e
example : tests check_2f393b72f51d_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第十五条（节选）　退出名录的红色资源由自治州、县（市）人民政府建立档案并向社会公布。
指定主体实际经办的核对
-/
def check_2f393b72f51d_15 : Rule :=
  ⟨"退出名录的红色资源由", "自治州、县（市）人民政府", "建立档案并向社会公布", .routine⟩
theorem rule_2f393b72f51d_15 (e : Evidence) :
    completed check_2f393b72f51d_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f393b72f51d_15.scope = .yes ∧
    e.identity check_2f393b72f51d_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f393b72f51d_15.office check_2f393b72f51d_15.task = .yes ∧
    e.recorded check_2f393b72f51d_15.office check_2f393b72f51d_15.task = .yes ∧ routeCheck check_2f393b72f51d_15.route e = .yes :=
  completed_iff check_2f393b72f51d_15 e
example : tests check_2f393b72f51d_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二十三条（节选）　本条规定的原址保护、迁移、拆除所需费用，由建设单位列入建设工程预算。
指定主体实际经办的核对
-/
def check_2f393b72f51d_23 : Rule :=
  ⟨"本条规定的原址保护、迁移、拆除所需费用，由", "建设单位", "列入建设工程预算", .routine⟩
theorem rule_2f393b72f51d_23 (e : Evidence) :
    completed check_2f393b72f51d_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f393b72f51d_23.scope = .yes ∧
    e.identity check_2f393b72f51d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f393b72f51d_23.office check_2f393b72f51d_23.task = .yes ∧
    e.recorded check_2f393b72f51d_23.office check_2f393b72f51d_23.task = .yes ∧ routeCheck check_2f393b72f51d_23.route e = .yes :=
  completed_iff check_2f393b72f51d_23 e
example : tests check_2f393b72f51d_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

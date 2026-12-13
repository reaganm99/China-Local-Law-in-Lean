import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第七条（节选）　建立健全党建引领下的居（村）民委员会、业主委员会、物业服务人协调运行机制，共同做好住宅小区物业服务和管理工作，促进和谐社区建设。
指定主体实际经办的核对
-/
def check_9f9e3262f5df_7 : Rule :=
  ⟨"建立健全党建引领下的居（村）民委员会、业主委员会、物业服务人", "建立健全党建引领下的居（村）民委员会、业主委员会、物业服务人", "协调运行机制，共同做好住宅小区物业服务和管理工作，促进和谐社区建设", .routine⟩
theorem rule_9f9e3262f5df_7 (e : Evidence) :
    completed check_9f9e3262f5df_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_9f9e3262f5df_7.scope = .yes ∧
    e.identity check_9f9e3262f5df_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9f9e3262f5df_7.office check_9f9e3262f5df_7.task = .yes ∧
    e.recorded check_9f9e3262f5df_7.office check_9f9e3262f5df_7.task = .yes ∧ routeCheck check_9f9e3262f5df_7.route e = .yes :=
  completed_iff check_9f9e3262f5df_7 e
example : tests check_9f9e3262f5df_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第六条（节选）　各级河湖长分级分段组织领导相应河湖的管理和保护工作，督促落实上下游、左右岸联防联控责任，并对相应河湖下一级河湖长履职情况进行指导和检查。
指定主体实际经办的核对
-/
def check_df40b98d88bb_6 : Rule :=
  ⟨"各级河湖长分级分段组织", "各级河湖长分级分段组织", "领导相应河湖的管理和保护工作，督促落实上下游、左右岸联防联控责任，并对相应河湖下一级河湖长履职情况进行指导和检查", .routine⟩
theorem rule_df40b98d88bb_6 (e : Evidence) :
    completed check_df40b98d88bb_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_df40b98d88bb_6.scope = .yes ∧
    e.identity check_df40b98d88bb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_df40b98d88bb_6.office check_df40b98d88bb_6.task = .yes ∧
    e.recorded check_df40b98d88bb_6.office check_df40b98d88bb_6.task = .yes ∧ routeCheck check_df40b98d88bb_6.route e = .yes :=
  completed_iff check_df40b98d88bb_6 e
example : tests check_df40b98d88bb_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第四十五条（节选）　市、县（市、区）人民代表大会常务委员会与武汉市、孝感市同级人民代表大会常务委员会建立监督协作机制，协同开展府澴河流域保护执法检查、视察、专题调研等活动。
指定主体实际经办的核对
-/
def check_df40b98d88bb_45 : Rule :=
  ⟨"市、县（市、区）人民代表大会常务委员会与武汉市、孝感市同级人民代表大会常务委员会", "市、县（市、区）人民代表大会常务委员会与武汉市、孝感市同级人民代表大会常务委员会", "建立监督协作机制，协同开展府澴河流域保护执法检查、视察、专题调研等活动", .routine⟩
theorem rule_df40b98d88bb_45 (e : Evidence) :
    completed check_df40b98d88bb_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_df40b98d88bb_45.scope = .yes ∧
    e.identity check_df40b98d88bb_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_df40b98d88bb_45.office check_df40b98d88bb_45.task = .yes ∧
    e.recorded check_df40b98d88bb_45.office check_df40b98d88bb_45.task = .yes ∧ routeCheck check_df40b98d88bb_45.route e = .yes :=
  completed_iff check_df40b98d88bb_45 e
example : tests check_df40b98d88bb_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

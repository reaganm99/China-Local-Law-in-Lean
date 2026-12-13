import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第五条（节选）　城乡规划委员会对城乡发展战略规划、城镇体系规划、城市（镇）总体规划、控制性详细规划、重要地区城市设计及专项规划草案、重大项目的选址及规划条件、城乡规划方面的重大政策以及城乡规划管理中的重大事项进行审议。
指定主体实际经办的核对
-/
def check_17f0adbb0342_5 : Rule :=
  ⟨"城乡规划委员会", "城乡规划委员会", "对城乡发展战略规划、城镇体系规划、城市（镇）总体规划、控制性详细规划、重要地区城市设计及专项规划草案、重大项目的选址及规划条件、城乡规划方面的重大政策以及城乡规划管理中的重大事项进行审议", .routine⟩
theorem rule_17f0adbb0342_5 (e : Evidence) :
    completed check_17f0adbb0342_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_17f0adbb0342_5.scope = .yes ∧
    e.identity check_17f0adbb0342_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_17f0adbb0342_5.office check_17f0adbb0342_5.task = .yes ∧
    e.recorded check_17f0adbb0342_5.office check_17f0adbb0342_5.task = .yes ∧ routeCheck check_17f0adbb0342_5.route e = .yes :=
  completed_iff check_17f0adbb0342_5 e
example : tests check_17f0adbb0342_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第三条（节选）　市、县（市）区人民政府对本辖区的大气环境质量负责，制定规划，采取大气污染防治措施，保护和改善大气环境，使本辖区的大气环境质量不低于国家规定的标准。
指定主体实际经办的核对
-/
def check_efcd18cdaea5_3 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "对本辖区的大气环境质量负责，制定规划，采取大气污染防治措施，保护和改善大气环境，使本辖区的大气环境质量不低于国家规定的标准", .routine⟩
theorem rule_efcd18cdaea5_3 (e : Evidence) :
    completed check_efcd18cdaea5_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_efcd18cdaea5_3.scope = .yes ∧
    e.identity check_efcd18cdaea5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_efcd18cdaea5_3.office check_efcd18cdaea5_3.task = .yes ∧
    e.recorded check_efcd18cdaea5_3.office check_efcd18cdaea5_3.task = .yes ∧ routeCheck check_efcd18cdaea5_3.route e = .yes :=
  completed_iff check_efcd18cdaea5_3 e
example : tests check_efcd18cdaea5_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第十七条（节选）　公民为保护本单位财产和职工人身安全见义勇为负伤致残的，由公民所在单位承担。
指定主体实际经办的核对
-/
def check_4938627d94e0_17 : Rule :=
  ⟨"公民为保护本单位财产和职工人身安全见义勇为负伤致残的，由", "公民所在单位", "承担", .routine⟩
theorem rule_4938627d94e0_17 (e : Evidence) :
    completed check_4938627d94e0_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_4938627d94e0_17.scope = .yes ∧
    e.identity check_4938627d94e0_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4938627d94e0_17.office check_4938627d94e0_17.task = .yes ∧
    e.recorded check_4938627d94e0_17.office check_4938627d94e0_17.task = .yes ∧ routeCheck check_4938627d94e0_17.route e = .yes :=
  completed_iff check_4938627d94e0_17 e
example : tests check_4938627d94e0_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第十七条（节选）　各部门、各单位向统计行政主管部门报送的统计资料，由本部门、本单位负责人或者统计负责人审核、签章。
指定主体实际经办的核对
-/
def check_5a98621ecafb_17 : Rule :=
  ⟨"各部门、各单位向统计行政主管部门报送的统计资料，由", "本部门、本单位负责人或者统计负责人", "审核、签章", .routine⟩
theorem rule_5a98621ecafb_17 (e : Evidence) :
    completed check_5a98621ecafb_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_5a98621ecafb_17.scope = .yes ∧
    e.identity check_5a98621ecafb_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5a98621ecafb_17.office check_5a98621ecafb_17.task = .yes ∧
    e.recorded check_5a98621ecafb_17.office check_5a98621ecafb_17.task = .yes ∧ routeCheck check_5a98621ecafb_17.route e = .yes :=
  completed_iff check_5a98621ecafb_17 e
example : tests check_5a98621ecafb_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第四条（节选）　市、县（市）区人民政府领导本行政区域内的防震减灾工作，制定防震减灾规划，建立健全防震减灾工作体系，完善地震监测、地震灾情速报和防震减灾宣传网络，加强防震减灾工作机构建设，做好相关监督管理与绩效评估工作，提高防震减灾工作能力。
指定主体实际经办的核对
-/
def check_4c977261ece8_4 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "领导本行政区域内的防震减灾工作，制定防震减灾规划，建立健全防震减灾工作体系，完善地震监测、地震灾情速报和防震减灾宣传网络，加强防震减灾工作机构建设，做好相关监督管理与绩效评估工作，提高防震减灾工作能力", .routine⟩
theorem rule_4c977261ece8_4 (e : Evidence) :
    completed check_4c977261ece8_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_4c977261ece8_4.scope = .yes ∧
    e.identity check_4c977261ece8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4c977261ece8_4.office check_4c977261ece8_4.task = .yes ∧
    e.recorded check_4c977261ece8_4.office check_4c977261ece8_4.task = .yes ∧ routeCheck check_4c977261ece8_4.route e = .yes :=
  completed_iff check_4c977261ece8_4 e
example : tests check_4c977261ece8_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第七条（节选）　市、县(区)人民政府审计机关依法对本级预算执行情况和本级各部门、各单位以及下级人民政府的预算执行、决算进行审计监督。
指定主体实际经办的核对
-/
def check_b0a200cd1d0b_7 : Rule :=
  ⟨"市、县(区)人民政府审计机关", "市、县(区)人民政府审计机关", "依法对本级预算执行情况和本级各部门、各单位以及下级人民政府的预算执行、决算进行审计监督", .routine⟩
theorem rule_b0a200cd1d0b_7 (e : Evidence) :
    completed check_b0a200cd1d0b_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0a200cd1d0b_7.scope = .yes ∧
    e.identity check_b0a200cd1d0b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0a200cd1d0b_7.office check_b0a200cd1d0b_7.task = .yes ∧
    e.recorded check_b0a200cd1d0b_7.office check_b0a200cd1d0b_7.task = .yes ∧ routeCheck check_b0a200cd1d0b_7.route e = .yes :=
  completed_iff check_b0a200cd1d0b_7 e
example : tests check_b0a200cd1d0b_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第十五条（节选）　县（区）人大常委会对预算草案主要内容的初审意见提交本级人民代表大会设立的预算审查委员会。
指定主体实际经办的核对
-/
def check_b0a200cd1d0b_15 : Rule :=
  ⟨"县（区）人大常委会", "县（区）人大常委会", "对预算草案主要内容的初审意见提交本级人民代表大会设立的预算审查委员会", .routine⟩
theorem rule_b0a200cd1d0b_15 (e : Evidence) :
    completed check_b0a200cd1d0b_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0a200cd1d0b_15.scope = .yes ∧
    e.identity check_b0a200cd1d0b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0a200cd1d0b_15.office check_b0a200cd1d0b_15.task = .yes ∧
    e.recorded check_b0a200cd1d0b_15.office check_b0a200cd1d0b_15.task = .yes ∧ routeCheck check_b0a200cd1d0b_15.route e = .yes :=
  completed_iff check_b0a200cd1d0b_15 e
example : tests check_b0a200cd1d0b_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二十五条（节选）　市、县（区）人大常委会在每年第二季度审查和批准上年度本级决算草案。
指定主体实际经办的核对
-/
def check_b0a200cd1d0b_25 : Rule :=
  ⟨"市、县（区）人大常委会", "市、县（区）人大常委会", "在每年第二季度审查和批准上年度本级决算草案", .routine⟩
theorem rule_b0a200cd1d0b_25 (e : Evidence) :
    completed check_b0a200cd1d0b_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0a200cd1d0b_25.scope = .yes ∧
    e.identity check_b0a200cd1d0b_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0a200cd1d0b_25.office check_b0a200cd1d0b_25.task = .yes ∧
    e.recorded check_b0a200cd1d0b_25.office check_b0a200cd1d0b_25.task = .yes ∧ routeCheck check_b0a200cd1d0b_25.route e = .yes :=
  completed_iff check_b0a200cd1d0b_25 e
example : tests check_b0a200cd1d0b_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

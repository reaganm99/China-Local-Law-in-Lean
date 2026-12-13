import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第八条（节选）　市、县（市、区）人民政府商务部门会同住房和城乡建设、市场监督管理、自然资源等部门，统筹考虑城市规划、居住人口、道路交通、消费需求等因素，推进农贸市场科学合理布局。
指定主体共同办理的核对
-/
def check_52ca4ea54e95_8 : Rule :=
  ⟨"市、县（市、区）人民政府商务部门", "市、县（市、区）人民政府商务部门", "会同住房和城乡建设、市场监督管理、自然资源等部门，统筹考虑城市规划、居住人口、道路交通、消费需求等因素，推进农贸市场科学合理布局", .coordination⟩
theorem rule_52ca4ea54e95_8 (e : Evidence) :
    completed check_52ca4ea54e95_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_52ca4ea54e95_8.scope = .yes ∧
    e.identity check_52ca4ea54e95_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_52ca4ea54e95_8.office check_52ca4ea54e95_8.task = .yes ∧
    e.recorded check_52ca4ea54e95_8.office check_52ca4ea54e95_8.task = .yes ∧ routeCheck check_52ca4ea54e95_8.route e = .yes :=
  completed_iff check_52ca4ea54e95_8 e
example : tests check_52ca4ea54e95_8 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第十一条（节选）　对于城市管理工作中，职能交叉、职责不清的事项，由城市管理委员会办公室报请城市管理委员会协调处理。
指定主体实际经办的核对
-/
def check_3bc1c66bd82d_11 : Rule :=
  ⟨"对于城市管理工作中，职能交叉、职责不清的事项，由", "城市管理委员会办公室", "报请城市管理委员会协调处理", .routine⟩
theorem rule_3bc1c66bd82d_11 (e : Evidence) :
    completed check_3bc1c66bd82d_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_3bc1c66bd82d_11.scope = .yes ∧
    e.identity check_3bc1c66bd82d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3bc1c66bd82d_11.office check_3bc1c66bd82d_11.task = .yes ∧
    e.recorded check_3bc1c66bd82d_11.office check_3bc1c66bd82d_11.task = .yes ∧ routeCheck check_3bc1c66bd82d_11.route e = .yes :=
  completed_iff check_3bc1c66bd82d_11 e
example : tests check_3bc1c66bd82d_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第十一条（节选）　草原统计资料作为同级政府编制草原保护、建设、利用规划的依据。
指定主体实际经办的核对
-/
def check_d2b66277f2e8_11 : Rule :=
  ⟨"草原统计资料作为同级政府", "草原统计资料作为同级政府", "编制草原保护、建设、利用规划的依据", .routine⟩
theorem rule_d2b66277f2e8_11 (e : Evidence) :
    completed check_d2b66277f2e8_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2b66277f2e8_11.scope = .yes ∧
    e.identity check_d2b66277f2e8_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2b66277f2e8_11.office check_d2b66277f2e8_11.task = .yes ∧
    e.recorded check_d2b66277f2e8_11.office check_d2b66277f2e8_11.task = .yes ∧ routeCheck check_d2b66277f2e8_11.route e = .yes :=
  completed_iff check_d2b66277f2e8_11 e
example : tests check_d2b66277f2e8_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第十二条（节选）　鼓励公民、法人和非法人组织参加乡村清洁公益性活动。
指定主体实际经办的核对
-/
def check_f9aa647760df_12 : Rule :=
  ⟨"鼓励公民、法人和非法人", "鼓励公民、法人和非法人", "组织参加乡村清洁公益性活动", .routine⟩
theorem rule_f9aa647760df_12 (e : Evidence) :
    completed check_f9aa647760df_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9aa647760df_12.scope = .yes ∧
    e.identity check_f9aa647760df_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9aa647760df_12.office check_f9aa647760df_12.task = .yes ∧
    e.recorded check_f9aa647760df_12.office check_f9aa647760df_12.task = .yes ∧ routeCheck check_f9aa647760df_12.route e = .yes :=
  completed_iff check_f9aa647760df_12 e
example : tests check_f9aa647760df_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第五条（节选）　州、县（市）人民政府民政部门负责本行政区域内养老服务的指导、监督、管理工作，组织推进养老服务体系建设。
指定主体实际经办的核对
-/
def check_c051385cd0d4_5 : Rule :=
  ⟨"州、县（市）人民政府民政部门", "州、县（市）人民政府民政部门", "负责本行政区域内养老服务的指导、监督、管理工作，组织推进养老服务体系建设", .routine⟩
theorem rule_c051385cd0d4_5 (e : Evidence) :
    completed check_c051385cd0d4_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c051385cd0d4_5.scope = .yes ∧
    e.identity check_c051385cd0d4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c051385cd0d4_5.office check_c051385cd0d4_5.task = .yes ∧
    e.recorded check_c051385cd0d4_5.office check_c051385cd0d4_5.task = .yes ∧ routeCheck check_c051385cd0d4_5.route e = .yes :=
  completed_iff check_c051385cd0d4_5 e
example : tests check_c051385cd0d4_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第二十一条（节选）　无主犬只尸体由所在地乡（镇）人民政府、街道办事处负责处置。
指定主体实际经办的核对
-/
def check_448475a3e855_21 : Rule :=
  ⟨"无主犬只尸体由", "所在地乡（镇）人民政府、街道办事处", "负责处置", .routine⟩
theorem rule_448475a3e855_21 (e : Evidence) :
    completed check_448475a3e855_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_448475a3e855_21.scope = .yes ∧
    e.identity check_448475a3e855_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_448475a3e855_21.office check_448475a3e855_21.task = .yes ∧
    e.recorded check_448475a3e855_21.office check_448475a3e855_21.task = .yes ∧ routeCheck check_448475a3e855_21.route e = .yes :=
  completed_iff check_448475a3e855_21 e
example : tests check_448475a3e855_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第四条（节选）　乡级河（湖）长组织领导相应河湖日常巡查和管护工作，指导监督村级河（湖）长开展河湖巡查。
指定主体实际经办的核对
-/
def check_9f296c1890c0_4 : Rule :=
  ⟨"乡级河（湖）长组织", "乡级河（湖）长组织", "领导相应河湖日常巡查和管护工作，指导监督村级河（湖）长开展河湖巡查", .routine⟩
theorem rule_9f296c1890c0_4 (e : Evidence) :
    completed check_9f296c1890c0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_9f296c1890c0_4.scope = .yes ∧
    e.identity check_9f296c1890c0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9f296c1890c0_4.office check_9f296c1890c0_4.task = .yes ∧
    e.recorded check_9f296c1890c0_4.office check_9f296c1890c0_4.task = .yes ∧ routeCheck check_9f296c1890c0_4.route e = .yes :=
  completed_iff check_9f296c1890c0_4 e
example : tests check_9f296c1890c0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第十条（节选）　自治州、县（市）人民政府建立河道管理激励机制，鼓励、支持社会力量以多种方式参与河道的管护和治理。
指定主体实际经办的核对
-/
def check_9f296c1890c0_10 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "建立河道管理激励机制，鼓励、支持社会力量以多种方式参与河道的管护和治理", .routine⟩
theorem rule_9f296c1890c0_10 (e : Evidence) :
    completed check_9f296c1890c0_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_9f296c1890c0_10.scope = .yes ∧
    e.identity check_9f296c1890c0_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9f296c1890c0_10.office check_9f296c1890c0_10.task = .yes ∧
    e.recorded check_9f296c1890c0_10.office check_9f296c1890c0_10.task = .yes ∧ routeCheck check_9f296c1890c0_10.route e = .yes :=
  completed_iff check_9f296c1890c0_10 e
example : tests check_9f296c1890c0_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二十条（节选）　河道采砂许可证，由自治州水行政主管部门统一印制。
指定主体实际经办的核对
-/
def check_9f296c1890c0_20 : Rule :=
  ⟨"河道采砂许可证，由", "自治州水行政主管部门", "统一印制", .routine⟩
theorem rule_9f296c1890c0_20 (e : Evidence) :
    completed check_9f296c1890c0_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_9f296c1890c0_20.scope = .yes ∧
    e.identity check_9f296c1890c0_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9f296c1890c0_20.office check_9f296c1890c0_20.task = .yes ∧
    e.recorded check_9f296c1890c0_20.office check_9f296c1890c0_20.task = .yes ∧ routeCheck check_9f296c1890c0_20.route e = .yes :=
  completed_iff check_9f296c1890c0_20 e
example : tests check_9f296c1890c0_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

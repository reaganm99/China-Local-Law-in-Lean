import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文节选
第四条（节选）　本条例由市人民政府负责组织实施。
指定主体实际经办的核对
-/
def check_07686a825c98_4 : Rule :=
  ⟨"本条例由", "市人民政府", "负责组织实施", .routine⟩
theorem rule_07686a825c98_4 (e : Evidence) :
    completed check_07686a825c98_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_07686a825c98_4.scope = .yes ∧
    e.identity check_07686a825c98_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07686a825c98_4.office check_07686a825c98_4.task = .yes ∧
    e.recorded check_07686a825c98_4.office check_07686a825c98_4.task = .yes ∧ routeCheck check_07686a825c98_4.route e = .yes :=
  completed_iff check_07686a825c98_4 e
example : tests check_07686a825c98_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文节选
第六条（节选）　在重大节日、庆礼、庆典活动中，需要举办焰火晚会以及其他大型焰火燃放活动的，由市人民政府决定并公告。
指定主体作出决定的核对
-/
def check_07686a825c98_6 : Rule :=
  ⟨"在重大节日、庆礼、庆典活动中，需要举办焰火晚会以及其他大型焰火燃放活动的，由", "市人民政府", "决定并公告", .decision⟩
theorem rule_07686a825c98_6 (e : Evidence) :
    completed check_07686a825c98_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_07686a825c98_6.scope = .yes ∧
    e.identity check_07686a825c98_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07686a825c98_6.office check_07686a825c98_6.task = .yes ∧
    e.recorded check_07686a825c98_6.office check_07686a825c98_6.task = .yes ∧ routeCheck check_07686a825c98_6.route e = .yes :=
  completed_iff check_07686a825c98_6 e
example : tests check_07686a825c98_6 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第十七条（节选）　风景区资源的利用所获收入纳入财政管理，专项用于风景区建设、保护和管理。
指定主体实际经办的核对
-/
def check_fd76dc0af5b4_17 : Rule :=
  ⟨"风景区资源的利用所获收入纳入财政", "风景区资源的利用所获收入纳入财政", "管理，专项用于风景区建设、保护和管理", .routine⟩
theorem rule_fd76dc0af5b4_17 (e : Evidence) :
    completed check_fd76dc0af5b4_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_fd76dc0af5b4_17.scope = .yes ∧
    e.identity check_fd76dc0af5b4_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fd76dc0af5b4_17.office check_fd76dc0af5b4_17.task = .yes ∧
    e.recorded check_fd76dc0af5b4_17.office check_fd76dc0af5b4_17.task = .yes ∧ routeCheck check_fd76dc0af5b4_17.route e = .yes :=
  completed_iff check_fd76dc0af5b4_17 e
example : tests check_fd76dc0af5b4_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第四条（节选）　坚持政府主导、部门负责、社会参与的原则，贯彻保护为主、合理利用、传承发展、创新融合的方针，推进黄梅戏保护传承工作。
指定主体实际经办的核对
-/
def check_73100aae5da5_4 : Rule :=
  ⟨"坚持政府主导、部门", "坚持政府主导、部门", "负责、社会参与的原则，贯彻保护为主、合理利用、传承发展、创新融合的方针，推进黄梅戏保护传承工作", .routine⟩
theorem rule_73100aae5da5_4 (e : Evidence) :
    completed check_73100aae5da5_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_73100aae5da5_4.scope = .yes ∧
    e.identity check_73100aae5da5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_73100aae5da5_4.office check_73100aae5da5_4.task = .yes ∧
    e.recorded check_73100aae5da5_4.office check_73100aae5da5_4.task = .yes ∧ routeCheck check_73100aae5da5_4.route e = .yes :=
  completed_iff check_73100aae5da5_4 e
example : tests check_73100aae5da5_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

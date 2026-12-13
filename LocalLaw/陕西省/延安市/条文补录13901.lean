import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第十三条（节选）　养犬登记的具体实施办法由市人民政府制定，并向社会公布。
指定主体实际经办的核对
-/
def check_72b2bba249e7_13 : Rule :=
  ⟨"养犬登记的具体实施办法由", "市人民政府", "制定，并向社会公布", .routine⟩
theorem rule_72b2bba249e7_13 (e : Evidence) :
    completed check_72b2bba249e7_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_72b2bba249e7_13.scope = .yes ∧
    e.identity check_72b2bba249e7_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_72b2bba249e7_13.office check_72b2bba249e7_13.task = .yes ∧
    e.recorded check_72b2bba249e7_13.office check_72b2bba249e7_13.task = .yes ∧ routeCheck check_72b2bba249e7_13.route e = .yes :=
  completed_iff check_72b2bba249e7_13 e
example : tests check_72b2bba249e7_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第六条（节选）　食品安全协管员由市场监督管理部门聘任、考核。
指定主体实际经办的核对
-/
def check_0cfe4cb3aca7_6 : Rule :=
  ⟨"食品安全协管员由", "市场监督管理部门", "聘任、考核", .routine⟩
theorem rule_0cfe4cb3aca7_6 (e : Evidence) :
    completed check_0cfe4cb3aca7_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cfe4cb3aca7_6.scope = .yes ∧
    e.identity check_0cfe4cb3aca7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cfe4cb3aca7_6.office check_0cfe4cb3aca7_6.task = .yes ∧
    e.recorded check_0cfe4cb3aca7_6.office check_0cfe4cb3aca7_6.task = .yes ∧ routeCheck check_0cfe4cb3aca7_6.route e = .yes :=
  completed_iff check_0cfe4cb3aca7_6 e
example : tests check_0cfe4cb3aca7_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第十二条（节选）　市、县（市、区）人民政府根据上级人民政府下达的大气污染物排放总量控制指标，制定大气污染物排放总量控制计划，并组织实施。
指定主体实际经办的核对
-/
def check_9baf11b4df71_12 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "根据上级人民政府下达的大气污染物排放总量控制指标，制定大气污染物排放总量控制计划，并组织实施", .routine⟩
theorem rule_9baf11b4df71_12 (e : Evidence) :
    completed check_9baf11b4df71_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_9baf11b4df71_12.scope = .yes ∧
    e.identity check_9baf11b4df71_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9baf11b4df71_12.office check_9baf11b4df71_12.task = .yes ∧
    e.recorded check_9baf11b4df71_12.office check_9baf11b4df71_12.task = .yes ∧ routeCheck check_9baf11b4df71_12.route e = .yes :=
  completed_iff check_9baf11b4df71_12 e
example : tests check_9baf11b4df71_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第十二条（节选）　行业主管部门对中介机构分级分类监管，鼓励中介服务委托人通过网上中介服务平台对中介服务机构进行评价和监督。
指定主体实际经办的核对
-/
def check_46148f3ee559_12 : Rule :=
  ⟨"行业主管部门", "行业主管部门", "对中介机构分级分类监管，鼓励中介服务委托人通过网上中介服务平台对中介服务机构进行评价和监督", .routine⟩
theorem rule_46148f3ee559_12 (e : Evidence) :
    completed check_46148f3ee559_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_46148f3ee559_12.scope = .yes ∧
    e.identity check_46148f3ee559_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_46148f3ee559_12.office check_46148f3ee559_12.task = .yes ∧
    e.recorded check_46148f3ee559_12.office check_46148f3ee559_12.task = .yes ∧ routeCheck check_46148f3ee559_12.route e = .yes :=
  completed_iff check_46148f3ee559_12 e
example : tests check_46148f3ee559_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

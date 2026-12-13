import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第七条（节选）　市财政部门和农业综合开发机构制定农业综合开发项目管护的具体标准，定期组织对项目区的管护情况进行监督检查。
指定主体实际经办的核对
-/
def check_214e34e24580_7 : Rule :=
  ⟨"市财政部门和农业综合开发机构", "市财政部门和农业综合开发机构", "制定农业综合开发项目管护的具体标准，定期组织对项目区的管护情况进行监督检查", .routine⟩
theorem rule_214e34e24580_7 (e : Evidence) :
    completed check_214e34e24580_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_214e34e24580_7.scope = .yes ∧
    e.identity check_214e34e24580_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_214e34e24580_7.office check_214e34e24580_7.task = .yes ∧
    e.recorded check_214e34e24580_7.office check_214e34e24580_7.task = .yes ∧ routeCheck check_214e34e24580_7.route e = .yes :=
  completed_iff check_214e34e24580_7 e
example : tests check_214e34e24580_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第十条（节选）　政府投资的市政基础设施由住房城乡建设部门或者政府确定的单位组织建设。
指定主体实际经办的核对
-/
def check_a706f4520460_10 : Rule :=
  ⟨"政府投资的市政基础设施由", "住房城乡建设部门或者政府", "确定的单位组织建设", .routine⟩
theorem rule_a706f4520460_10 (e : Evidence) :
    completed check_a706f4520460_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_a706f4520460_10.scope = .yes ∧
    e.identity check_a706f4520460_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a706f4520460_10.office check_a706f4520460_10.task = .yes ∧
    e.recorded check_a706f4520460_10.office check_a706f4520460_10.task = .yes ∧ routeCheck check_a706f4520460_10.route e = .yes :=
  completed_iff check_a706f4520460_10 e
example : tests check_a706f4520460_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第十五条（节选）　市水行政主管部门按照凿井施工单位或者个人的技术能力和施工能力实行分级管理。
指定主体实际经办的核对
-/
def check_dc53312064fc_15 : Rule :=
  ⟨"市水行政主管部门", "市水行政主管部门", "按照凿井施工单位或者个人的技术能力和施工能力实行分级管理", .routine⟩
theorem rule_dc53312064fc_15 (e : Evidence) :
    completed check_dc53312064fc_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_dc53312064fc_15.scope = .yes ∧
    e.identity check_dc53312064fc_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dc53312064fc_15.office check_dc53312064fc_15.task = .yes ∧
    e.recorded check_dc53312064fc_15.office check_dc53312064fc_15.task = .yes ∧ routeCheck check_dc53312064fc_15.route e = .yes :=
  completed_iff check_dc53312064fc_15 e
example : tests check_dc53312064fc_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第十九条（节选）　举报奖励办法由区县人民政府制定并公布。
指定主体实际经办的核对
-/
def check_61b347cb2aa0_19 : Rule :=
  ⟨"举报奖励办法由", "区县人民政府", "制定并公布", .routine⟩
theorem rule_61b347cb2aa0_19 (e : Evidence) :
    completed check_61b347cb2aa0_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_61b347cb2aa0_19.scope = .yes ∧
    e.identity check_61b347cb2aa0_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_61b347cb2aa0_19.office check_61b347cb2aa0_19.task = .yes ∧
    e.recorded check_61b347cb2aa0_19.office check_61b347cb2aa0_19.task = .yes ∧ routeCheck check_61b347cb2aa0_19.route e = .yes :=
  completed_iff check_61b347cb2aa0_19 e
example : tests check_61b347cb2aa0_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第三十条（节选）　具体办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_a3808cc90842_30 : Rule :=
  ⟨"具体办法由", "市人民政府", "制定", .routine⟩
theorem rule_a3808cc90842_30 (e : Evidence) :
    completed check_a3808cc90842_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3808cc90842_30.scope = .yes ∧
    e.identity check_a3808cc90842_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3808cc90842_30.office check_a3808cc90842_30.task = .yes ∧
    e.recorded check_a3808cc90842_30.office check_a3808cc90842_30.task = .yes ∧ routeCheck check_a3808cc90842_30.route e = .yes :=
  completed_iff check_a3808cc90842_30 e
example : tests check_a3808cc90842_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

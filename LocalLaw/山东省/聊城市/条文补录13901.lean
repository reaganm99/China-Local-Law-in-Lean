import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第四十二条（节选）　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。
指定主体实际经办的核对
-/
def check_8cc1596624e5_42 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的地方性法规的解释权属于常务委员会", .routine⟩
theorem rule_8cc1596624e5_42 (e : Evidence) :
    completed check_8cc1596624e5_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_8cc1596624e5_42.scope = .yes ∧
    e.identity check_8cc1596624e5_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8cc1596624e5_42.office check_8cc1596624e5_42.task = .yes ∧
    e.recorded check_8cc1596624e5_42.office check_8cc1596624e5_42.task = .yes ∧ routeCheck check_8cc1596624e5_42.route e = .yes :=
  completed_iff check_8cc1596624e5_42 e
example : tests check_8cc1596624e5_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第十二条（节选）　专职网格员的产生，由市网格化服务管理机构会同市人民政府人力资源和社会保障等部门制定方案。
指定主体共同办理的核对
-/
def check_2e5a840703cc_12 : Rule :=
  ⟨"专职网格员的产生，由", "市网格化服务管理机构", "会同市人民政府人力资源和社会保障等部门制定方案", .coordination⟩
theorem rule_2e5a840703cc_12 (e : Evidence) :
    completed check_2e5a840703cc_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e5a840703cc_12.scope = .yes ∧
    e.identity check_2e5a840703cc_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e5a840703cc_12.office check_2e5a840703cc_12.task = .yes ∧
    e.recorded check_2e5a840703cc_12.office check_2e5a840703cc_12.task = .yes ∧ routeCheck check_2e5a840703cc_12.route e = .yes :=
  completed_iff check_2e5a840703cc_12 e
example : tests check_2e5a840703cc_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第四条（节选）　（二）自然资源和规划部门负责户外广告设施和招牌设置专项规划的审查工作。
指定主体实际经办的核对
-/
def check_6686af0e959d_4 : Rule :=
  ⟨"（二）自然资源和规划部门", "（二）自然资源和规划部门", "负责户外广告设施和招牌设置专项规划的审查工作", .routine⟩
theorem rule_6686af0e959d_4 (e : Evidence) :
    completed check_6686af0e959d_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_6686af0e959d_4.scope = .yes ∧
    e.identity check_6686af0e959d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6686af0e959d_4.office check_6686af0e959d_4.task = .yes ∧
    e.recorded check_6686af0e959d_4.office check_6686af0e959d_4.task = .yes ∧ routeCheck check_6686af0e959d_4.route e = .yes :=
  completed_iff check_6686af0e959d_4 e
example : tests check_6686af0e959d_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第五条（节选）　市人民政府生态环境主管部门对本行政区域内水生态环境保护工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_c05b328b2e02_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对本行政区域内水生态环境保护工作实施统一监督管理", .routine⟩
theorem rule_c05b328b2e02_5 (e : Evidence) :
    completed check_c05b328b2e02_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c05b328b2e02_5.scope = .yes ∧
    e.identity check_c05b328b2e02_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c05b328b2e02_5.office check_c05b328b2e02_5.task = .yes ∧
    e.recorded check_c05b328b2e02_5.office check_c05b328b2e02_5.task = .yes ∧ routeCheck check_c05b328b2e02_5.route e = .yes :=
  completed_iff check_c05b328b2e02_5 e
example : tests check_c05b328b2e02_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文节选
第十三条（节选）　举报奖励办法由聊城市人民政府制定并公布。
指定主体实际经办的核对
-/
def check_b47d31019182_13 : Rule :=
  ⟨"举报奖励办法由", "聊城市人民政府", "制定并公布", .routine⟩
theorem rule_b47d31019182_13 (e : Evidence) :
    completed check_b47d31019182_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_b47d31019182_13.scope = .yes ∧
    e.identity check_b47d31019182_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b47d31019182_13.office check_b47d31019182_13.task = .yes ∧
    e.recorded check_b47d31019182_13.office check_b47d31019182_13.task = .yes ∧ routeCheck check_b47d31019182_13.route e = .yes :=
  completed_iff check_b47d31019182_13 e
example : tests check_b47d31019182_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第五十五条（节选）　联合执法由市、县（市、区）人民政府组织实施。
指定主体实际经办的核对
-/
def check_c558358b5288_55 : Rule :=
  ⟨"联合执法由", "市、县（市、区）人民政府", "组织实施", .routine⟩
theorem rule_c558358b5288_55 (e : Evidence) :
    completed check_c558358b5288_55 e = true ↔ e.sameMatter = true ∧ e.conditions check_c558358b5288_55.scope = .yes ∧
    e.identity check_c558358b5288_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c558358b5288_55.office check_c558358b5288_55.task = .yes ∧
    e.recorded check_c558358b5288_55.office check_c558358b5288_55.task = .yes ∧ routeCheck check_c558358b5288_55.route e = .yes :=
  completed_iff check_c558358b5288_55 e
example : tests check_c558358b5288_55 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

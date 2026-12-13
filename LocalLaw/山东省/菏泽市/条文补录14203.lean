import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第三十四条（节选）　入户端口以外或者用热分户计量装置及以外的供热经营设施的维修、养护、更新责任，按照有关规定，由供热企业承担。
指定主体实际经办的核对
-/
def check_bc7809cddabc_34 : Rule :=
  ⟨"入户端口以外或者用热分户计量装置及以外的供热经营设施的维修、养护、更新责任，按照有关规定，由", "供热企业", "承担", .routine⟩
theorem rule_bc7809cddabc_34 (e : Evidence) :
    completed check_bc7809cddabc_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc7809cddabc_34.scope = .yes ∧
    e.identity check_bc7809cddabc_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc7809cddabc_34.office check_bc7809cddabc_34.task = .yes ∧
    e.recorded check_bc7809cddabc_34.office check_bc7809cddabc_34.task = .yes ∧ routeCheck check_bc7809cddabc_34.route e = .yes :=
  completed_iff check_bc7809cddabc_34 e
example : tests check_bc7809cddabc_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四条（节选）　市、县（区）人民政府对本行政区域内的大气环境质量负责，将大气污染防治工作所需经费纳入本级财政预算。
指定主体实际经办的核对
-/
def check_27cc98f88101_4 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "对本行政区域内的大气环境质量负责，将大气污染防治工作所需经费纳入本级财政预算", .routine⟩
theorem rule_27cc98f88101_4 (e : Evidence) :
    completed check_27cc98f88101_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_27cc98f88101_4.scope = .yes ∧
    e.identity check_27cc98f88101_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_27cc98f88101_4.office check_27cc98f88101_4.task = .yes ∧
    e.recorded check_27cc98f88101_4.office check_27cc98f88101_4.task = .yes ∧ routeCheck check_27cc98f88101_4.route e = .yes :=
  completed_iff check_27cc98f88101_4 e
example : tests check_27cc98f88101_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第五条（节选）　生态环境主管部门对本行政区域内的大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_27cc98f88101_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内的大气污染防治实施统一监督管理", .routine⟩
theorem rule_27cc98f88101_5 (e : Evidence) :
    completed check_27cc98f88101_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_27cc98f88101_5.scope = .yes ∧
    e.identity check_27cc98f88101_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_27cc98f88101_5.office check_27cc98f88101_5.task = .yes ∧
    e.recorded check_27cc98f88101_5.office check_27cc98f88101_5.task = .yes ∧ routeCheck check_27cc98f88101_5.route e = .yes :=
  completed_iff check_27cc98f88101_5 e
example : tests check_27cc98f88101_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第九条（节选）　奖励办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_0556c9396557_9 : Rule :=
  ⟨"奖励办法由", "市人民政府", "制定", .routine⟩
theorem rule_0556c9396557_9 (e : Evidence) :
    completed check_0556c9396557_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_0556c9396557_9.scope = .yes ∧
    e.identity check_0556c9396557_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0556c9396557_9.office check_0556c9396557_9.task = .yes ∧
    e.recorded check_0556c9396557_9.office check_0556c9396557_9.task = .yes ∧ routeCheck check_0556c9396557_9.route e = .yes :=
  completed_iff check_0556c9396557_9 e
example : tests check_0556c9396557_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

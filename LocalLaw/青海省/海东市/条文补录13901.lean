import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处、村(居)民委员会组织社区各族居民开展多种形式的交流活动，引导居民相互尊重、团结互助，构建互嵌式社会结构和社区环境，创造各民族共居、共融、共乐和包容的民族团结进步关系。
指定主体实际经办的核对
-/
def check_f0e6ee2ddbb1_36 : Rule :=
  ⟨"乡镇人民政府、街道办事处、村(居)民委员会", "乡镇人民政府、街道办事处、村(居)民委员会", "组织社区各族居民开展多种形式的交流活动，引导居民相互尊重、团结互助，构建互嵌式社会结构和社区环境，创造各民族共居、共融、共乐和包容的民族团结进步关系", .routine⟩
theorem rule_f0e6ee2ddbb1_36 (e : Evidence) :
    completed check_f0e6ee2ddbb1_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_f0e6ee2ddbb1_36.scope = .yes ∧
    e.identity check_f0e6ee2ddbb1_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f0e6ee2ddbb1_36.office check_f0e6ee2ddbb1_36.task = .yes ∧
    e.recorded check_f0e6ee2ddbb1_36.office check_f0e6ee2ddbb1_36.task = .yes ∧ routeCheck check_f0e6ee2ddbb1_36.route e = .yes :=
  completed_iff check_f0e6ee2ddbb1_36 e
example : tests check_f0e6ee2ddbb1_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第三十九条（节选）　市人民政府根据本条例，结合本行政区域的实际情况，制定实施办法。
指定主体实际经办的核对
-/
def check_80f7b6d93112_39 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据本条例，结合本行政区域的实际情况，制定实施办法", .routine⟩
theorem rule_80f7b6d93112_39 (e : Evidence) :
    completed check_80f7b6d93112_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_80f7b6d93112_39.scope = .yes ∧
    e.identity check_80f7b6d93112_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_80f7b6d93112_39.office check_80f7b6d93112_39.task = .yes ∧
    e.recorded check_80f7b6d93112_39.office check_80f7b6d93112_39.task = .yes ∧ routeCheck check_80f7b6d93112_39.route e = .yes :=
  completed_iff check_80f7b6d93112_39 e
example : tests check_80f7b6d93112_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

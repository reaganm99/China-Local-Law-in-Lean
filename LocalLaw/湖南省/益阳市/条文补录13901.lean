import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第三十四条（节选）　益阳高新技术产业开发区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会在职权范围内履行本区域城镇开发边界以外集体土地上的农村村民住房建设管理职责。
指定主体实际经办的核对
-/
def check_22518f8f11f9_34 : Rule :=
  ⟨"益阳高新技术产业开发区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会", "益阳高新技术产业开发区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会", "在职权范围内履行本区域城镇开发边界以外集体土地上的农村村民住房建设管理职责", .routine⟩
theorem rule_22518f8f11f9_34 (e : Evidence) :
    completed check_22518f8f11f9_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_22518f8f11f9_34.scope = .yes ∧
    e.identity check_22518f8f11f9_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_22518f8f11f9_34.office check_22518f8f11f9_34.task = .yes ∧
    e.recorded check_22518f8f11f9_34.office check_22518f8f11f9_34.task = .yes ∧ routeCheck check_22518f8f11f9_34.route e = .yes :=
  completed_iff check_22518f8f11f9_34 e
example : tests check_22518f8f11f9_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第三十五条（节选）　街道办事处对属于本区域内城镇开发边界以外集体土地上的住房建设管理，履行本条例对乡镇人民政府规定的农村村民住房建设监督管理服务职能。
指定主体实际经办的核对
-/
def check_22518f8f11f9_35 : Rule :=
  ⟨"街道办事处", "街道办事处", "对属于本区域内城镇开发边界以外集体土地上的住房建设管理，履行本条例对乡镇人民政府规定的农村村民住房建设监督管理服务职能", .routine⟩
theorem rule_22518f8f11f9_35 (e : Evidence) :
    completed check_22518f8f11f9_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_22518f8f11f9_35.scope = .yes ∧
    e.identity check_22518f8f11f9_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_22518f8f11f9_35.office check_22518f8f11f9_35.task = .yes ∧
    e.recorded check_22518f8f11f9_35.office check_22518f8f11f9_35.task = .yes ∧ routeCheck check_22518f8f11f9_35.route e = .yes :=
  completed_iff check_22518f8f11f9_35 e
example : tests check_22518f8f11f9_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第五条（节选）　益阳高新技术产业开发区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会在职权范围内履行山体水体保护职责。
指定主体实际经办的核对
-/
def check_0aa0c0866e5c_5 : Rule :=
  ⟨"益阳高新技术产业开发区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会", "益阳高新技术产业开发区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会", "在职权范围内履行山体水体保护职责", .routine⟩
theorem rule_0aa0c0866e5c_5 (e : Evidence) :
    completed check_0aa0c0866e5c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0aa0c0866e5c_5.scope = .yes ∧
    e.identity check_0aa0c0866e5c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0aa0c0866e5c_5.office check_0aa0c0866e5c_5.task = .yes ∧
    e.recorded check_0aa0c0866e5c_5.office check_0aa0c0866e5c_5.task = .yes ∧ routeCheck check_0aa0c0866e5c_5.route e = .yes :=
  completed_iff check_0aa0c0866e5c_5 e
example : tests check_0aa0c0866e5c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第五十条（节选）　益阳高新技术产业开发区管理委员会在职权范围内履行资江保护职责。
指定主体实际经办的核对
-/
def check_3903067399c5_50 : Rule :=
  ⟨"益阳高新技术产业开发区管理委员会", "益阳高新技术产业开发区管理委员会", "在职权范围内履行资江保护职责", .routine⟩
theorem rule_3903067399c5_50 (e : Evidence) :
    completed check_3903067399c5_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_3903067399c5_50.scope = .yes ∧
    e.identity check_3903067399c5_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3903067399c5_50.office check_3903067399c5_50.task = .yes ∧
    e.recorded check_3903067399c5_50.office check_3903067399c5_50.task = .yes ∧ routeCheck check_3903067399c5_50.route e = .yes :=
  completed_iff check_3903067399c5_50 e
example : tests check_3903067399c5_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

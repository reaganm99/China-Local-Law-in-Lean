import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黔西南布依族苗族自治州反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500
原文节选
第七条（节选）　餐饮行业协会依法制定、实施反餐饮浪费自律规范，发布反餐饮浪费倡议，宣传、普及防止食品浪费知识，引导会员履行反餐饮浪费责任，将反餐饮浪费纳入行业评优指标体系。
指定主体实际经办的核对
-/
def check_5ecfb808a05d_7 : Rule :=
  ⟨"餐饮行业协会", "餐饮行业协会", "依法制定、实施反餐饮浪费自律规范，发布反餐饮浪费倡议，宣传、普及防止食品浪费知识，引导会员履行反餐饮浪费责任，将反餐饮浪费纳入行业评优指标体系", .routine⟩
theorem rule_5ecfb808a05d_7 (e : Evidence) :
    completed check_5ecfb808a05d_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_5ecfb808a05d_7.scope = .yes ∧
    e.identity check_5ecfb808a05d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5ecfb808a05d_7.office check_5ecfb808a05d_7.task = .yes ∧
    e.recorded check_5ecfb808a05d_7.office check_5ecfb808a05d_7.task = .yes ∧ routeCheck check_5ecfb808a05d_7.route e = .yes :=
  completed_iff check_5ecfb808a05d_7 e
example : tests check_5ecfb808a05d_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第八条（节选）　自治州人民政府建立古茶树资源保护专家委员会，具体承担对古茶树资源保护、研究、开发利用的咨询、论证工作，提出制定相应技术规范和技术标准的建议。
指定主体实际经办的核对
-/
def check_6ef9ae6f3ce0_8 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "建立古茶树资源保护专家委员会，具体承担对古茶树资源保护、研究、开发利用的咨询、论证工作，提出制定相应技术规范和技术标准的建议", .routine⟩
theorem rule_6ef9ae6f3ce0_8 (e : Evidence) :
    completed check_6ef9ae6f3ce0_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ef9ae6f3ce0_8.scope = .yes ∧
    e.identity check_6ef9ae6f3ce0_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ef9ae6f3ce0_8.office check_6ef9ae6f3ce0_8.task = .yes ∧
    e.recorded check_6ef9ae6f3ce0_8.office check_6ef9ae6f3ce0_8.task = .yes ∧ routeCheck check_6ef9ae6f3ce0_8.route e = .yes :=
  completed_iff check_6ef9ae6f3ce0_8 e
example : tests check_6ef9ae6f3ce0_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

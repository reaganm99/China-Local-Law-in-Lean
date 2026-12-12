import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第十一条（节选）　西溪河岸线保护规划应当明确下列内容：（一）岸线保护、利用和管理的原则、目标、任务；（二）岸线功能布局及区域范围；（三）岸线分段保护措施及部门职责；（四）其他应当纳入规划的内容。
清单义务适用
-/
def check_35c5acb87b53_11 : Rule := ⟨.duty, "西溪河岸线保护规划应当明确下列内容：", ["岸线保护、利用和管理的原则、目标、任务", "岸线功能布局及区域范围", "岸线分段保护措施及部门职责", "其他应当纳入规划的内容"]⟩
theorem rule_35c5acb87b53_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_35c5acb87b53_11.items[k]? = some s) (a : eligible e s) :
    review check_35c5acb87b53_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_35c5acb87b53_11 e k s h a
example : tests check_35c5acb87b53_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

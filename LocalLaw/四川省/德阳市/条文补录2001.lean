import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第四条（节选）　绵竹年画的保护工作应当坚持以下原则：（一）保护为主、抢救第一、合理利用、传承发展；（二）政府主导、部门负责、社会参与；（三）注重真实性、整体性和传承性。
清单义务适用
-/
def check_2ce8be850ce8_4 : Rule := ⟨.duty, "绵竹年画的保护工作应当坚持以下原则：", ["保护为主、抢救第一、合理利用、传承发展", "政府主导、部门负责、社会参与", "注重真实性、整体性和传承性"]⟩
theorem rule_2ce8be850ce8_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_2ce8be850ce8_4.items[k]? = some s) (a : eligible e s) :
    review check_2ce8be850ce8_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2ce8be850ce8_4 e k s h a
example : tests check_2ce8be850ce8_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

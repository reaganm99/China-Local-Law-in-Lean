import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第十二条（节选）　开办农贸市场应当具备以下条件：（一）有符合农贸市场专项规划和农贸市场建设与管理规范要求的场所、设施；（二）有相应的资金；（三）有相应的管理机构和管理人员；（四）法律、法规规定的其他条件。
清单义务适用
-/
def check_1ceda34ac6d6_12 : Rule := ⟨.duty, "开办农贸市场应当具备以下条件：", ["有符合农贸市场专项规划和农贸市场建设与管理规范要求的场所、设施", "有相应的资金", "有相应的管理机构和管理人员", "法律、法规规定的其他条件"]⟩
theorem rule_1ceda34ac6d6_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_1ceda34ac6d6_12.items[k]? = some s) (a : eligible e s) :
    review check_1ceda34ac6d6_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1ceda34ac6d6_12 e k s h a
example : tests check_1ceda34ac6d6_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

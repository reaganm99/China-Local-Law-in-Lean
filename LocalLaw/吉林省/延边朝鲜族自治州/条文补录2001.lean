import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第十七条（节选）　提案人提请常务委员会审议的法规案应当包括以下文件：（一）关于提请审议法规草案的议案；（二）法规草案；（三）关于法规草案的说明；（四）制定或者修改法规的依据和参考资料。
清单义务适用
-/
def check_820c4fada633_17 : Rule := ⟨.duty, "提案人提请常务委员会审议的法规案应当包括以下文件：", ["关于提请审议法规草案的议案", "法规草案", "关于法规草案的说明", "制定或者修改法规的依据和参考资料"]⟩
theorem rule_820c4fada633_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_820c4fada633_17.items[k]? = some s) (a : eligible e s) :
    review check_820c4fada633_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_820c4fada633_17 e k s h a
example : tests check_820c4fada633_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第二十四条（节选）　提请代表大会或者常务委员会审议表决的法规案应当包括以下文件：（一）关于提请审议法规草案的议案；（二）法规草案；（三）关于法规草案的说明；（四）制定或者修改法规的依据和参考资料。
清单义务适用
-/
def check_820c4fada633_24 : Rule := ⟨.duty, "提请代表大会或者常务委员会审议表决的法规案应当包括以下文件：", ["关于提请审议法规草案的议案", "法规草案", "关于法规草案的说明", "制定或者修改法规的依据和参考资料"]⟩
theorem rule_820c4fada633_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_820c4fada633_24.items[k]? = some s) (a : eligible e s) :
    review check_820c4fada633_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_820c4fada633_24 e k s h a
example : tests check_820c4fada633_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

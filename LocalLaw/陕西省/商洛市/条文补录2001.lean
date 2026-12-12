import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第六十二条（节选）　法规草案的说明应当包括以下内容：（一）法规制定、修改、废止的必要性、可行性；（二）立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况；（三）法规案起草或者形成过程；（四）法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况；（五）其他需要说明的情况。
清单义务适用
-/
def check_00137d7bc0d4_62 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["法规制定、修改、废止的必要性、可行性", "立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况", "法规案起草或者形成过程", "法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况", "其他需要说明的情况"]⟩
theorem rule_00137d7bc0d4_62 (e : Evidence) (k : Nat) (s : String)
    (h : check_00137d7bc0d4_62.items[k]? = some s) (a : eligible e s) :
    review check_00137d7bc0d4_62 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_00137d7bc0d4_62 e k s h a
example : tests check_00137d7bc0d4_62 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

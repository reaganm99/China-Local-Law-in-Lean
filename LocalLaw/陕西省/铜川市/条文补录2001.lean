import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第五十四条（节选）　法规草案的说明应当包括以下内容：（一）法规制定、修改、废止的必要性、可行性；（二）法规案起草或者形成过程；（三）立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况；（四）法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况；（五）其他需要说明的情况。
清单义务适用
-/
def check_75f8636c416e_54 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["法规制定、修改、废止的必要性、可行性", "法规案起草或者形成过程", "立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况", "法规案主要内容，以及对合法性问题或者重大分歧意见的协调处理情况", "其他需要说明的情况"]⟩
theorem rule_75f8636c416e_54 (e : Evidence) (k : Nat) (s : String)
    (h : check_75f8636c416e_54.items[k]? = some s) (a : eligible e s) :
    review check_75f8636c416e_54 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_75f8636c416e_54 e k s h a
example : tests check_75f8636c416e_54 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第十五条（节选）　禁止从事下列危害魏长城的活动：（一）取土、取沙、取石或者种植、采挖、放牧；（二）刻划、涂污，攀爬；（三）架设、安装与保护无关的设施设备，搭建临时建筑；（四）驾驶或者利用交通工具等跨越、碾压长城；（五）展示可能损坏长城的器具；（六）有组织地在未辟为参观游览区的长城段落举行活动；（七）挖掘沟渠、窑洞，修建坟墓；（八）在保护范围内倾倒垃圾、排放污染物、丢弃废弃物；（九）法律法规禁止的其他活动。
清单禁止适用
-/
def check_81a53972a5c9_15 : Rule := ⟨.prohibition, "禁止从事下列危害魏长城的活动：", ["取土、取沙、取石或者种植、采挖、放牧", "刻划、涂污，攀爬", "架设、安装与保护无关的设施设备，搭建临时建筑", "驾驶或者利用交通工具等跨越、碾压长城", "展示可能损坏长城的器具", "有组织地在未辟为参观游览区的长城段落举行活动", "挖掘沟渠、窑洞，修建坟墓", "在保护范围内倾倒垃圾、排放污染物、丢弃废弃物", "法律法规禁止的其他活动"]⟩
theorem rule_81a53972a5c9_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_81a53972a5c9_15.items[k]? = some s) (a : eligible e s) :
    review check_81a53972a5c9_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_81a53972a5c9_15 e k s h a
example : tests check_81a53972a5c9_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第二十一条（节选）　任何单位、个人不得实施下列损害古树名木及其生长环境的行为：（一）国务院《古树名木保护条例》第十七条规定的禁止行为；（二）在古树名木上钉钉、折枝、采脂、摘采果实等；（三）在安装、拆建、勘探、绿化等作业或者举办活动时，将古树名木树干作为支撑物或者固定物。
清单禁止适用
-/
def check_14725648f1b8_21 : Rule := ⟨.prohibition, "任何单位、个人不得实施下列损害古树名木及其生长环境的行为：", ["国务院《古树名木保护条例》第十七条规定的禁止行为", "在古树名木上钉钉、折枝、采脂、摘采果实等", "在安装、拆建、勘探、绿化等作业或者举办活动时，将古树名木树干作为支撑物或者固定物"]⟩
theorem rule_14725648f1b8_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_14725648f1b8_21.items[k]? = some s) (a : eligible e s) :
    review check_14725648f1b8_21 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_14725648f1b8_21 e k s h a
example : tests check_14725648f1b8_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第十一条（节选）　电梯安装、改造、修理单位应当履行以下义务：（一）不得转委托或者变相转委托电梯安装、改造、修理业务；（二）施工期间采取必要的安全防护措施，在电梯口等显著位置设置警示标志和公示牌；（三）更换电梯主要部件、安全附件以及安全保护装置的，应当明确质量保证期限，并做好更换记录；（四）不得通过更改软件程序、变动硬件设施等设置技术障碍。
清单义务适用
-/
def check_15acfa3d6f96_11 : Rule := ⟨.duty, "电梯安装、改造、修理单位应当履行以下义务：", ["不得转委托或者变相转委托电梯安装、改造、修理业务", "施工期间采取必要的安全防护措施，在电梯口等显著位置设置警示标志和公示牌", "更换电梯主要部件、安全附件以及安全保护装置的，应当明确质量保证期限，并做好更换记录", "不得通过更改软件程序、变动硬件设施等设置技术障碍"]⟩
theorem rule_15acfa3d6f96_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_15acfa3d6f96_11.items[k]? = some s) (a : eligible e s) :
    review check_15acfa3d6f96_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_15acfa3d6f96_11 e k s h a
example : tests check_15acfa3d6f96_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第二十三条（节选）　城市公园应当设置下列标识：（一）在城市公园的主要出入口，应设置城市公园平面示意图及信息板；（二）在城市公园内道路主要出入口和多个道路交叉处，应设置道路导向标志；（三）在城市公园主要景点、游客服务中心和各类公共设施周边，宜设置位置标志；（四）在城市公园内无障碍设施周边，应设置无障碍标识；（五）在城市公园内可能对人身安全造成影响的区域，应设置醒目的安全警示标志。
清单义务适用
-/
def check_e1337683b5ad_23 : Rule := ⟨.duty, "城市公园应当设置下列标识：", ["在城市公园的主要出入口，应设置城市公园平面示意图及信息板", "在城市公园内道路主要出入口和多个道路交叉处，应设置道路导向标志", "在城市公园主要景点、游客服务中心和各类公共设施周边，宜设置位置标志", "在城市公园内无障碍设施周边，应设置无障碍标识", "在城市公园内可能对人身安全造成影响的区域，应设置醒目的安全警示标志"]⟩
theorem rule_e1337683b5ad_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_e1337683b5ad_23.items[k]? = some s) (a : eligible e s) :
    review check_e1337683b5ad_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e1337683b5ad_23 e k s h a
example : tests check_e1337683b5ad_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第三十六条（节选）　任何单位和个人不得从事下列影响停车位使用的行为：（一）擅自在道路路内停车位或者其他公共区域未取得专属使用权的停车位上设置地桩、地锁、围栏、杂物等固定或者可移动障碍物；（二）占用道路路内停车位停放机动车，从事经营性展示、清洗、维修车辆；（三）擅自占用无障碍停车位；（四）法律法规规定的其他禁止行为。
清单禁止适用
-/
def check_ccd3b0747a7a_36 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列影响停车位使用的行为：", ["擅自在道路路内停车位或者其他公共区域未取得专属使用权的停车位上设置地桩、地锁、围栏、杂物等固定或者可移动障碍物", "占用道路路内停车位停放机动车，从事经营性展示、清洗、维修车辆", "擅自占用无障碍停车位", "法律法规规定的其他禁止行为"]⟩
theorem rule_ccd3b0747a7a_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_ccd3b0747a7a_36.items[k]? = some s) (a : eligible e s) :
    review check_ccd3b0747a7a_36 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_ccd3b0747a7a_36 e k s h a
example : tests check_ccd3b0747a7a_36 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

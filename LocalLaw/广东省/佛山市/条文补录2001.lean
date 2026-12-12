import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第十六条（节选）　道路和管线铺设工程施工单位在施工时，还应当采取以下措施：（一）路面切割、破碎等作业时，采取洒水等有效扬尘污染防治措施；（二）采取分段开挖、分段回填的方式施工，已回填的沟槽，应当进行覆盖或者采取洒水等有效扬尘污染防治措施。
清单义务适用
-/
def check_c1a3000fc9b2_16 : Rule := ⟨.duty, "道路和管线铺设工程施工单位在施工时，还应当采取以下措施：", ["路面切割、破碎等作业时，采取洒水等有效扬尘污染防治措施", "采取分段开挖、分段回填的方式施工，已回填的沟槽，应当进行覆盖或者采取洒水等有效扬尘污染防治措施"]⟩
theorem rule_c1a3000fc9b2_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_c1a3000fc9b2_16.items[k]? = some s) (a : eligible e s) :
    review check_c1a3000fc9b2_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c1a3000fc9b2_16 e k s h a
example : tests check_c1a3000fc9b2_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第十三条（节选）　货运源头单位不得有以下行为：（一）超过标准装载配载，并放行上路；（二）为无牌无证、证照不全、不出示牌证的车辆、车辆驾驶人员装载配载；（三）为超限超载的货物运输车辆提供虚假装载配载证明；（四）不传输或者不实时传输货物装载配载信息数据至治超系统。
清单禁止适用
-/
def check_55ea5c3b1fac_13 : Rule := ⟨.prohibition, "货运源头单位不得有以下行为：", ["超过标准装载配载，并放行上路", "为无牌无证、证照不全、不出示牌证的车辆、车辆驾驶人员装载配载", "为超限超载的货物运输车辆提供虚假装载配载证明", "不传输或者不实时传输货物装载配载信息数据至治超系统"]⟩
theorem rule_55ea5c3b1fac_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_55ea5c3b1fac_13.items[k]? = some s) (a : eligible e s) :
    review check_55ea5c3b1fac_13 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_55ea5c3b1fac_13 e k s h a
example : tests check_55ea5c3b1fac_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

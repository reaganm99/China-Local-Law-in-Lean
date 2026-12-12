import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第三十条（节选）　道路停车泊位服务应当遵守以下规范：（一）停车设施标志规范，标线清晰，收费标准公开醒目；（二）道路临时停车收费人员应当佩戴统一标识，持证上岗，文明服务，礼貌待人；（三）遵守道路临时停车服务时间，主动引导车辆顺向、有序停放。
清单义务适用
-/
def check_878f8b2750ab_30 : Rule := ⟨.duty, "道路停车泊位服务应当遵守以下规范：", ["停车设施标志规范，标线清晰，收费标准公开醒目", "道路临时停车收费人员应当佩戴统一标识，持证上岗，文明服务，礼貌待人", "遵守道路临时停车服务时间，主动引导车辆顺向、有序停放"]⟩
theorem rule_878f8b2750ab_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_878f8b2750ab_30.items[k]? = some s) (a : eligible e s) :
    review check_878f8b2750ab_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_878f8b2750ab_30 e k s h a
example : tests check_878f8b2750ab_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

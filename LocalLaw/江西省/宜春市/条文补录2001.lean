import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第二十一条（节选）　农贸市场出入口醒目位置应当设立以下标识：（一）禁止吸烟；（二）禁止携带犬只等宠物；（三）农贸市场导购图；（四）公用计量器具设置点；（五）法律、法规规定应当设立的其他标识。
清单义务适用
-/
def check_b3ff1089132b_21 : Rule := ⟨.duty, "农贸市场出入口醒目位置应当设立以下标识：", ["禁止吸烟", "禁止携带犬只等宠物", "农贸市场导购图", "公用计量器具设置点", "法律、法规规定应当设立的其他标识"]⟩
theorem rule_b3ff1089132b_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_b3ff1089132b_21.items[k]? = some s) (a : eligible e s) :
    review check_b3ff1089132b_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b3ff1089132b_21 e k s h a
example : tests check_b3ff1089132b_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宜春市居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11
原文节选
第五条（节选）　居民住宅区的业主委员会应当履行下列消防安全责任：（一）监督物业服务人落实消防安全责任；（二）督促业主、物业使用人遵守消防安全管理规定；（三）配合居（村）民委员会做好居民住宅区消防安全工作，并接受其指导和监督；（四）法律法规规定的其他消防安全责任。
清单义务适用
-/
def check_480bd6c2e2fc_5 : Rule := ⟨.duty, "居民住宅区的业主委员会应当履行下列消防安全责任：", ["监督物业服务人落实消防安全责任", "督促业主、物业使用人遵守消防安全管理规定", "配合居（村）民委员会做好居民住宅区消防安全工作，并接受其指导和监督", "法律法规规定的其他消防安全责任"]⟩
theorem rule_480bd6c2e2fc_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_480bd6c2e2fc_5.items[k]? = some s) (a : eligible e s) :
    review check_480bd6c2e2fc_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_480bd6c2e2fc_5 e k s h a
example : tests check_480bd6c2e2fc_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第二十一条（节选）　生活垃圾分类投放应当符合以下规定：（一）可回收物应当投放至可回收物收集容器或者预约再生资源回收经营企业回收；（二）厨余垃圾应当投放至厨余垃圾收集容器，不得混入废餐具等不利于后期处理的杂质；（三）有害垃圾应当投放至有害垃圾收集容器，易碎或者含有液体的有害垃圾应当在采取防止破损或者渗漏的措施后投放；（四）其他垃圾应当投放至其他垃圾收集容器。
清单义务适用
-/
def check_7f6cc3eec192_21 : Rule := ⟨.duty, "生活垃圾分类投放应当符合以下规定：", ["可回收物应当投放至可回收物收集容器或者预约再生资源回收经营企业回收", "厨余垃圾应当投放至厨余垃圾收集容器，不得混入废餐具等不利于后期处理的杂质", "有害垃圾应当投放至有害垃圾收集容器，易碎或者含有液体的有害垃圾应当在采取防止破损或者渗漏的措施后投放", "其他垃圾应当投放至其他垃圾收集容器"]⟩
theorem rule_7f6cc3eec192_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_7f6cc3eec192_21.items[k]? = some s) (a : eligible e s) :
    review check_7f6cc3eec192_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7f6cc3eec192_21 e k s h a
example : tests check_7f6cc3eec192_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

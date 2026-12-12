import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第十二条（节选）　历史文化街区、历史文化名镇、传统村落的保护责任人应当履行下列保护责任：（一）保持传统格局、历史风貌、特色装饰、空间尺度、主要景观视廊和历史环境要素的完整性；（二）保障保护对象的安全，确保防灾、消防等公共设施、设备正常使用；（三）开展日常巡查，发现危害行为及时制止、处理；（四）保持保护范围内环境的整洁、美观；（五）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_6b0a80e7f27c_12 : Rule := ⟨.duty, "历史文化街区、历史文化名镇、传统村落的保护责任人应当履行下列保护责任：", ["保持传统格局、历史风貌、特色装饰、空间尺度、主要景观视廊和历史环境要素的完整性", "保障保护对象的安全，确保防灾、消防等公共设施、设备正常使用", "开展日常巡查，发现危害行为及时制止、处理", "保持保护范围内环境的整洁、美观", "法律、法规规定的其他保护责任"]⟩
theorem rule_6b0a80e7f27c_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b0a80e7f27c_12.items[k]? = some s) (a : eligible e s) :
    review check_6b0a80e7f27c_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6b0a80e7f27c_12 e k s h a
example : tests check_6b0a80e7f27c_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第十八条（节选）　核心保护区内禁止下列活动：（一）在建筑物屋顶及外立面使用彩钢瓦、石棉瓦、树脂瓦以及反光材料，安装影响历史风貌的太阳能、水箱、水塔、排烟管道、电视塔、通讯和电力设备等设施；（二）安装使用卷闸及其他影响历史风貌的设施；（三）摆放、安装与历史风貌不相协调的广告牌匾、遮阳棚；（四）使用高音喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传等活动；（五）擅自占道经营、摆摊设点，乱停乱放机动车、非机动车；（六）擅自设置、移动、涂改或者损毁标志牌；（七）法律、法规禁止的其他行为。
清单禁止适用
-/
def check_6b0a80e7f27c_18 : Rule := ⟨.prohibition, "核心保护区内禁止下列活动：", ["在建筑物屋顶及外立面使用彩钢瓦、石棉瓦、树脂瓦以及反光材料，安装影响历史风貌的太阳能、水箱、水塔、排烟管道、电视塔、通讯和电力设备等设施", "安装使用卷闸及其他影响历史风貌的设施", "摆放、安装与历史风貌不相协调的广告牌匾、遮阳棚", "使用高音喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传等活动", "擅自占道经营、摆摊设点，乱停乱放机动车、非机动车", "擅自设置、移动、涂改或者损毁标志牌", "法律、法规禁止的其他行为"]⟩
theorem rule_6b0a80e7f27c_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b0a80e7f27c_18.items[k]? = some s) (a : eligible e s) :
    review check_6b0a80e7f27c_18 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_6b0a80e7f27c_18 e k s h a
example : tests check_6b0a80e7f27c_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

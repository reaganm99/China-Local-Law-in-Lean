import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第十九条（节选）　业主在物业服务管理活动中，履行下列义务：（一）遵守管理规约和业主大会议事规则；（二）遵守物业服务管理区域内共有部分和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的要求；（三）执行业主大会、业主大会授权业主委员会或者物业管理委员会作出的决定；（四）配合物业服务人实施物业服务管理；（五）按照国家有关规定交纳维修资金；（六）按时交纳物业费；（七）履行房屋安全使用责任；（八）按照规定投放垃圾；（九）法律、法规规定的其他义务。
逐项分工核对
-/
def check_7aabbf2f887c_19 : Rule := ⟨.responsibility, "业主在物业服务管理活动中，履行下列义务：", ["遵守管理规约和业主大会议事规则", "遵守物业服务管理区域内共有部分和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的要求", "执行业主大会、业主大会授权业主委员会或者物业管理委员会作出的决定", "配合物业服务人实施物业服务管理", "按照国家有关规定交纳维修资金", "按时交纳物业费", "履行房屋安全使用责任", "按照规定投放垃圾", "法律、法规规定的其他义务"]⟩
theorem rule_7aabbf2f887c_19 (e : Evidence) (k : Nat) (s : String) (h : check_7aabbf2f887c_19.items[k]? = some s) :
    (review check_7aabbf2f887c_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7aabbf2f887c_19 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_7aabbf2f887c_19 e k s h, applicable check_7aabbf2f887c_19 e k s h⟩
example : probes check_7aabbf2f887c_19 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第五十一条（节选）　物业服务人应当建立、保存下列档案和资料：（一）本条例第十四条所列资料；（二）小区共有部分经营管理档案；（三）小区监控系统、电梯、加压设施设备、有限空间等共有部分、共用设施设备档案及其管理、运行、维护、养护记录；（四）防火检查巡查、消控室值班等消防安全管理档案；（五）水箱清洗记录及水箱水质检测报告；（六）住宅装饰装修管理资料；（七）业主名册；（八）小区绿化信息档案；（九）签订的供水、排水、供热、供电、供气、绿化、垃圾清运等书面协议；（十）物业服务活动中形成的与业主利益相关的其他资料。
逐项履行核对
-/
def check_7aabbf2f887c_51 : Rule := ⟨.duty, "物业服务人应当建立、保存下列档案和资料：", ["本条例第十四条所列资料", "小区共有部分经营管理档案", "小区监控系统、电梯、加压设施设备、有限空间等共有部分、共用设施设备档案及其管理、运行、维护、养护记录", "防火检查巡查、消控室值班等消防安全管理档案", "水箱清洗记录及水箱水质检测报告", "住宅装饰装修管理资料", "业主名册", "小区绿化信息档案", "签订的供水、排水、供热、供电、供气、绿化、垃圾清运等书面协议", "物业服务活动中形成的与业主利益相关的其他资料"]⟩
theorem rule_7aabbf2f887c_51 (e : Evidence) (k : Nat) (s : String) (h : check_7aabbf2f887c_51.items[k]? = some s) :
    (review check_7aabbf2f887c_51 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7aabbf2f887c_51 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7aabbf2f887c_51 e k s h, applicable check_7aabbf2f887c_51 e k s h⟩
example : probes check_7aabbf2f887c_51 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第三十四条（节选）　任何单位和个人不得有下列损坏城市绿化及其附属设施等行为：（一）在树木和绿化设施上涂、写、刻、画、缠绕和悬挂重物；（二）在绿地内饲养动物、露营、搭棚；（三）攀折、钉拴树木，采摘花草，践踏地被；（四）以树承重、就树搭建；（五）在绿地内采石取土、开垦种植蔬菜、硬化树穴树池等方式损坏植物；（六）损毁树木支架、栏杆、标识标牌等绿化设施；（七）法律、法规规定的其他损坏绿地、树木、绿化设施的行为。
逐项禁令核对
-/
def check_8abb29f24d27_34 : Rule := ⟨.prohibition, "任何单位和个人不得有下列损坏城市绿化及其附属设施等行为：", ["在树木和绿化设施上涂、写、刻、画、缠绕和悬挂重物", "在绿地内饲养动物、露营、搭棚", "攀折、钉拴树木，采摘花草，践踏地被", "以树承重、就树搭建", "在绿地内采石取土、开垦种植蔬菜、硬化树穴树池等方式损坏植物", "损毁树木支架、栏杆、标识标牌等绿化设施", "法律、法规规定的其他损坏绿地、树木、绿化设施的行为"]⟩
theorem rule_8abb29f24d27_34 (e : Evidence) (k : Nat) (s : String) (h : check_8abb29f24d27_34.items[k]? = some s) :
    (review check_8abb29f24d27_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8abb29f24d27_34 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_8abb29f24d27_34 e k s h, applicable check_8abb29f24d27_34 e k s h⟩
example : probes check_8abb29f24d27_34 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement

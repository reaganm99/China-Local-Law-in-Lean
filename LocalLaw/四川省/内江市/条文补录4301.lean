import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第十二条（节选）　公民应当维护公共场所秩序，遵守下列行为规范：（一）静候服务，依次排队，不得插队、拥挤、抢行；（二）维护学校、医院、文化场馆、政务办事大厅等场所（场馆）秩序，服从管理规定，不得扰乱公共场所秩序；（三）衣着整洁、举止得体、语言文明，不得大声喧哗、争吵谩骂、躺卧公共座椅；（四）规范经营，不得违规占道、堆物、设摊；（五）合理选择时间、场地开展营销宣传、广场舞、露天表演及棋牌娱乐等活动，控制音量，不得噪音扰民；（六）其他应当维护公共场所秩序的行为规范。
逐项履行核对
-/
def check_7f85c67e7fd1_12 : Rule := ⟨.duty, "公民应当维护公共场所秩序，遵守下列行为规范：", ["静候服务，依次排队，不得插队、拥挤、抢行", "维护学校、医院、文化场馆、政务办事大厅等场所（场馆）秩序，服从管理规定，不得扰乱公共场所秩序", "衣着整洁、举止得体、语言文明，不得大声喧哗、争吵谩骂、躺卧公共座椅", "规范经营，不得违规占道、堆物、设摊", "合理选择时间、场地开展营销宣传、广场舞、露天表演及棋牌娱乐等活动，控制音量，不得噪音扰民", "其他应当维护公共场所秩序的行为规范"]⟩
theorem rule_7f85c67e7fd1_12 (e : Evidence) (k : Nat) (s : String) (h : check_7f85c67e7fd1_12.items[k]? = some s) :
    (review check_7f85c67e7fd1_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7f85c67e7fd1_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7f85c67e7fd1_12 e k s h, applicable check_7f85c67e7fd1_12 e k s h⟩
example : probes check_7f85c67e7fd1_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第十三条（节选）　公民应当维护公共交通秩序，遵守下列行为规范：（一）驾驶机动车时有序通行，礼让行人，规范使用灯光，不以手持方式使用移动电子设备，不以改装车辆、瞬间提速等方式制造噪声，不向车外抛掷物品；（二）驾驶非机动车按道行驶，遵照交通信号灯指示通行，不违规载人、载物；（三）文明乘坐公共交通工具，主动排队、购票、让座，不得干扰驾驶员正常驾驶，自觉维护车内环境卫生；（四）自觉走人行横道、过街天桥等过街设施；（五）使用机动车、非机动车，应当停放在划定的停车位内，车头按规定保持同一朝向；（六）使用共享交通工具，应当爱护车辆及设施，有序停放在划定的区域内，不得丢弃毁坏；（七）其他应当维护公共交通秩序的行为规范。
逐项履行核对
-/
def check_7f85c67e7fd1_13 : Rule := ⟨.duty, "公民应当维护公共交通秩序，遵守下列行为规范：", ["驾驶机动车时有序通行，礼让行人，规范使用灯光，不以手持方式使用移动电子设备，不以改装车辆、瞬间提速等方式制造噪声，不向车外抛掷物品", "驾驶非机动车按道行驶，遵照交通信号灯指示通行，不违规载人、载物", "文明乘坐公共交通工具，主动排队、购票、让座，不得干扰驾驶员正常驾驶，自觉维护车内环境卫生", "自觉走人行横道、过街天桥等过街设施", "使用机动车、非机动车，应当停放在划定的停车位内，车头按规定保持同一朝向", "使用共享交通工具，应当爱护车辆及设施，有序停放在划定的区域内，不得丢弃毁坏", "其他应当维护公共交通秩序的行为规范"]⟩
theorem rule_7f85c67e7fd1_13 (e : Evidence) (k : Nat) (s : String) (h : check_7f85c67e7fd1_13.items[k]? = some s) :
    (review check_7f85c67e7fd1_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7f85c67e7fd1_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7f85c67e7fd1_13 e k s h, applicable check_7f85c67e7fd1_13 e k s h⟩
example : probes check_7f85c67e7fd1_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第十五条（节选）　公民应当维护公共设施，遵守下列行为规范：（一）爱护信息栏、护栏、户外媒体、路名牌、路灯杆、座椅等公用设施；（二）保护消防、通信、电力、供水、燃气、充电桩等公共设施；（三）其他应当爱护公共设施的行为规范。
逐项履行核对
-/
def check_7f85c67e7fd1_15 : Rule := ⟨.duty, "公民应当维护公共设施，遵守下列行为规范：", ["爱护信息栏、护栏、户外媒体、路名牌、路灯杆、座椅等公用设施", "保护消防、通信、电力、供水、燃气、充电桩等公共设施", "其他应当爱护公共设施的行为规范"]⟩
theorem rule_7f85c67e7fd1_15 (e : Evidence) (k : Nat) (s : String) (h : check_7f85c67e7fd1_15.items[k]? = some s) :
    (review check_7f85c67e7fd1_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7f85c67e7fd1_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7f85c67e7fd1_15 e k s h, applicable check_7f85c67e7fd1_15 e k s h⟩
example : probes check_7f85c67e7fd1_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

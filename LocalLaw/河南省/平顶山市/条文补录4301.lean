import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第四十条（节选）　任何单位和个人不得有下列行为:（一）破坏公共汽车客运车辆、站点、设施设备；（二）擅自关闭、占用、迁移、拆除、毁坏城市公共汽车客运设施或者挪作他用；（三）擅自遮盖、涂改、污损城市公共汽车客运设施；（四）利用站牌、候车亭等发布广告覆盖站牌标识，妨碍乘客观察进站车辆视线和车辆行驶安全视线；（五）其他妨害城市公共汽车客运设施功能和安全的行为。
逐项禁令核对
-/
def check_010104d99d63_40 : Rule := ⟨.prohibition, "任何单位和个人不得有下列行为:", ["破坏公共汽车客运车辆、站点、设施设备", "擅自关闭、占用、迁移、拆除、毁坏城市公共汽车客运设施或者挪作他用", "擅自遮盖、涂改、污损城市公共汽车客运设施", "利用站牌、候车亭等发布广告覆盖站牌标识，妨碍乘客观察进站车辆视线和车辆行驶安全视线", "其他妨害城市公共汽车客运设施功能和安全的行为"]⟩
theorem rule_010104d99d63_40 (e : Evidence) (k : Nat) (s : String) (h : check_010104d99d63_40.items[k]? = some s) :
    (review check_010104d99d63_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_010104d99d63_40 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_010104d99d63_40 e k s h, applicable check_010104d99d63_40 e k s h⟩
example : probes check_010104d99d63_40 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第十一条（节选）　公民应当维护公共秩序，自觉遵守下列规范：（一）在公共场所穿着得体，言行举止文明，不大声喧哗，不说粗言秽语；（二）等候服务时依次排队，不插队；（三）乘坐电梯时先出后进，上下楼梯靠右侧通行；（四）观看电影、演出、体育比赛等，有序进出，服从管理，文明喝彩助威，不向场内抛掷物品，离开时随身带走垃圾；（五）在公共场所开展广场舞、文艺表演、体育锻炼、商业展销等活动时，合理选择时间、场地、器材，控制音量，不影响他人正常的生活、工作和学习；（六）在公共场所和乘坐公共交通工具时，控制手机及其他电子设备音量；（七）操控无人机等智能设备应当遵守相关规定，不危害公共安全和损害他人的人身、财产等合法权益；（八）遇突发事件，不聚集、围观，服从现场指挥，配合应急处置；（九）其他应当遵守的公共秩序文明行为规范。
逐项履行核对
-/
def check_050614f793e3_11 : Rule := ⟨.duty, "公民应当维护公共秩序，自觉遵守下列规范：", ["在公共场所穿着得体，言行举止文明，不大声喧哗，不说粗言秽语", "等候服务时依次排队，不插队", "乘坐电梯时先出后进，上下楼梯靠右侧通行", "观看电影、演出、体育比赛等，有序进出，服从管理，文明喝彩助威，不向场内抛掷物品，离开时随身带走垃圾", "在公共场所开展广场舞、文艺表演、体育锻炼、商业展销等活动时，合理选择时间、场地、器材，控制音量，不影响他人正常的生活、工作和学习", "在公共场所和乘坐公共交通工具时，控制手机及其他电子设备音量", "操控无人机等智能设备应当遵守相关规定，不危害公共安全和损害他人的人身、财产等合法权益", "遇突发事件，不聚集、围观，服从现场指挥，配合应急处置", "其他应当遵守的公共秩序文明行为规范"]⟩
theorem rule_050614f793e3_11 (e : Evidence) (k : Nat) (s : String) (h : check_050614f793e3_11.items[k]? = some s) :
    (review check_050614f793e3_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_050614f793e3_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_050614f793e3_11 e k s h, applicable check_050614f793e3_11 e k s h⟩
example : probes check_050614f793e3_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第十四条（节选）　公民应当保护生态环境，自觉遵守下列规范：（一）不践踏、攀摘、毁损公共绿地的树木、花草；（二）野外宿营、郊游踏青等户外活动爱护环境，自行清理所产生的垃圾；（三）在指定的地点分类投放垃圾，不随意倾倒、抛撒、堆放垃圾；（四）不破坏野生动物栖息地，不随意进入自然保护区；（五）其他应当遵守的生态环境文明行为规范。
逐项履行核对
-/
def check_050614f793e3_14 : Rule := ⟨.duty, "公民应当保护生态环境，自觉遵守下列规范：", ["不践踏、攀摘、毁损公共绿地的树木、花草", "野外宿营、郊游踏青等户外活动爱护环境，自行清理所产生的垃圾", "在指定的地点分类投放垃圾，不随意倾倒、抛撒、堆放垃圾", "不破坏野生动物栖息地，不随意进入自然保护区", "其他应当遵守的生态环境文明行为规范"]⟩
theorem rule_050614f793e3_14 (e : Evidence) (k : Nat) (s : String) (h : check_050614f793e3_14.items[k]? = some s) :
    (review check_050614f793e3_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_050614f793e3_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_050614f793e3_14 e k s h, applicable check_050614f793e3_14 e k s h⟩
example : probes check_050614f793e3_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第十五条（节选）　公民应当文明旅游，自觉遵守下列规范：（一）尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌；（二）爱护文物古迹、风景名胜、古树名木及其他重要历史文化遗产，爱护景区公共设施，不刻画、涂污、攀爬，不违反规定拍照、摄像、触摸；（三）保护英雄烈士纪念设施，不在设有英雄烈士纪念设施的景区内从事有损纪念英雄烈士环境和氛围的活动；（四）遵守景区景点秩序，服从景区引导和管理，不实施危及他人以及自身人身财产安全的行为；（五）其他应当遵守的文明旅游行为规范。
逐项履行核对
-/
def check_050614f793e3_15 : Rule := ⟨.duty, "公民应当文明旅游，自觉遵守下列规范：", ["尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌", "爱护文物古迹、风景名胜、古树名木及其他重要历史文化遗产，爱护景区公共设施，不刻画、涂污、攀爬，不违反规定拍照、摄像、触摸", "保护英雄烈士纪念设施，不在设有英雄烈士纪念设施的景区内从事有损纪念英雄烈士环境和氛围的活动", "遵守景区景点秩序，服从景区引导和管理，不实施危及他人以及自身人身财产安全的行为", "其他应当遵守的文明旅游行为规范"]⟩
theorem rule_050614f793e3_15 (e : Evidence) (k : Nat) (s : String) (h : check_050614f793e3_15.items[k]? = some s) :
    (review check_050614f793e3_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_050614f793e3_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_050614f793e3_15 e k s h, applicable check_050614f793e3_15 e k s h⟩
example : probes check_050614f793e3_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第十八条（节选）　公民应当参与文明社区建设，自觉遵守下列规范：（一）不占用公共空间，不损坏公共设施，不在公共区域堆放杂物，不在公共场所晾晒、悬挂、摆放有碍观瞻或者可能危及他人安全的物品，不私搭乱建；（二）不从建筑物中抛掷物品，采取有效措施避免建筑物、构筑物或者其他设施的附属物、悬挂物、搁置物掉落；（三）在室内进行装修装饰作业或者进行娱乐、健身等活动时，应当采取有效措施，避免干扰他人正常生活；（四）不在住宅建筑疏散通道、安全出口、楼梯间、门洞口、楼层楼道、电梯前室等公共区域停放电动车或者为其充电；（五）不违反规定饲养畜禽、宠物，携犬出户采取束犬链（绳）等安全措施，不得妨碍他人生活，即时清除犬只粪便；（六）不在居民区、城区街道搭建灵棚、焚纸烧香，不沿街摆设花圈，不在午休、夜晚时段吹奏、播放哀乐；（七）其他应当遵守的文明社区行为规范。
逐项履行核对
-/
def check_050614f793e3_18 : Rule := ⟨.duty, "公民应当参与文明社区建设，自觉遵守下列规范：", ["不占用公共空间，不损坏公共设施，不在公共区域堆放杂物，不在公共场所晾晒、悬挂、摆放有碍观瞻或者可能危及他人安全的物品，不私搭乱建", "不从建筑物中抛掷物品，采取有效措施避免建筑物、构筑物或者其他设施的附属物、悬挂物、搁置物掉落", "在室内进行装修装饰作业或者进行娱乐、健身等活动时，应当采取有效措施，避免干扰他人正常生活", "不在住宅建筑疏散通道、安全出口、楼梯间、门洞口、楼层楼道、电梯前室等公共区域停放电动车或者为其充电", "不违反规定饲养畜禽、宠物，携犬出户采取束犬链（绳）等安全措施，不得妨碍他人生活，即时清除犬只粪便", "不在居民区、城区街道搭建灵棚、焚纸烧香，不沿街摆设花圈，不在午休、夜晚时段吹奏、播放哀乐", "其他应当遵守的文明社区行为规范"]⟩
theorem rule_050614f793e3_18 (e : Evidence) (k : Nat) (s : String) (h : check_050614f793e3_18.items[k]? = some s) :
    (review check_050614f793e3_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_050614f793e3_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_050614f793e3_18 e k s h, applicable check_050614f793e3_18 e k s h⟩
example : probes check_050614f793e3_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第二十条（节选）　公民应当注重家庭美德培养，自觉遵守下列规范：（一）尊敬长辈，履行赡养义务，关心照料和看望问候老年人；（二）夫妻和睦，平等相待，勤俭持家，培育和传承良好家风；（三）关爱未成年人健康成长，教育和约束未成年人遵守文明行为规范，培育文明行为习惯；（四）家庭成员之间友善关爱，相互扶助；（五）其他应当遵守的家庭文明行为规范。
逐项履行核对
-/
def check_050614f793e3_20 : Rule := ⟨.duty, "公民应当注重家庭美德培养，自觉遵守下列规范：", ["尊敬长辈，履行赡养义务，关心照料和看望问候老年人", "夫妻和睦，平等相待，勤俭持家，培育和传承良好家风", "关爱未成年人健康成长，教育和约束未成年人遵守文明行为规范，培育文明行为习惯", "家庭成员之间友善关爱，相互扶助", "其他应当遵守的家庭文明行为规范"]⟩
theorem rule_050614f793e3_20 (e : Evidence) (k : Nat) (s : String) (h : check_050614f793e3_20.items[k]? = some s) :
    (review check_050614f793e3_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_050614f793e3_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_050614f793e3_20 e k s h, applicable check_050614f793e3_20 e k s h⟩
example : probes check_050614f793e3_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

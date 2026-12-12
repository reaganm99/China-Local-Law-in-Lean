import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第九条（节选）　公民应当维护公共场所秩序，遵守下列行为规范：（一）着装整洁得体，言行举止文明；（二）等候服务、使用公共设施时依次排队；（三）上下楼梯靠右侧行走，乘坐电梯先出后进，使用自动扶梯依次有序；（四）观看电影、演出、展览、比赛等活动时，服从现场管理，遵守观赏礼仪；（五）在公共场所不大声喧哗、不打闹，控制手机和其他电子设备音量；（六）开展健身、娱乐、商业促销等活动时，遵守环境噪声管理有关规定，合理使用场地和设施设备，控制时间和音量；（七）爱护公共座椅、公交站牌、充电桩、路灯、消防栓、宣传栏、健身器材等公共设施；（八）其他公共场所秩序方面的行为规范。
逐项履行核对
-/
def check_f8042fac423a_9 : Rule := ⟨.duty, "公民应当维护公共场所秩序，遵守下列行为规范：", ["着装整洁得体，言行举止文明", "等候服务、使用公共设施时依次排队", "上下楼梯靠右侧行走，乘坐电梯先出后进，使用自动扶梯依次有序", "观看电影、演出、展览、比赛等活动时，服从现场管理，遵守观赏礼仪", "在公共场所不大声喧哗、不打闹，控制手机和其他电子设备音量", "开展健身、娱乐、商业促销等活动时，遵守环境噪声管理有关规定，合理使用场地和设施设备，控制时间和音量", "爱护公共座椅、公交站牌、充电桩、路灯、消防栓、宣传栏、健身器材等公共设施", "其他公共场所秩序方面的行为规范"]⟩
theorem rule_f8042fac423a_9 (e : Evidence) (k : Nat) (s : String) (h : check_f8042fac423a_9.items[k]? = some s) :
    (review check_f8042fac423a_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f8042fac423a_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f8042fac423a_9 e k s h, applicable check_f8042fac423a_9 e k s h⟩
example : probes check_f8042fac423a_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第十一条（节选）　公民应当参与文明社区建设，遵守下列行为规范：（一）不侵占通道和绿地等公共空间，不乱悬挂、晾晒、堆放物品，不私搭乱建；（二）不从建筑物内向外抛掷物品，防止建筑物或者其他设施的附属物、悬挂物、搁置物掉落；（三）不在建筑物的公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电；（四）文明饲养宠物，不遗弃宠物，不饲养烈性犬、大型犬，携带犬只出户使用束犬绳（链）牵引，即时清除犬只粪便，不携带除导盲犬、辅助犬之外的犬只进入人员密集场所；（五）进行装修装饰作业或者居家娱乐、聚会聚餐、体育锻炼等活动时，遵守作业、作息时间和环境噪声管理有关规定；（六）其他文明社区建设方面的行为规范。
逐项履行核对
-/
def check_f8042fac423a_11 : Rule := ⟨.duty, "公民应当参与文明社区建设，遵守下列行为规范：", ["不侵占通道和绿地等公共空间，不乱悬挂、晾晒、堆放物品，不私搭乱建", "不从建筑物内向外抛掷物品，防止建筑物或者其他设施的附属物、悬挂物、搁置物掉落", "不在建筑物的公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电", "文明饲养宠物，不遗弃宠物，不饲养烈性犬、大型犬，携带犬只出户使用束犬绳（链）牵引，即时清除犬只粪便，不携带除导盲犬、辅助犬之外的犬只进入人员密集场所", "进行装修装饰作业或者居家娱乐、聚会聚餐、体育锻炼等活动时，遵守作业、作息时间和环境噪声管理有关规定", "其他文明社区建设方面的行为规范"]⟩
theorem rule_f8042fac423a_11 (e : Evidence) (k : Nat) (s : String) (h : check_f8042fac423a_11.items[k]? = some s) :
    (review check_f8042fac423a_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f8042fac423a_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f8042fac423a_11 e k s h, applicable check_f8042fac423a_11 e k s h⟩
example : probes check_f8042fac423a_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第十二条（节选）　公民应当参与文明乡村建设，遵守下列行为规范：（一）爱护村容村貌，保持房前屋后环境整洁；（二）圈养家禽家畜，保持圈舍卫生；（三）不在公路上打场晒粮、堆放物料，不露天焚烧秸秆；（四）不参与封建迷信、非法宗教活动；（五）其他文明乡村建设方面的行为规范。
逐项履行核对
-/
def check_f8042fac423a_12 : Rule := ⟨.duty, "公民应当参与文明乡村建设，遵守下列行为规范：", ["爱护村容村貌，保持房前屋后环境整洁", "圈养家禽家畜，保持圈舍卫生", "不在公路上打场晒粮、堆放物料，不露天焚烧秸秆", "不参与封建迷信、非法宗教活动", "其他文明乡村建设方面的行为规范"]⟩
theorem rule_f8042fac423a_12 (e : Evidence) (k : Nat) (s : String) (h : check_f8042fac423a_12.items[k]? = some s) :
    (review check_f8042fac423a_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f8042fac423a_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f8042fac423a_12 e k s h, applicable check_f8042fac423a_12 e k s h⟩
example : probes check_f8042fac423a_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第十三条（节选）　公民应当参与文明家庭建设，遵守下列行为规范：（一）家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务；（二）尊敬长辈，关心照料老年人，给予老年人精神慰藉；（三）夫妻和睦，勤俭持家，培育和传承良好家风；（四）关爱未成年人健康成长，教育和引导未成年人遵守文明行为规范、养成文明行为习惯；（五）其他文明家庭建设方面的行为规范。
逐项履行核对
-/
def check_f8042fac423a_13 : Rule := ⟨.duty, "公民应当参与文明家庭建设，遵守下列行为规范：", ["家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务", "尊敬长辈，关心照料老年人，给予老年人精神慰藉", "夫妻和睦，勤俭持家，培育和传承良好家风", "关爱未成年人健康成长，教育和引导未成年人遵守文明行为规范、养成文明行为习惯", "其他文明家庭建设方面的行为规范"]⟩
theorem rule_f8042fac423a_13 (e : Evidence) (k : Nat) (s : String) (h : check_f8042fac423a_13.items[k]? = some s) :
    (review check_f8042fac423a_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f8042fac423a_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f8042fac423a_13 e k s h, applicable check_f8042fac423a_13 e k s h⟩
example : probes check_f8042fac423a_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第十四条（节选）　公民应当文明出行，遵守下列行为规范：（一）按照交通信号灯、交通标志、交通标线和交通警察的指挥通行；（二）驾驶机动车通过没有交通信号灯的交叉路口或者行经人行横道、积水路段时减速慢行，遵守让行有关规定；（三）驾驶机动车遇到正在执行紧急任务的警车、消防车、救护车、工程救险车时主动让行，不违法占用应急车道；（四）驾驶机动车按照规定鸣喇叭、使用灯光，不拨打、接听手持电话，不观看视频，不随意变道、穿插和加塞，不向车窗外抛掷物品；（五）驾驶非机动车在非机动车道内或者道路两侧行驶，不逆向行驶，不乱穿道路；（六）驾驶和乘坐摩托车、电动自行车佩戴安全头盔；（七）行人通过路口或者横过道路时走人行横道或者过街设施，不跨越道路隔离设施，不浏览手机等电子设备；（八）乘坐公共交通工具先下后上，主动为老、弱、病、残、孕等有需要的乘客让座，不抢占、霸占座位，不妨碍驾驶人安全驾驶；（九）在规定地点停放车辆，不占用盲道、消防车通道，不妨碍其他车辆和行人通行；（十）其他文明出行方面的行为规范。
逐项履行核对
-/
def check_f8042fac423a_14 : Rule := ⟨.duty, "公民应当文明出行，遵守下列行为规范：", ["按照交通信号灯、交通标志、交通标线和交通警察的指挥通行", "驾驶机动车通过没有交通信号灯的交叉路口或者行经人行横道、积水路段时减速慢行，遵守让行有关规定", "驾驶机动车遇到正在执行紧急任务的警车、消防车、救护车、工程救险车时主动让行，不违法占用应急车道", "驾驶机动车按照规定鸣喇叭、使用灯光，不拨打、接听手持电话，不观看视频，不随意变道、穿插和加塞，不向车窗外抛掷物品", "驾驶非机动车在非机动车道内或者道路两侧行驶，不逆向行驶，不乱穿道路", "驾驶和乘坐摩托车、电动自行车佩戴安全头盔", "行人通过路口或者横过道路时走人行横道或者过街设施，不跨越道路隔离设施，不浏览手机等电子设备", "乘坐公共交通工具先下后上，主动为老、弱、病、残、孕等有需要的乘客让座，不抢占、霸占座位，不妨碍驾驶人安全驾驶", "在规定地点停放车辆，不占用盲道、消防车通道，不妨碍其他车辆和行人通行", "其他文明出行方面的行为规范"]⟩
theorem rule_f8042fac423a_14 (e : Evidence) (k : Nat) (s : String) (h : check_f8042fac423a_14.items[k]? = some s) :
    (review check_f8042fac423a_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f8042fac423a_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f8042fac423a_14 e k s h, applicable check_f8042fac423a_14 e k s h⟩
example : probes check_f8042fac423a_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第十五条（节选）　公民应当文明旅游，遵守下列行为规范：（一）维护景区秩序，服从景区工作人员的引导和管理，不实施危及自身、他人安全的行为；（二）爱护景区景物，不以刻划、涂污或者其他方式损坏文物古迹、旅游设施；（三）爱护英雄烈士、历史文化名人纪念设施，不实施有损纪念英雄烈士、历史文化名人氛围和环境的行为；（四）尊重旅游地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌；（五）其他文明旅游方面的行为规范。
逐项履行核对
-/
def check_f8042fac423a_15 : Rule := ⟨.duty, "公民应当文明旅游，遵守下列行为规范：", ["维护景区秩序，服从景区工作人员的引导和管理，不实施危及自身、他人安全的行为", "爱护景区景物，不以刻划、涂污或者其他方式损坏文物古迹、旅游设施", "爱护英雄烈士、历史文化名人纪念设施，不实施有损纪念英雄烈士、历史文化名人氛围和环境的行为", "尊重旅游地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌", "其他文明旅游方面的行为规范"]⟩
theorem rule_f8042fac423a_15 (e : Evidence) (k : Nat) (s : String) (h : check_f8042fac423a_15.items[k]? = some s) :
    (review check_f8042fac423a_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f8042fac423a_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f8042fac423a_15 e k s h, applicable check_f8042fac423a_15 e k s h⟩
example : probes check_f8042fac423a_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第十七条（节选）　公民应当文明使用网络，遵守下列行为规范：（一）文明互动，理性表达，不实施谩骂、侮辱、诽谤、恐吓等网络暴力行为；（二）不编造、发布和传播虚假信息以及具有迷信、赌博、色情、暴力等内容的不良信息；（三）不编造、发布和传播侵害他人名誉、隐私、知识产权和其他合法权益的信息；（四）其他文明使用网络方面的行为规范。
逐项履行核对
-/
def check_f8042fac423a_17 : Rule := ⟨.duty, "公民应当文明使用网络，遵守下列行为规范：", ["文明互动，理性表达，不实施谩骂、侮辱、诽谤、恐吓等网络暴力行为", "不编造、发布和传播虚假信息以及具有迷信、赌博、色情、暴力等内容的不良信息", "不编造、发布和传播侵害他人名誉、隐私、知识产权和其他合法权益的信息", "其他文明使用网络方面的行为规范"]⟩
theorem rule_f8042fac423a_17 (e : Evidence) (k : Nat) (s : String) (h : check_f8042fac423a_17.items[k]? = some s) :
    (review check_f8042fac423a_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f8042fac423a_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f8042fac423a_17 e k s h, applicable check_f8042fac423a_17 e k s h⟩
example : probes check_f8042fac423a_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第十五条（节选）　公民应当维护公共秩序，遵守下列文明行为规范：（一）在公共场所着装整洁得体，不袒胸露背；（二）言行举止文明，不喧哗，不说脏话；（三）购买商品或者等候服务时自觉排队；（四）乘坐电梯先下后上，上下楼梯靠右侧通行；（五）参加集会和观看演出、赛事、展览等活动，遵守秩序，服从管理，保持现场整洁；（六）开展露天文体娱乐活动时，合理选择场地和时间，控制噪声，不影响他人工作和生活；（七）在经营活动中，不使用高音喇叭或者采取其他发出高噪声的方法招揽顾客；（八）其他维护公共秩序的文明行为规范。
逐项履行核对
-/
def check_b6d9d8eb846f_15 : Rule := ⟨.duty, "公民应当维护公共秩序，遵守下列文明行为规范：", ["在公共场所着装整洁得体，不袒胸露背", "言行举止文明，不喧哗，不说脏话", "购买商品或者等候服务时自觉排队", "乘坐电梯先下后上，上下楼梯靠右侧通行", "参加集会和观看演出、赛事、展览等活动，遵守秩序，服从管理，保持现场整洁", "开展露天文体娱乐活动时，合理选择场地和时间，控制噪声，不影响他人工作和生活", "在经营活动中，不使用高音喇叭或者采取其他发出高噪声的方法招揽顾客", "其他维护公共秩序的文明行为规范"]⟩
theorem rule_b6d9d8eb846f_15 (e : Evidence) (k : Nat) (s : String) (h : check_b6d9d8eb846f_15.items[k]? = some s) :
    (review check_b6d9d8eb846f_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b6d9d8eb846f_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b6d9d8eb846f_15 e k s h, applicable check_b6d9d8eb846f_15 e k s h⟩
example : probes check_b6d9d8eb846f_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第十七条（节选）　公民应当维护交通安全秩序，遵守下列文明行为规范：（一）行人应当在人行道内行走，没有人行道的靠道路右侧行走，通过路口或者横过道路应当走人行横道，有交通信号指示的按照信号指示通行，不随意横穿道路、翻越交通护栏，遇车辆礼让时要迅速安全通过；（二）乘坐公共交通工具时，遵守乘车秩序，不影响驾驶人安全驾驶，礼让老、弱、病、残、孕以及携带婴幼儿的乘客；（三）驾驶机动车不强行变道加塞，行经人行横道时礼让行人，通过积水路段时减速慢行，按照规定使用灯光和喇叭；（四）驾驶非机动车不逆向行驶，不抢道行驶，不超速行驶，不进入人行道行驶，行经人行横道时礼让行人；（五）驾驶机动车、非机动车，应当让行执行紧急任务的军车、警车、消防车、救护车、工程救险车；（六）机动车、非机动车应当按照停车标识或者在非禁停地点有序停放，不在人行道、消防通道或者其他妨碍车辆和行人通行的地点任意停放；（七）公交车辆和出租车辆上下客应当规范有序停靠，不妨碍其他车辆通行；（八）爱护和规范使用共享自行车，在规定区域有序停放；（九）其他维护交通安全秩序的文明行为规范。
逐项履行核对
-/
def check_b6d9d8eb846f_17 : Rule := ⟨.duty, "公民应当维护交通安全秩序，遵守下列文明行为规范：", ["行人应当在人行道内行走，没有人行道的靠道路右侧行走，通过路口或者横过道路应当走人行横道，有交通信号指示的按照信号指示通行，不随意横穿道路、翻越交通护栏，遇车辆礼让时要迅速安全通过", "乘坐公共交通工具时，遵守乘车秩序，不影响驾驶人安全驾驶，礼让老、弱、病、残、孕以及携带婴幼儿的乘客", "驾驶机动车不强行变道加塞，行经人行横道时礼让行人，通过积水路段时减速慢行，按照规定使用灯光和喇叭", "驾驶非机动车不逆向行驶，不抢道行驶，不超速行驶，不进入人行道行驶，行经人行横道时礼让行人", "驾驶机动车、非机动车，应当让行执行紧急任务的军车、警车、消防车、救护车、工程救险车", "机动车、非机动车应当按照停车标识或者在非禁停地点有序停放，不在人行道、消防通道或者其他妨碍车辆和行人通行的地点任意停放", "公交车辆和出租车辆上下客应当规范有序停靠，不妨碍其他车辆通行", "爱护和规范使用共享自行车，在规定区域有序停放", "其他维护交通安全秩序的文明行为规范"]⟩
theorem rule_b6d9d8eb846f_17 (e : Evidence) (k : Nat) (s : String) (h : check_b6d9d8eb846f_17.items[k]? = some s) :
    (review check_b6d9d8eb846f_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b6d9d8eb846f_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b6d9d8eb846f_17 e k s h, applicable check_b6d9d8eb846f_17 e k s h⟩
example : probes check_b6d9d8eb846f_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第十八条（节选）　公民应当维护社区文明，遵守下列文明行为规范：（一）家庭娱乐、装修装饰、使用乐器、体育锻炼等活动，合理安排时间，控制噪声，不影响邻里生活；（二）不占用公共绿地和楼道等公共区域堆放物品、饲养家禽家畜、种植果蔬；（三）不在建筑物外墙、楼道、电梯等公共区域乱喷涂、乱刻画、乱张贴；（四）不从建筑物内向外抛掷物品；（五）不在建筑物楼道、楼梯间、安全出口等公共区域为电动车充电；（六）其他维护社区文明的行为规范。
逐项履行核对
-/
def check_b6d9d8eb846f_18 : Rule := ⟨.duty, "公民应当维护社区文明，遵守下列文明行为规范：", ["家庭娱乐、装修装饰、使用乐器、体育锻炼等活动，合理安排时间，控制噪声，不影响邻里生活", "不占用公共绿地和楼道等公共区域堆放物品、饲养家禽家畜、种植果蔬", "不在建筑物外墙、楼道、电梯等公共区域乱喷涂、乱刻画、乱张贴", "不从建筑物内向外抛掷物品", "不在建筑物楼道、楼梯间、安全出口等公共区域为电动车充电", "其他维护社区文明的行为规范"]⟩
theorem rule_b6d9d8eb846f_18 (e : Evidence) (k : Nat) (s : String) (h : check_b6d9d8eb846f_18.items[k]? = some s) :
    (review check_b6d9d8eb846f_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b6d9d8eb846f_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b6d9d8eb846f_18 e k s h, applicable check_b6d9d8eb846f_18 e k s h⟩
example : probes check_b6d9d8eb846f_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第十七条（节选）　网格员在网格化管理服务工作中不得有下列行为:（一）泄露国家秘密、商业秘密或者个人隐私；（二）利用工作之便为自己或者他人谋取私利；（三）在工作中弄虚作假、推诿拖延；（四）态度蛮横、行为粗暴或者故意刁难管理服务对象；（五）其他违纪违法行为。
逐项禁令核对
-/
def check_0b076f2f1946_17 : Rule := ⟨.prohibition, "网格员在网格化管理服务工作中不得有下列行为:", ["泄露国家秘密、商业秘密或者个人隐私", "利用工作之便为自己或者他人谋取私利", "在工作中弄虚作假、推诿拖延", "态度蛮横、行为粗暴或者故意刁难管理服务对象", "其他违纪违法行为"]⟩
theorem rule_0b076f2f1946_17 (e : Evidence) (k : Nat) (s : String) (h : check_0b076f2f1946_17.items[k]? = some s) :
    (review check_0b076f2f1946_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0b076f2f1946_17 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0b076f2f1946_17 e k s h, applicable check_0b076f2f1946_17 e k s h⟩
example : probes check_0b076f2f1946_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement

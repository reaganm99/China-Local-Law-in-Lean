import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十条（节选）　公民应当维护公共场所秩序，遵守下列行为规范：（一）在公共场所着装得体、语言规范、举止文明，不赤膊光膀，不大声喧哗，不使用低俗语言，不争吵谩骂；（二）等候服务依次排队，有序礼让，自觉遵守经营管理者设置的文明引导标识；（三）乘坐厢式电梯时先出后进，乘坐扶手电梯时依次有序站立，上下楼梯靠右通行，不拥挤推搡；（四）爱护公共设施，不侵占、损毁或者以不恰当方式使用公共设施；（五）合理有序使用公共座椅，不抢占、霸占公共座位；（六）开展娱乐、健身、商业宣传等活动时，合理使用场地和设施设备，在公共场所和公共交通工具内控制手机及其他电子设备音量，不影响他人正常工作和生活；（七）遵守观赏礼仪，在参观展览会、博览会和观看电影、演出、比赛等时，有序进出场地，服从现场管理，教育、引导随行未成年人遵守观赏礼仪；（八）遇紧急突发事件，听从现场指挥，配合应急处置，不盲目聚集、围观、起哄；（九）其他维护公共场所秩序的行为规范。
逐项履行核对
-/
def check_f5323bec3bc2_10 : Rule := ⟨.duty, "公民应当维护公共场所秩序，遵守下列行为规范：", ["在公共场所着装得体、语言规范、举止文明，不赤膊光膀，不大声喧哗，不使用低俗语言，不争吵谩骂", "等候服务依次排队，有序礼让，自觉遵守经营管理者设置的文明引导标识", "乘坐厢式电梯时先出后进，乘坐扶手电梯时依次有序站立，上下楼梯靠右通行，不拥挤推搡", "爱护公共设施，不侵占、损毁或者以不恰当方式使用公共设施", "合理有序使用公共座椅，不抢占、霸占公共座位", "开展娱乐、健身、商业宣传等活动时，合理使用场地和设施设备，在公共场所和公共交通工具内控制手机及其他电子设备音量，不影响他人正常工作和生活", "遵守观赏礼仪，在参观展览会、博览会和观看电影、演出、比赛等时，有序进出场地，服从现场管理，教育、引导随行未成年人遵守观赏礼仪", "遇紧急突发事件，听从现场指挥，配合应急处置，不盲目聚集、围观、起哄", "其他维护公共场所秩序的行为规范"]⟩
theorem rule_f5323bec3bc2_10 (e : Evidence) (k : Nat) (s : String) (h : check_f5323bec3bc2_10.items[k]? = some s) :
    (review check_f5323bec3bc2_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5323bec3bc2_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f5323bec3bc2_10 e k s h, applicable check_f5323bec3bc2_10 e k s h⟩
example : probes check_f5323bec3bc2_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十三条（节选）　公民应当履行社区文明建设责任，遵守下列行为规范：（一）遵守居民公约、社区管理规约，配合社区工作者、物业服务企业依法依规开展服务和管理工作；（二）邻里之间和睦相处，依法、友善处理矛盾纠纷；（三）不从建筑物、构筑物内向外抛掷物品，不在室外悬挂、摆放危害公共安全的物品，主动防止建筑物、构筑物的附属物、悬挂物、搁置物掉落；（四）不违法搭建、使用建筑物、构筑物，不侵占通道和绿地等公共空间；（五）不损坏消防等公用设施设备，不私拉乱接水、电、气、通讯等线路；（六）遵守电动车停放、充电管理规定，不私自布设电动车充电装置，不在建筑物内的共用通道、电梯间、楼梯间、安全出口处等公共区域停放电动车或者为其充电；（七）进行装修装饰、聚会聚餐等活动，合理选择时间、控制音量，不制造噪声干扰他人；（八）文明饲养宠物，做好安全防护及防噪措施，不干扰他人正常生活，不虐待、遗弃宠物；（九）携犬出户拴系犬链（绳），为烈性犬、大型犬佩戴嘴套，及时清理犬只排泄物；（十）其他履行社区文明建设责任的行为规范。
逐项履行核对
-/
def check_f5323bec3bc2_13 : Rule := ⟨.duty, "公民应当履行社区文明建设责任，遵守下列行为规范：", ["遵守居民公约、社区管理规约，配合社区工作者、物业服务企业依法依规开展服务和管理工作", "邻里之间和睦相处，依法、友善处理矛盾纠纷", "不从建筑物、构筑物内向外抛掷物品，不在室外悬挂、摆放危害公共安全的物品，主动防止建筑物、构筑物的附属物、悬挂物、搁置物掉落", "不违法搭建、使用建筑物、构筑物，不侵占通道和绿地等公共空间", "不损坏消防等公用设施设备，不私拉乱接水、电、气、通讯等线路", "遵守电动车停放、充电管理规定，不私自布设电动车充电装置，不在建筑物内的共用通道、电梯间、楼梯间、安全出口处等公共区域停放电动车或者为其充电", "进行装修装饰、聚会聚餐等活动，合理选择时间、控制音量，不制造噪声干扰他人", "文明饲养宠物，做好安全防护及防噪措施，不干扰他人正常生活，不虐待、遗弃宠物", "携犬出户拴系犬链（绳），为烈性犬、大型犬佩戴嘴套，及时清理犬只排泄物", "其他履行社区文明建设责任的行为规范"]⟩
theorem rule_f5323bec3bc2_13 (e : Evidence) (k : Nat) (s : String) (h : check_f5323bec3bc2_13.items[k]? = some s) :
    (review check_f5323bec3bc2_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5323bec3bc2_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f5323bec3bc2_13 e k s h, applicable check_f5323bec3bc2_13 e k s h⟩
example : probes check_f5323bec3bc2_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十四条（节选）　公民应当履行乡村文明建设责任，遵守下列行为规范：（一）遵守村规民约，邻里和谐互助，共建平安乡村；（二）不违规建造、改造房屋；（三）保持房前屋后整洁卫生，不随意堆放土石、柴草等物品；（四）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；（五）不在公路上晒粮、堆放物料影响通行；（六）其他履行乡村文明建设责任的行为规范。
逐项履行核对
-/
def check_f5323bec3bc2_14 : Rule := ⟨.duty, "公民应当履行乡村文明建设责任，遵守下列行为规范：", ["遵守村规民约，邻里和谐互助，共建平安乡村", "不违规建造、改造房屋", "保持房前屋后整洁卫生，不随意堆放土石、柴草等物品", "圈养家禽家畜，保持圈舍卫生，不影响周边生活环境", "不在公路上晒粮、堆放物料影响通行", "其他履行乡村文明建设责任的行为规范"]⟩
theorem rule_f5323bec3bc2_14 (e : Evidence) (k : Nat) (s : String) (h : check_f5323bec3bc2_14.items[k]? = some s) :
    (review check_f5323bec3bc2_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5323bec3bc2_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f5323bec3bc2_14 e k s h, applicable check_f5323bec3bc2_14 e k s h⟩
example : probes check_f5323bec3bc2_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十五条（节选）　公民应当履行家庭文明建设责任，遵守下列行为规范：（一）家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务，不实施家庭暴力，不虐待、遗弃家庭成员，维护平等、和睦、文明的婚姻家庭关系；（二）孝敬长辈，关心照料和经常看望问候老人，给予老人精神慰藉；（三）夫妻和睦，互相忠实、尊重、关爱；（四）关爱未成年人健康成长，教育和引导未成年人遵守法律法规和养成文明行为习惯；（五）抵制色情、赌博、涉毒、封建迷信和其他低俗活动；（六）其他履行家庭文明建设责任的行为规范。
逐项履行核对
-/
def check_f5323bec3bc2_15 : Rule := ⟨.duty, "公民应当履行家庭文明建设责任，遵守下列行为规范：", ["家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务，不实施家庭暴力，不虐待、遗弃家庭成员，维护平等、和睦、文明的婚姻家庭关系", "孝敬长辈，关心照料和经常看望问候老人，给予老人精神慰藉", "夫妻和睦，互相忠实、尊重、关爱", "关爱未成年人健康成长，教育和引导未成年人遵守法律法规和养成文明行为习惯", "抵制色情、赌博、涉毒、封建迷信和其他低俗活动", "其他履行家庭文明建设责任的行为规范"]⟩
theorem rule_f5323bec3bc2_15 (e : Evidence) (k : Nat) (s : String) (h : check_f5323bec3bc2_15.items[k]? = some s) :
    (review check_f5323bec3bc2_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5323bec3bc2_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f5323bec3bc2_15 e k s h, applicable check_f5323bec3bc2_15 e k s h⟩
example : probes check_f5323bec3bc2_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十六条（节选）　公民应当履行诚信社会建设责任，遵守下列行为规范：（一）信守承诺，自觉履行法定和约定义务；（二）诚信经营，不虚假宣传，不制假售假；（三）自觉履行生效法律文书；（四）其他履行诚信社会建设责任的行为规范。
逐项履行核对
-/
def check_f5323bec3bc2_16 : Rule := ⟨.duty, "公民应当履行诚信社会建设责任，遵守下列行为规范：", ["信守承诺，自觉履行法定和约定义务", "诚信经营，不虚假宣传，不制假售假", "自觉履行生效法律文书", "其他履行诚信社会建设责任的行为规范"]⟩
theorem rule_f5323bec3bc2_16 (e : Evidence) (k : Nat) (s : String) (h : check_f5323bec3bc2_16.items[k]? = some s) :
    (review check_f5323bec3bc2_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5323bec3bc2_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f5323bec3bc2_16 e k s h, applicable check_f5323bec3bc2_16 e k s h⟩
example : probes check_f5323bec3bc2_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十七条（节选）　公民应当文明出行，遵守下列行为规范：（一）行人通过路口或者横过道路，走人行横道或者过街设施，不闯红灯，不跨越隔离设施，不浏览手持电子设备，快速通过、不停留不嬉闹；（二）驾驶车辆主动避让执行任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆，经过人行横道时礼让行人；（三）规范使用灯光、喇叭，低速通过积水路段，避免妨碍他人，不加塞抢道，不向车外抛撒物品；（四）规范有序停放车辆，不占用应急通道、人行道、盲道等禁止停车区域和残障车位；（五）乘坐公共交通工具有序上下，主动给需要关爱的老、弱、病、残、孕和携婴幼儿的乘客让座，不抢占爱心座椅，不脱鞋晾脚，不食用有明显异味的食品，不妨碍驾驶人安全驾驶；（六）按照规定在机动车辆后排规范安装和使用儿童安全座椅；（七）规范使用共享交通工具，不随意弃置或者故意损坏；（八）其他文明出行的行为规范。
逐项履行核对
-/
def check_f5323bec3bc2_17 : Rule := ⟨.duty, "公民应当文明出行，遵守下列行为规范：", ["行人通过路口或者横过道路，走人行横道或者过街设施，不闯红灯，不跨越隔离设施，不浏览手持电子设备，快速通过、不停留不嬉闹", "驾驶车辆主动避让执行任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆，经过人行横道时礼让行人", "规范使用灯光、喇叭，低速通过积水路段，避免妨碍他人，不加塞抢道，不向车外抛撒物品", "规范有序停放车辆，不占用应急通道、人行道、盲道等禁止停车区域和残障车位", "乘坐公共交通工具有序上下，主动给需要关爱的老、弱、病、残、孕和携婴幼儿的乘客让座，不抢占爱心座椅，不脱鞋晾脚，不食用有明显异味的食品，不妨碍驾驶人安全驾驶", "按照规定在机动车辆后排规范安装和使用儿童安全座椅", "规范使用共享交通工具，不随意弃置或者故意损坏", "其他文明出行的行为规范"]⟩
theorem rule_f5323bec3bc2_17 (e : Evidence) (k : Nat) (s : String) (h : check_f5323bec3bc2_17.items[k]? = some s) :
    (review check_f5323bec3bc2_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5323bec3bc2_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f5323bec3bc2_17 e k s h, applicable check_f5323bec3bc2_17 e k s h⟩
example : probes check_f5323bec3bc2_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第十八条（节选）　公民应当文明旅游，遵守下列行为规范：（一）尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌；（二）遵守景区景点秩序，服从景区、景点工作人员的引导和管理；（三）爱护景区景点公共设施、花草树木，不破坏、污损文物古迹、风景名胜、旅游设施，维护景区景点环境；（四）爱护英雄烈士、历史文化名人纪念设施，不实施有损纪念英雄烈士、历史文化名人氛围和环境的行为；（五）其他文明旅游的行为规范。
逐项履行核对
-/
def check_f5323bec3bc2_18 : Rule := ⟨.duty, "公民应当文明旅游，遵守下列行为规范：", ["尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌", "遵守景区景点秩序，服从景区、景点工作人员的引导和管理", "爱护景区景点公共设施、花草树木，不破坏、污损文物古迹、风景名胜、旅游设施，维护景区景点环境", "爱护英雄烈士、历史文化名人纪念设施，不实施有损纪念英雄烈士、历史文化名人氛围和环境的行为", "其他文明旅游的行为规范"]⟩
theorem rule_f5323bec3bc2_18 (e : Evidence) (k : Nat) (s : String) (h : check_f5323bec3bc2_18.items[k]? = some s) :
    (review check_f5323bec3bc2_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5323bec3bc2_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f5323bec3bc2_18 e k s h, applicable check_f5323bec3bc2_18 e k s h⟩
example : probes check_f5323bec3bc2_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第二十条（节选）　公民应当文明上网，遵守下列行为规范：（一）传播先进文化，不编造、发布和传播虚假、恐怖、暴力、淫秽、低俗等不良信息；（二）尊重知识产权，不剽窃他人作品；（三）尊重他人隐私，不窥探、传播他人私密信息；（四）文明互动、理性表达，不实施谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为；（五）其他文明上网的行为规范。
逐项履行核对
-/
def check_f5323bec3bc2_20 : Rule := ⟨.duty, "公民应当文明上网，遵守下列行为规范：", ["传播先进文化，不编造、发布和传播虚假、恐怖、暴力、淫秽、低俗等不良信息", "尊重知识产权，不剽窃他人作品", "尊重他人隐私，不窥探、传播他人私密信息", "文明互动、理性表达，不实施谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为", "其他文明上网的行为规范"]⟩
theorem rule_f5323bec3bc2_20 (e : Evidence) (k : Nat) (s : String) (h : check_f5323bec3bc2_20.items[k]? = some s) :
    (review check_f5323bec3bc2_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f5323bec3bc2_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f5323bec3bc2_20 e k s h, applicable check_f5323bec3bc2_20 e k s h⟩
example : probes check_f5323bec3bc2_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

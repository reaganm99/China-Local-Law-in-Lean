import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十一条（节选）　禁止实施下列损害古桂花树的行为:（一）擅自采伐；（二）非法买卖等流转行为；（三）刻划钉钉，攀树折枝，剥损树皮，动土伤根，缠绕绳索铁丝，借用树干作支撑物或者悬挂物体；（四）在古桂花树保护范围内挖坑取土，使用明火，淹渍或者非通透性硬化树干周围地面，倾倒有害废渣废液，铺管架线，新建、扩建、改建建筑物、构筑物或者其他设施；（五）其他损害古桂花树的行为。
逐项禁令核对
-/
def check_1d395759dc42_21 : Rule := ⟨.prohibition, "禁止实施下列损害古桂花树的行为:", ["擅自采伐", "非法买卖等流转行为", "刻划钉钉，攀树折枝，剥损树皮，动土伤根，缠绕绳索铁丝，借用树干作支撑物或者悬挂物体", "在古桂花树保护范围内挖坑取土，使用明火，淹渍或者非通透性硬化树干周围地面，倾倒有害废渣废液，铺管架线，新建、扩建、改建建筑物、构筑物或者其他设施", "其他损害古桂花树的行为"]⟩
theorem rule_1d395759dc42_21 (e : Evidence) (k : Nat) (s : String) (h : check_1d395759dc42_21.items[k]? = some s) :
    (review check_1d395759dc42_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1d395759dc42_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1d395759dc42_21 e k s h, applicable check_1d395759dc42_21 e k s h⟩
example : probes check_1d395759dc42_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第九条（节选）　公民应当遵守下列公共秩序行为规范：（一）举止文明，用语礼貌，着装得体，不在公共场所喧哗、粗言秽语、袒胸赤膊；（二）购买商品、等候服务、使用公共设施自觉排队，不插队;（三）上下楼梯靠右侧行走，乘坐电梯先出后进，使用自动扶梯依次有序；（四）观看电影、演出、比赛、展览或者参加群众性活动，服从管理，遵守秩序，保持现场整洁；（五）开展健身、娱乐、集会、庆典、宣传、经营等活动，合理选择场地，控制时间和音量，不干扰他人正常生活；（六）爱护公交站牌、充电桩、路灯、消防栓、宣传栏、健身器材等公共设施；（七）遵守英雄烈士纪念设施和爱国主义教育基地的礼仪规范；（八）遇到突发事件，服从现场指挥，配合应急处置，不聚集、围观、起哄；（九）其他公共秩序行为规范。
逐项履行核对
-/
def check_fadb820f5d6d_9 : Rule := ⟨.duty, "公民应当遵守下列公共秩序行为规范：", ["举止文明，用语礼貌，着装得体，不在公共场所喧哗、粗言秽语、袒胸赤膊", "购买商品、等候服务、使用公共设施自觉排队，不插队", "上下楼梯靠右侧行走，乘坐电梯先出后进，使用自动扶梯依次有序", "观看电影、演出、比赛、展览或者参加群众性活动，服从管理，遵守秩序，保持现场整洁", "开展健身、娱乐、集会、庆典、宣传、经营等活动，合理选择场地，控制时间和音量，不干扰他人正常生活", "爱护公交站牌、充电桩、路灯、消防栓、宣传栏、健身器材等公共设施", "遵守英雄烈士纪念设施和爱国主义教育基地的礼仪规范", "遇到突发事件，服从现场指挥，配合应急处置，不聚集、围观、起哄", "其他公共秩序行为规范"]⟩
theorem rule_fadb820f5d6d_9 (e : Evidence) (k : Nat) (s : String) (h : check_fadb820f5d6d_9.items[k]? = some s) :
    (review check_fadb820f5d6d_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fadb820f5d6d_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fadb820f5d6d_9 e k s h, applicable check_fadb820f5d6d_9 e k s h⟩
example : probes check_fadb820f5d6d_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第十二条（节选）　公民应当遵守下列社区行为规范：（一）邻里之间团结友爱，和睦共处，互相帮助；（二）从事房屋装修或者户外施工活动，避免噪声、粉尘、污水等影响环境和干扰他人正常生活；（三）不违反规定将住宅、车库改变为棋牌室、餐馆等经营性用房；（四）不擅自改装、连接户外管道或者线路；（五）不占用、损坏业主共用部位、共用设施设备；（六）不在建筑物公共门厅、楼梯间、疏散走道、安全出口为电动车充电；（七）不违反规定搭建建筑物、构筑物或者其他设施；（八）不乱吊挂、晾晒、堆放物品；（九）不从建筑物中抛掷物品；（十）不违反规定饲养动物和种植植物；（十一）其他社区行为规范。
逐项履行核对
-/
def check_fadb820f5d6d_12 : Rule := ⟨.duty, "公民应当遵守下列社区行为规范：", ["邻里之间团结友爱，和睦共处，互相帮助", "从事房屋装修或者户外施工活动，避免噪声、粉尘、污水等影响环境和干扰他人正常生活", "不违反规定将住宅、车库改变为棋牌室、餐馆等经营性用房", "不擅自改装、连接户外管道或者线路", "不占用、损坏业主共用部位、共用设施设备", "不在建筑物公共门厅、楼梯间、疏散走道、安全出口为电动车充电", "不违反规定搭建建筑物、构筑物或者其他设施", "不乱吊挂、晾晒、堆放物品", "不从建筑物中抛掷物品", "不违反规定饲养动物和种植植物", "其他社区行为规范"]⟩
theorem rule_fadb820f5d6d_12 (e : Evidence) (k : Nat) (s : String) (h : check_fadb820f5d6d_12.items[k]? = some s) :
    (review check_fadb820f5d6d_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fadb820f5d6d_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fadb820f5d6d_12 e k s h, applicable check_fadb820f5d6d_12 e k s h⟩
example : probes check_fadb820f5d6d_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

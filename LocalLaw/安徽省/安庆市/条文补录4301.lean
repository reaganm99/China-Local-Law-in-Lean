import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第十二条（节选）　公民应当遵守下列社区文明行为规范：（一）不违法搭建建（构）筑物；（二）不在建（构）筑物的阳台外、窗外、屋顶、平台、外走廊和楼道等业主共有区域堆放、吊挂有碍观瞻、影响他人生活、危害他人安全的物品；（三）不从建（构）筑物内向外抛掷物品；（四）不违反规定饲养家畜家禽；（五）不占用、损毁共有绿地及其附属设施；（六）不占用、堵塞疏散通道、安全出口、消防车通道；（七）不把电动车推入电梯，不把电动车带入住宅内充电，不随意接拉电线充电；（八）不在建（构）筑物内的共用走道、楼梯间、安全出口等业主共有区域为电动车充电；（九）法律、法规的其他规定。
逐项履行核对
-/
def check_85609d084b91_12 : Rule := ⟨.duty, "公民应当遵守下列社区文明行为规范：", ["不违法搭建建（构）筑物", "不在建（构）筑物的阳台外、窗外、屋顶、平台、外走廊和楼道等业主共有区域堆放、吊挂有碍观瞻、影响他人生活、危害他人安全的物品", "不从建（构）筑物内向外抛掷物品", "不违反规定饲养家畜家禽", "不占用、损毁共有绿地及其附属设施", "不占用、堵塞疏散通道、安全出口、消防车通道", "不把电动车推入电梯，不把电动车带入住宅内充电，不随意接拉电线充电", "不在建（构）筑物内的共用走道、楼梯间、安全出口等业主共有区域为电动车充电", "法律、法规的其他规定"]⟩
theorem rule_85609d084b91_12 (e : Evidence) (k : Nat) (s : String) (h : check_85609d084b91_12.items[k]? = some s) :
    (review check_85609d084b91_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_85609d084b91_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_85609d084b91_12 e k s h, applicable check_85609d084b91_12 e k s h⟩
example : probes check_85609d084b91_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第十三条（节选）　公民应当遵守下列商业文明行为规范：（一）货真价实、明码标价，不掺杂掺假、以假充真、以次充好，不缺斤少两；（二）尊重消费者的知情权和选择权，公平、合理设定交易条件，不虚假促销、不强制交易；（三）维护市场竞争秩序，不诋毁竞争对手，不虚假宣传；（四）保持经营场所环境卫生，不违反规定摆摊设点、占道经营；（五）按照规定设置门店招牌、户外广告牌、显示屏幕、条幅等；（六）餐饮服务业经营者按照规定采取油烟净化措施和排放污水；（七）法律、法规的其他规定。
逐项履行核对
-/
def check_85609d084b91_13 : Rule := ⟨.duty, "公民应当遵守下列商业文明行为规范：", ["货真价实、明码标价，不掺杂掺假、以假充真、以次充好，不缺斤少两", "尊重消费者的知情权和选择权，公平、合理设定交易条件，不虚假促销、不强制交易", "维护市场竞争秩序，不诋毁竞争对手，不虚假宣传", "保持经营场所环境卫生，不违反规定摆摊设点、占道经营", "按照规定设置门店招牌、户外广告牌、显示屏幕、条幅等", "餐饮服务业经营者按照规定采取油烟净化措施和排放污水", "法律、法规的其他规定"]⟩
theorem rule_85609d084b91_13 (e : Evidence) (k : Nat) (s : String) (h : check_85609d084b91_13.items[k]? = some s) :
    (review check_85609d084b91_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_85609d084b91_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_85609d084b91_13 e k s h, applicable check_85609d084b91_13 e k s h⟩
example : probes check_85609d084b91_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第十六条（节选）　公民应当遵守下列出行文明行为规范：（一）驾驶机动车按照规定礼让行人，低速通过积水路段，规范使用灯光和喇叭，不以手持方式使用电话，不向车窗外吐痰、抛撒物品；（二）客货运车、公交车、出租车驾驶员要安全规范驾驶，客运车辆驾驶员要尊重乘客、文明用语，关照老、幼、病、残、孕等特殊乘客；（三）保持机动车车身整洁，不违反规定喷涂、粘贴标识或者车身不文明广告；（四）非机动车驾驶人、行人按照道路通行规定和交通信号灯指示通行，横过机动车道时应当走人行横道或者过街设施，遇机动车礼让时安全、快速通过；（五）车辆驾驶人、行人主动避让执行紧急任务的警车、消防车、救护车、工程救险车等；（六）法律、法规的其他规定。
逐项履行核对
-/
def check_85609d084b91_16 : Rule := ⟨.duty, "公民应当遵守下列出行文明行为规范：", ["驾驶机动车按照规定礼让行人，低速通过积水路段，规范使用灯光和喇叭，不以手持方式使用电话，不向车窗外吐痰、抛撒物品", "客货运车、公交车、出租车驾驶员要安全规范驾驶，客运车辆驾驶员要尊重乘客、文明用语，关照老、幼、病、残、孕等特殊乘客", "保持机动车车身整洁，不违反规定喷涂、粘贴标识或者车身不文明广告", "非机动车驾驶人、行人按照道路通行规定和交通信号灯指示通行，横过机动车道时应当走人行横道或者过街设施，遇机动车礼让时安全、快速通过", "车辆驾驶人、行人主动避让执行紧急任务的警车、消防车、救护车、工程救险车等", "法律、法规的其他规定"]⟩
theorem rule_85609d084b91_16 (e : Evidence) (k : Nat) (s : String) (h : check_85609d084b91_16.items[k]? = some s) :
    (review check_85609d084b91_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_85609d084b91_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_85609d084b91_16 e k s h, applicable check_85609d084b91_16 e k s h⟩
example : probes check_85609d084b91_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

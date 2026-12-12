import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第五条（节选）　传统村落所在地乡（镇）人民政府应当履行下列职责:（一）组织宣传传统村落保护的相关法律法规和保护知识，配合编制和组织实施传统村落保护发展规划;（二）完善传统村落基础设施、公共服务设施，合理利用传统村落资源，改善人居环境;（三）挖掘传统民风民俗，鼓励村民按照传统习惯开展乡村文化活动，并保护与之相关的空间场所、物质载体;（四）落实消防安全责任，定期开展消防检查，及时排查安全隐患；（五）指导、督促村民委员会做好传统村落保护工作；（六）开展传统村落保护情况监督检查，发现问题及时采取相应措施；（七）法律法规规定的其他职责。
逐项履行核对
-/
def check_d9d0476b263e_5 : Rule := ⟨.duty, "传统村落所在地乡（镇）人民政府应当履行下列职责:", ["组织宣传传统村落保护的相关法律法规和保护知识，配合编制和组织实施传统村落保护发展规划", "完善传统村落基础设施、公共服务设施，合理利用传统村落资源，改善人居环境", "挖掘传统民风民俗，鼓励村民按照传统习惯开展乡村文化活动，并保护与之相关的空间场所、物质载体", "落实消防安全责任，定期开展消防检查，及时排查安全隐患", "指导、督促村民委员会做好传统村落保护工作", "开展传统村落保护情况监督检查，发现问题及时采取相应措施", "法律法规规定的其他职责"]⟩
theorem rule_d9d0476b263e_5 (e : Evidence) (k : Nat) (s : String) (h : check_d9d0476b263e_5.items[k]? = some s) :
    (review check_d9d0476b263e_5 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d9d0476b263e_5 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d9d0476b263e_5 e k s h, applicable check_d9d0476b263e_5 e k s h⟩
example : probes check_d9d0476b263e_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第七条（节选）　公民应当维护公共秩序，遵守下列行为规范：（一）着装整洁得体，言行举止文明；（二）等候服务依次排队；（三）不得从建筑物、车辆中向外抛掷物品；（四）开展广场舞等使用电子设备的活动，控制外放音量，合理选择活动时间、地点和方式，避免干扰他人正常生活、工作和学习；（五）观看电影、演出、展览和比赛等，遵守礼仪规范和场馆秩序，服从现场管理；（六）爱护并且合理使用公共设施；（七）其他公共场所文明行为规范。
逐项履行核对
-/
def check_14cdf8b422bc_7 : Rule := ⟨.duty, "公民应当维护公共秩序，遵守下列行为规范：", ["着装整洁得体，言行举止文明", "等候服务依次排队", "不得从建筑物、车辆中向外抛掷物品", "开展广场舞等使用电子设备的活动，控制外放音量，合理选择活动时间、地点和方式，避免干扰他人正常生活、工作和学习", "观看电影、演出、展览和比赛等，遵守礼仪规范和场馆秩序，服从现场管理", "爱护并且合理使用公共设施", "其他公共场所文明行为规范"]⟩
theorem rule_14cdf8b422bc_7 (e : Evidence) (k : Nat) (s : String) (h : check_14cdf8b422bc_7.items[k]? = some s) :
    (review check_14cdf8b422bc_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_14cdf8b422bc_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_14cdf8b422bc_7 e k s h, applicable check_14cdf8b422bc_7 e k s h⟩
example : probes check_14cdf8b422bc_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第九条（节选）　公民应当文明出行，遵守下列行为规范：（一）行人不得闯红灯、翻越交通护栏、乱穿马路；（二）乘坐公共交通工具先下后上，不抢座、不霸座、不喧哗；（三）在规定的地点有序停放共享电动自行车等共享交通工具；（四）不得在公共站场等非指定区域乘车揽客；（五）其他文明出行行为规范。
逐项履行核对
-/
def check_14cdf8b422bc_9 : Rule := ⟨.duty, "公民应当文明出行，遵守下列行为规范：", ["行人不得闯红灯、翻越交通护栏、乱穿马路", "乘坐公共交通工具先下后上，不抢座、不霸座、不喧哗", "在规定的地点有序停放共享电动自行车等共享交通工具", "不得在公共站场等非指定区域乘车揽客", "其他文明出行行为规范"]⟩
theorem rule_14cdf8b422bc_9 (e : Evidence) (k : Nat) (s : String) (h : check_14cdf8b422bc_9.items[k]? = some s) :
    (review check_14cdf8b422bc_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_14cdf8b422bc_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_14cdf8b422bc_9 e k s h, applicable check_14cdf8b422bc_9 e k s h⟩
example : probes check_14cdf8b422bc_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第十条（节选）　公民应当维护社区文明，遵守下列行为规范：（一）遵守居民公约，配合支持居民委员会、物业服务人依法依规开展服务和管理工作；（二）不得乱搭乱建、乱丢垃圾；（三）保持建筑物内的共用通道、楼梯间等公共区域通畅、整洁，不堆放杂物；（四）电动车辆在指定位置或者使用规范装置充电；（五）其他社区文明行为规范。
逐项履行核对
-/
def check_14cdf8b422bc_10 : Rule := ⟨.duty, "公民应当维护社区文明，遵守下列行为规范：", ["遵守居民公约，配合支持居民委员会、物业服务人依法依规开展服务和管理工作", "不得乱搭乱建、乱丢垃圾", "保持建筑物内的共用通道、楼梯间等公共区域通畅、整洁，不堆放杂物", "电动车辆在指定位置或者使用规范装置充电", "其他社区文明行为规范"]⟩
theorem rule_14cdf8b422bc_10 (e : Evidence) (k : Nat) (s : String) (h : check_14cdf8b422bc_10.items[k]? = some s) :
    (review check_14cdf8b422bc_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_14cdf8b422bc_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_14cdf8b422bc_10 e k s h, applicable check_14cdf8b422bc_10 e k s h⟩
example : probes check_14cdf8b422bc_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第十一条（节选）　公民应当维护乡风文明，遵守下列行为规范：（一）遵守村规民约，维护邻里和谐，共建文明村镇；（二）保持人居环境卫生整洁美观；（三）保护乡村风貌，维护乡村良俗，传承乡村文脉；（四）其他乡风文明行为规范。
逐项履行核对
-/
def check_14cdf8b422bc_11 : Rule := ⟨.duty, "公民应当维护乡风文明，遵守下列行为规范：", ["遵守村规民约，维护邻里和谐，共建文明村镇", "保持人居环境卫生整洁美观", "保护乡村风貌，维护乡村良俗，传承乡村文脉", "其他乡风文明行为规范"]⟩
theorem rule_14cdf8b422bc_11 (e : Evidence) (k : Nat) (s : String) (h : check_14cdf8b422bc_11.items[k]? = some s) :
    (review check_14cdf8b422bc_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_14cdf8b422bc_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_14cdf8b422bc_11 e k s h, applicable check_14cdf8b422bc_11 e k s h⟩
example : probes check_14cdf8b422bc_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第十三条（节选）　公民应当文明使用网络，遵守下列行为规范：（一）使用文明语言；（二）尊重他人权利，拒绝网络暴力；（三）不得传播网络谣言和不良信息；（四）不得违背公序良俗进行网络直播和发布信息；（五）其他网络文明行为规范。
逐项履行核对
-/
def check_14cdf8b422bc_13 : Rule := ⟨.duty, "公民应当文明使用网络，遵守下列行为规范：", ["使用文明语言", "尊重他人权利，拒绝网络暴力", "不得传播网络谣言和不良信息", "不得违背公序良俗进行网络直播和发布信息", "其他网络文明行为规范"]⟩
theorem rule_14cdf8b422bc_13 (e : Evidence) (k : Nat) (s : String) (h : check_14cdf8b422bc_13.items[k]? = some s) :
    (review check_14cdf8b422bc_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_14cdf8b422bc_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_14cdf8b422bc_13 e k s h, applicable check_14cdf8b422bc_13 e k s h⟩
example : probes check_14cdf8b422bc_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

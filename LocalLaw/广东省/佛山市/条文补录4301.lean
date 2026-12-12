import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第十七条（节选）　生活垃圾焚烧厂协同处置一般工业固体废物的，应当优先保障生活垃圾无害化处理并符合下列要求：（一）应当依法进行环境影响评价；（二）不得影响生活垃圾焚烧炉污染物排放达标；（三）不得影响焚烧炉正常运行；（四）只能焚烧处置符合相关技术标准的一般工业固体废物。
逐项履行核对
-/
def check_db5909ecc6ec_17 : Rule := ⟨.duty, "生活垃圾焚烧厂协同处置一般工业固体废物的，应当优先保障生活垃圾无害化处理并符合下列要求：", ["应当依法进行环境影响评价", "不得影响生活垃圾焚烧炉污染物排放达标", "不得影响焚烧炉正常运行", "只能焚烧处置符合相关技术标准的一般工业固体废物"]⟩
theorem rule_db5909ecc6ec_17 (e : Evidence) (k : Nat) (s : String) (h : check_db5909ecc6ec_17.items[k]? = some s) :
    (review check_db5909ecc6ec_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_db5909ecc6ec_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_db5909ecc6ec_17 e k s h, applicable check_db5909ecc6ec_17 e k s h⟩
example : probes check_db5909ecc6ec_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第十五条（节选）　任何单位和个人不得有下列妨碍批发市场消防安全管理的行为：（一）占用防火间距、消防车通道、消防车登高操作场地；（二）在消防车通道、消防车登高操作场地设置停车泊位、构筑物、固定隔离桩等障碍物；（三）在消防车通道上方、登高操作面设置妨碍消防车作业的架空管线、广告牌、装修装饰物、树木等障碍物；（四）遮挡、损毁消防车通道、消防车登高操作场地及消防救援的标志；（五）遮挡建筑外墙上的灭火救援窗、灭火救援口；（六）占用、堵塞、封闭安全出口、疏散通道，在防火卷帘下堆放物品等妨碍人员逃生、排烟和灭火救援；（七）擅自改变或者破坏建筑防火构造；（八）遮挡或者损坏各种消防救援标志。
逐项禁令核对
-/
def check_19ca93178b8b_15 : Rule := ⟨.prohibition, "任何单位和个人不得有下列妨碍批发市场消防安全管理的行为：", ["占用防火间距、消防车通道、消防车登高操作场地", "在消防车通道、消防车登高操作场地设置停车泊位、构筑物、固定隔离桩等障碍物", "在消防车通道上方、登高操作面设置妨碍消防车作业的架空管线、广告牌、装修装饰物、树木等障碍物", "遮挡、损毁消防车通道、消防车登高操作场地及消防救援的标志", "遮挡建筑外墙上的灭火救援窗、灭火救援口", "占用、堵塞、封闭安全出口、疏散通道，在防火卷帘下堆放物品等妨碍人员逃生、排烟和灭火救援", "擅自改变或者破坏建筑防火构造", "遮挡或者损坏各种消防救援标志"]⟩
theorem rule_19ca93178b8b_15 (e : Evidence) (k : Nat) (s : String) (h : check_19ca93178b8b_15.items[k]? = some s) :
    (review check_19ca93178b8b_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_19ca93178b8b_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_19ca93178b8b_15 e k s h, applicable check_19ca93178b8b_15 e k s h⟩
example : probes check_19ca93178b8b_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第十八条（节选）　批发市场内电器设备的安装使用及电气线路敷设、维护保养和检测应当遵守下列消防安全管理规定：（一）符合消防技术标准及管理规定；（二）定期对电器设备及电气线路进行安全检测；（三）及时维修、更换不符合安全要求的电器设备及电气线路；（四）按照消防技术标准，为非消防用电负荷设置电气火灾监控系统。
逐项履行核对
-/
def check_19ca93178b8b_18 : Rule := ⟨.duty, "批发市场内电器设备的安装使用及电气线路敷设、维护保养和检测应当遵守下列消防安全管理规定：", ["符合消防技术标准及管理规定", "定期对电器设备及电气线路进行安全检测", "及时维修、更换不符合安全要求的电器设备及电气线路", "按照消防技术标准，为非消防用电负荷设置电气火灾监控系统"]⟩
theorem rule_19ca93178b8b_18 (e : Evidence) (k : Nat) (s : String) (h : check_19ca93178b8b_18.items[k]? = some s) :
    (review check_19ca93178b8b_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_19ca93178b8b_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_19ca93178b8b_18 e k s h, applicable check_19ca93178b8b_18 e k s h⟩
example : probes check_19ca93178b8b_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

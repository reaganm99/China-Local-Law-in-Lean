import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第十条（节选）　监理单位应当承担下列工程施工扬尘污染防治责任：（一）审查施工单位制定的扬尘污染防治实施方案和重污染天气扬尘污染防治应对预案；（二）监督施工单位落实扬尘污染防治措施，对易产生扬尘污染的工序和环节进行现场监督；（三）对未按照扬尘污染防治措施施工的，应当监督施工单位立即改正，拒不改正的，及时报告工程建设单位和有关监督管理部门；（四）建立并保存扬尘污染监理档案。
逐项履行核对
-/
def check_ae57c8ed8677_10 : Rule := ⟨.duty, "监理单位应当承担下列工程施工扬尘污染防治责任：", ["审查施工单位制定的扬尘污染防治实施方案和重污染天气扬尘污染防治应对预案", "监督施工单位落实扬尘污染防治措施，对易产生扬尘污染的工序和环节进行现场监督", "对未按照扬尘污染防治措施施工的，应当监督施工单位立即改正，拒不改正的，及时报告工程建设单位和有关监督管理部门", "建立并保存扬尘污染监理档案"]⟩
theorem rule_ae57c8ed8677_10 (e : Evidence) (k : Nat) (s : String) (h : check_ae57c8ed8677_10.items[k]? = some s) :
    (review check_ae57c8ed8677_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ae57c8ed8677_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ae57c8ed8677_10 e k s h, applicable check_ae57c8ed8677_10 e k s h⟩
example : probes check_ae57c8ed8677_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十三条（节选）　禁止在长城上从事下列活动：（一）取土、取沙、取石、取砖或者种植作物；（二）刻划、涂污；（三）架设、安装与长城保护无关的设施、设备和标志；（四）驾驶交通工具，或者利用交通工具等跨越长城；（五）展示可能损坏长城的器具；（六）有组织地在未辟为参观游览区的长城点段举行活动；（七）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_f87695877851_23 : Rule := ⟨.prohibition, "禁止在长城上从事下列活动：", ["取土、取沙、取石、取砖或者种植作物", "刻划、涂污", "架设、安装与长城保护无关的设施、设备和标志", "驾驶交通工具，或者利用交通工具等跨越长城", "展示可能损坏长城的器具", "有组织地在未辟为参观游览区的长城点段举行活动", "法律、法规禁止的其他活动"]⟩
theorem rule_f87695877851_23 (e : Evidence) (k : Nat) (s : String) (h : check_f87695877851_23.items[k]? = some s) :
    (review check_f87695877851_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f87695877851_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f87695877851_23 e k s h, applicable check_f87695877851_23 e k s h⟩
example : probes check_f87695877851_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十四条（节选）　禁止在长城保护范围内从事下列活动：（一）随意倾倒垃圾、排放污水、丢弃危害长城安全的废弃物；（二）擅自进行取土、开沟、挖渠等活动；（三）修建坟墓；（四）开山、采石、采砂、采矿等破坏长城地形地貌的活动；（五）擅自砍伐林木等破坏长城生态环境的活动；（六）刻划、涂污、损毁和擅自挪动长城保护设施；（七）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_f87695877851_24 : Rule := ⟨.prohibition, "禁止在长城保护范围内从事下列活动：", ["随意倾倒垃圾、排放污水、丢弃危害长城安全的废弃物", "擅自进行取土、开沟、挖渠等活动", "修建坟墓", "开山、采石、采砂、采矿等破坏长城地形地貌的活动", "擅自砍伐林木等破坏长城生态环境的活动", "刻划、涂污、损毁和擅自挪动长城保护设施", "法律、法规禁止的其他活动"]⟩
theorem rule_f87695877851_24 (e : Evidence) (k : Nat) (s : String) (h : check_f87695877851_24.items[k]? = some s) :
    (review check_f87695877851_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f87695877851_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_f87695877851_24 e k s h, applicable check_f87695877851_24 e k s h⟩
example : probes check_f87695877851_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement

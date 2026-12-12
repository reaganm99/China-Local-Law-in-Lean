import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第十四条（节选）　一般工程施工应当符合下列扬尘污染防治要求：（一）施工工地周围按照规范要求设置硬质围挡；（二）施工现场的物料装卸、堆放以及工程渣土等建筑垃圾、建筑土方不能及时清运的，应当采取覆盖、密封、洒水等防尘措施；（三）施工工地内的主要道路、作业区、生活区应当进行硬化处理；（四）施工工地的出入口通道及其周边道路应当保持清洁，施工工地出入口内侧应当安装车辆冲洗设备，车辆冲洗干净后方可驶出；（五）施工工地应当使用预拌混凝土、预拌砂浆，因特殊情况需要现场搅拌的，应当经批准后采取符合规范的防尘措施。
逐项履行核对
-/
def check_7cea6337b33b_14 : Rule := ⟨.duty, "一般工程施工应当符合下列扬尘污染防治要求：", ["施工工地周围按照规范要求设置硬质围挡", "施工现场的物料装卸、堆放以及工程渣土等建筑垃圾、建筑土方不能及时清运的，应当采取覆盖、密封、洒水等防尘措施", "施工工地内的主要道路、作业区、生活区应当进行硬化处理", "施工工地的出入口通道及其周边道路应当保持清洁，施工工地出入口内侧应当安装车辆冲洗设备，车辆冲洗干净后方可驶出", "施工工地应当使用预拌混凝土、预拌砂浆，因特殊情况需要现场搅拌的，应当经批准后采取符合规范的防尘措施"]⟩
theorem rule_7cea6337b33b_14 (e : Evidence) (k : Nat) (s : String) (h : check_7cea6337b33b_14.items[k]? = some s) :
    (review check_7cea6337b33b_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7cea6337b33b_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7cea6337b33b_14 e k s h, applicable check_7cea6337b33b_14 e k s h⟩
example : probes check_7cea6337b33b_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

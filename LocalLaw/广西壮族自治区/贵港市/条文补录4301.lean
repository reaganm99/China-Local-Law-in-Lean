import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第十七条（节选）　预拌混凝土和预拌砂浆生产应当采取下列扬尘污染防治措施：（一）地面硬化，配备喷淋和其他抑尘设备，采取密闭、围挡、遮盖、清扫、喷洒、冲洗等措施；（二）物料贮存、传输、装卸，以及材料、成品运输和废弃物处置等，均实行封闭式运行；（三）在出口处配备车辆冲洗和沉淀过滤等设施，运输车辆在冲洗干净后方可驶出作业场所；（四）运输车辆应当采取措施防止遗撒；（五）法律、法规规定的其他措施。
逐项履行核对
-/
def check_796a87682c36_17 : Rule := ⟨.duty, "预拌混凝土和预拌砂浆生产应当采取下列扬尘污染防治措施：", ["地面硬化，配备喷淋和其他抑尘设备，采取密闭、围挡、遮盖、清扫、喷洒、冲洗等措施", "物料贮存、传输、装卸，以及材料、成品运输和废弃物处置等，均实行封闭式运行", "在出口处配备车辆冲洗和沉淀过滤等设施，运输车辆在冲洗干净后方可驶出作业场所", "运输车辆应当采取措施防止遗撒", "法律、法规规定的其他措施"]⟩
theorem rule_796a87682c36_17 (e : Evidence) (k : Nat) (s : String) (h : check_796a87682c36_17.items[k]? = some s) :
    (review check_796a87682c36_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_796a87682c36_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_796a87682c36_17 e k s h, applicable check_796a87682c36_17 e k s h⟩
example : probes check_796a87682c36_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

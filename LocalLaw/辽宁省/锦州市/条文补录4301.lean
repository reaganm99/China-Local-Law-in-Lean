import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第十三条（节选）　公园管理单位应当履行下列职责：（一）建立健全公园管理制度;（二）建立公园档案并妥善保存；（三）保持绿化景观和园容园貌良好，定期养护；（四）保持公园设备设施完好，保证其正常使用;（五）保护古树名木、文物古迹和历史建筑；（六）规范公园管理人员的服务行为，维护正常游览秩序；（七）对公园内违法行为进行劝阻和依法制止，及时报告并协助有关部门进行查处；（八）其他应当履行的职责。
逐项履行核对
-/
def check_d9fef56c45ff_13 : Rule := ⟨.duty, "公园管理单位应当履行下列职责：", ["建立健全公园管理制度", "建立公园档案并妥善保存", "保持绿化景观和园容园貌良好，定期养护", "保持公园设备设施完好，保证其正常使用", "保护古树名木、文物古迹和历史建筑", "规范公园管理人员的服务行为，维护正常游览秩序", "对公园内违法行为进行劝阻和依法制止，及时报告并协助有关部门进行查处", "其他应当履行的职责"]⟩
theorem rule_d9fef56c45ff_13 (e : Evidence) (k : Nat) (s : String) (h : check_d9fef56c45ff_13.items[k]? = some s) :
    (review check_d9fef56c45ff_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d9fef56c45ff_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d9fef56c45ff_13 e k s h, applicable check_d9fef56c45ff_13 e k s h⟩
example : probes check_d9fef56c45ff_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

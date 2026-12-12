import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十二条（节选）　市、县（市、区）人民政府应当统筹规划、因地制宜、合理布局，按照国家、省有关标准和技术规范，加强下列与农村人居环境治理有关的基础设施建设：（一）生活饮用水、电力、燃气、通信、排水、照明、消防、充电等设施；（二）公共厕所和生活污水、生活垃圾、建筑垃圾等处理设施；（三）道路、桥涵、沟渠、绿地、园林绿化等设施；（四）畜禽粪污、农作物秸秆、农用薄膜、农业投入品包装物等农业废弃物收集处理设施以及病死畜禽集中无害化处理设施；（五）集贸市场、文化广场、公共停车场（位）、应急避难场所；（六）其他与农村人居环境治理有关的基础设施。
逐项履行核对
-/
def check_2d4b794c1475_12 : Rule := ⟨.duty, "市、县（市、区）人民政府应当统筹规划、因地制宜、合理布局，按照国家、省有关标准和技术规范，加强下列与农村人居环境治理有关的基础设施建设：", ["生活饮用水、电力、燃气、通信、排水、照明、消防、充电等设施", "公共厕所和生活污水、生活垃圾、建筑垃圾等处理设施", "道路、桥涵、沟渠、绿地、园林绿化等设施", "畜禽粪污、农作物秸秆、农用薄膜、农业投入品包装物等农业废弃物收集处理设施以及病死畜禽集中无害化处理设施", "集贸市场、文化广场、公共停车场（位）、应急避难场所", "其他与农村人居环境治理有关的基础设施"]⟩
theorem rule_2d4b794c1475_12 (e : Evidence) (k : Nat) (s : String) (h : check_2d4b794c1475_12.items[k]? = some s) :
    (review check_2d4b794c1475_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2d4b794c1475_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2d4b794c1475_12 e k s h, applicable check_2d4b794c1475_12 e k s h⟩
example : probes check_2d4b794c1475_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

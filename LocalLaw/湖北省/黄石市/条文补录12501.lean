import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第二十四条（节选）　在公共场所、公共设施张贴、涂写、喷涂、刻画的小广告以及在道路、公共场所散发的小广告，标有通信方式的，由县（市、区）城市管理部门核实后，通知违法行为人接受处理；拒不接受处理的，城市管理部门应当将违法事实通知有关通信运营商或者互联网服务提供商，由其根据服务协议采取相关措施。
后续条件和初始情形分开核对
-/
def check_87aa5a181f3a_24 : Rule :=
  ⟨"在公共场所、公共设施张贴、涂写、喷涂、刻画的小广告以及在道路、公共场所散发的小广告，标有通信方式的", "由县（市、区）城市管理部门核实后，通知违法行为人接受处理", "拒不接受处理的", "城市管理部门应当将违法事实通知有关通信运营商或者互联网服务提供商，由其根据服务协议采取相关措施", .later⟩
theorem rule_87aa5a181f3a_24 (e : Evidence) :
    ((review check_87aa5a181f3a_24 e).1 = .refer check_87aa5a181f3a_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_87aa5a181f3a_24.first = .yes) ∧
    ((review check_87aa5a181f3a_24 e).2 = .refer check_87aa5a181f3a_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_87aa5a181f3a_24.second = .yes ∧ additional check_87aa5a181f3a_24 e = .yes) :=
  review_iff check_87aa5a181f3a_24 e
set_option maxRecDepth 4096 in
example : tests check_87aa5a181f3a_24 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

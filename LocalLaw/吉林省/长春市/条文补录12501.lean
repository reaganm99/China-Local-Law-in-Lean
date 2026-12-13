import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第二十八条（节选）　对违反本条例规定，擅自命名、更名、销名或者不使用标准地名的，由市、县（市）区民政部门限期纠正；对逾期不改或者情节严重的，应当根据有关规定，对其进行处置。
两处明示条件及对应事项核对
-/
def check_9a81fb0719e0_28 : Rule :=
  ⟨"对违反本条例规定，擅自命名、更名、销名或者不使用标准地名的", "由市、县（市）区民政部门限期纠正", "对逾期不改或者情节严重的", "应当根据有关规定，对其进行处置", .independent⟩
theorem rule_9a81fb0719e0_28 (e : Evidence) :
    ((review check_9a81fb0719e0_28 e).1 = .refer check_9a81fb0719e0_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9a81fb0719e0_28.first = .yes) ∧
    ((review check_9a81fb0719e0_28 e).2 = .refer check_9a81fb0719e0_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9a81fb0719e0_28.second = .yes ∧ additional check_9a81fb0719e0_28 e = .yes) :=
  review_iff check_9a81fb0719e0_28 e
set_option maxRecDepth 4096 in
example : tests check_9a81fb0719e0_28 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第四十六条（节选）　违反本条例第四十三条第三款规定，市、县（市）区人民政府有关部门将职责范围内的事项转交给社区居民委员会、村民委员会承担或者直接给社区居民委员会、村民委员会安排工作任务的，由本级人民政府予以纠正、通报批评；情节较重的，由有关机关对直接负责的主管人员和其他直接责任人员，依法给予处分。
程度条件与前段情形分开核对
-/
def check_913c11d90d70_46 : Rule :=
  ⟨"违反本条例第四十三条第三款规定，市、县（市）区人民政府有关部门将职责范围内的事项转交给社区居民委员会、村民委员会承担或者直接给社区居民委员会、村民委员会安排工作任务的", "由本级人民政府予以纠正、通报批评", "情节较重的", "由有关机关对直接负责的主管人员和其他直接责任人员，依法给予处分", .degree⟩
theorem rule_913c11d90d70_46 (e : Evidence) :
    ((review check_913c11d90d70_46 e).1 = .refer check_913c11d90d70_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_913c11d90d70_46.first = .yes) ∧
    ((review check_913c11d90d70_46 e).2 = .refer check_913c11d90d70_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_913c11d90d70_46.second = .yes ∧ additional check_913c11d90d70_46 e = .yes) :=
  review_iff check_913c11d90d70_46 e
set_option maxRecDepth 4096 in
example : tests check_913c11d90d70_46 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement

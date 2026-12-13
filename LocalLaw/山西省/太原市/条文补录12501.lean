import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第四十九条（节选）　本市森林公园的规划、建设、管理与服务，国家有规定的，按照国家规定执行；国家没有规定的，参照本条例执行。
两处明示条件及对应事项核对
-/
def check_22daefde6d10_49 : Rule :=
  ⟨"本市森林公园的规划、建设、管理与服务，国家有规定的", "按照国家规定执行", "国家没有规定的", "参照本条例执行", .independent⟩
theorem rule_22daefde6d10_49 (e : Evidence) :
    ((review check_22daefde6d10_49 e).1 = .refer check_22daefde6d10_49.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_22daefde6d10_49.first = .yes) ∧
    ((review check_22daefde6d10_49 e).2 = .refer check_22daefde6d10_49.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_22daefde6d10_49.second = .yes ∧ additional check_22daefde6d10_49 e = .yes) :=
  review_iff check_22daefde6d10_49 e
set_option maxRecDepth 4096 in
example : tests check_22daefde6d10_49 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第二十八条（节选）　因用水单位和个人造成无法抄表计量的，城市公共供水企业有权要求其限期改正；逾期不改正的，当月用水量按水表额定流量计收水费。
后续条件和初始情形分开核对
-/
def check_ab59f7882512_28 : Rule :=
  ⟨"因用水单位和个人造成无法抄表计量的", "城市公共供水企业有权要求其限期改正", "逾期不改正的", "当月用水量按水表额定流量计收水费", .later⟩
theorem rule_ab59f7882512_28 (e : Evidence) :
    ((review check_ab59f7882512_28 e).1 = .refer check_ab59f7882512_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab59f7882512_28.first = .yes) ∧
    ((review check_ab59f7882512_28 e).2 = .refer check_ab59f7882512_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab59f7882512_28.second = .yes ∧ additional check_ab59f7882512_28 e = .yes) :=
  review_iff check_ab59f7882512_28 e
set_option maxRecDepth 4096 in
example : tests check_ab59f7882512_28 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

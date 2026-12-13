import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第三十七条（节选）　违反本条例第十九条第二款规定的，责令限期改正；逾期不改正的，由市、县级人民政府环境卫生行政主管部门组织清理和拆除，恢复用地原状，所需费用由责任人承担。
后续条件和初始情形分开核对
-/
def check_46c7c08395e7_37 : Rule :=
  ⟨"违反本条例第十九条第二款规定的", "责令限期改正", "逾期不改正的", "由市、县级人民政府环境卫生行政主管部门组织清理和拆除，恢复用地原状，所需费用由责任人承担", .later⟩
theorem rule_46c7c08395e7_37 (e : Evidence) :
    ((review check_46c7c08395e7_37 e).1 = .refer check_46c7c08395e7_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_46c7c08395e7_37.first = .yes) ∧
    ((review check_46c7c08395e7_37 e).2 = .refer check_46c7c08395e7_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_46c7c08395e7_37.second = .yes ∧ additional check_46c7c08395e7_37 e = .yes) :=
  review_iff check_46c7c08395e7_37 e
set_option maxRecDepth 4096 in
example : tests check_46c7c08395e7_37 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

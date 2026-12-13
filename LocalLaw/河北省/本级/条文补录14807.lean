import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第二十三条（节选）　省人大常委会各工作部门在联系代表中，对代表提出的建议、批评和意见，属于本部门职责范围的，由本部门研究办理答复代表；属于其他机关、组织职责范围的，由代表写成书面材料，交省人大常委会代表工作部门转有关机关、组织办理并负责答复。
两处明示条件及对应事项核对
-/
def check_595d2e57a812_23 : Rule :=
  ⟨"省人大常委会各工作部门在联系代表中，对代表提出的建议、批评和意见，属于本部门职责范围的", "由本部门研究办理答复代表", "属于其他机关、组织职责范围的", "由代表写成书面材料，交省人大常委会代表工作部门转有关机关、组织办理并负责答复", .independent⟩
theorem rule_595d2e57a812_23 (e : Evidence) :
    ((review check_595d2e57a812_23 e).1 = .refer check_595d2e57a812_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_595d2e57a812_23.first = .yes) ∧
    ((review check_595d2e57a812_23 e).2 = .refer check_595d2e57a812_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_595d2e57a812_23.second = .yes ∧ additional check_595d2e57a812_23 e = .yes) :=
  review_iff check_595d2e57a812_23 e
set_option maxRecDepth 4096 in
example : tests check_595d2e57a812_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

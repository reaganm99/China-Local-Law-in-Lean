import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第四十四条（节选）　违反本条例规定，不按期缴纳租金的，责令补交，并加收每逾期一日应缴金额千分之三的滞纳金；情节严重的，收回房屋。
程度条件与前段情形分开核对
-/
def check_8714938a5e45_44 : Rule :=
  ⟨"违反本条例规定，不按期缴纳租金的", "责令补交，并加收每逾期一日应缴金额千分之三的滞纳金", "情节严重的", "收回房屋", .degree⟩
theorem rule_8714938a5e45_44 (e : Evidence) :
    ((review check_8714938a5e45_44 e).1 = .refer check_8714938a5e45_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8714938a5e45_44.first = .yes) ∧
    ((review check_8714938a5e45_44 e).2 = .refer check_8714938a5e45_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8714938a5e45_44.second = .yes ∧ additional check_8714938a5e45_44 e = .yes) :=
  review_iff check_8714938a5e45_44 e
set_option maxRecDepth 4096 in
example : tests check_8714938a5e45_44 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四十四条（节选）　违反本条例规定，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府责令停止建设、限期改正；逾期不改正的，可以拆除。
后续条件和初始情形分开核对
-/
def check_2523b0ec3d4b_44 : Rule :=
  ⟨"违反本条例规定，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "由乡（镇）人民政府责令停止建设、限期改正", "逾期不改正的", "可以拆除", .later⟩
theorem rule_2523b0ec3d4b_44 (e : Evidence) :
    ((review check_2523b0ec3d4b_44 e).1 = .refer check_2523b0ec3d4b_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2523b0ec3d4b_44.first = .yes) ∧
    ((review check_2523b0ec3d4b_44 e).2 = .refer check_2523b0ec3d4b_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2523b0ec3d4b_44.second = .yes ∧ additional check_2523b0ec3d4b_44 e = .yes) :=
  review_iff check_2523b0ec3d4b_44 e
set_option maxRecDepth 4096 in
example : tests check_2523b0ec3d4b_44 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

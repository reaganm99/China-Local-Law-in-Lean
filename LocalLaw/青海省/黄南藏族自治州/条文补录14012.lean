import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十九条（节选）　违反本条例规定，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府责令停止建设、限期改正；逾期不改正的，可以拆除。
后续条件和初始情形分开核对
-/
def check_7bc50d582a7c_39 : Rule :=
  ⟨"违反本条例规定，未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "由乡（镇）人民政府责令停止建设、限期改正", "逾期不改正的", "可以拆除", .later⟩
theorem rule_7bc50d582a7c_39 (e : Evidence) :
    ((review check_7bc50d582a7c_39 e).1 = .refer check_7bc50d582a7c_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7bc50d582a7c_39.first = .yes) ∧
    ((review check_7bc50d582a7c_39 e).2 = .refer check_7bc50d582a7c_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7bc50d582a7c_39.second = .yes ∧ additional check_7bc50d582a7c_39 e = .yes) :=
  review_iff check_7bc50d582a7c_39 e
set_option maxRecDepth 4096 in
example : tests check_7bc50d582a7c_39 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第三十九条（节选）　违反本条例第十九条第四项规定的，由乡（镇）人民政府责令停止建设、限期改正；逾期不改正的，可以拆除。
后续条件和初始情形分开核对
-/
def check_a2c899b65792_39 : Rule :=
  ⟨"违反本条例第十九条第四项规定的", "由乡（镇）人民政府责令停止建设、限期改正", "逾期不改正的", "可以拆除", .later⟩
theorem rule_a2c899b65792_39 (e : Evidence) :
    ((review check_a2c899b65792_39 e).1 = .refer check_a2c899b65792_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a2c899b65792_39.first = .yes) ∧
    ((review check_a2c899b65792_39 e).2 = .refer check_a2c899b65792_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a2c899b65792_39.second = .yes ∧ additional check_a2c899b65792_39 e = .yes) :=
  review_iff check_a2c899b65792_39 e
set_option maxRecDepth 4096 in
example : tests check_a2c899b65792_39 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二十三条（节选）　退耕还草土地的承包者违反本条例规定，不履行退耕还草、建设和恢复草原义务，导致草原受到损害，或者改变草原畜牧业用途的，由县林业和草原行政主管部门和有关部门依据职责权限责令限期改正；逾期不改正的，停止拨付草原承包、补偿、植被恢复和政府奖励等费用。
后续条件和初始情形分开核对
-/
def check_d4116681597b_23 : Rule :=
  ⟨"退耕还草土地的承包者违反本条例规定，不履行退耕还草、建设和恢复草原义务，导致草原受到损害，或者改变草原畜牧业用途的", "由县林业和草原行政主管部门和有关部门依据职责权限责令限期改正", "逾期不改正的", "停止拨付草原承包、补偿、植被恢复和政府奖励等费用", .later⟩
theorem rule_d4116681597b_23 (e : Evidence) :
    ((review check_d4116681597b_23 e).1 = .refer check_d4116681597b_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4116681597b_23.first = .yes) ∧
    ((review check_d4116681597b_23 e).2 = .refer check_d4116681597b_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4116681597b_23.second = .yes ∧ additional check_d4116681597b_23 e = .yes) :=
  review_iff check_d4116681597b_23 e
set_option maxRecDepth 4096 in
example : tests check_d4116681597b_23 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

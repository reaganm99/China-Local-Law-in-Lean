import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四十四条（节选）　违反本条例规定，在传统村落、民族村寨核心保护区内擅自新建、改建建（构）筑物和其他设施的，由乡（镇）人民政府责令停止建设、限期改正；逾期不改正的，应当依法拆除。
后续条件和初始情形分开核对
-/
def check_d877b82cdf5d_44 : Rule :=
  ⟨"违反本条例规定，在传统村落、民族村寨核心保护区内擅自新建、改建建（构）筑物和其他设施的", "由乡（镇）人民政府责令停止建设、限期改正", "逾期不改正的", "应当依法拆除", .later⟩
theorem rule_d877b82cdf5d_44 (e : Evidence) :
    ((review check_d877b82cdf5d_44 e).1 = .refer check_d877b82cdf5d_44.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d877b82cdf5d_44.first = .yes) ∧
    ((review check_d877b82cdf5d_44 e).2 = .refer check_d877b82cdf5d_44.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d877b82cdf5d_44.second = .yes ∧ additional check_d877b82cdf5d_44 e = .yes) :=
  review_iff check_d877b82cdf5d_44 e
set_option maxRecDepth 4096 in
example : tests check_d877b82cdf5d_44 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二十六条（节选）　已建成的水力发电工程项目不符合生态流量管理要求的，责令限期整改；整改后仍不符合要求的，由县级以上人民政府依法责令其停产。
两处明示条件及对应事项核对
-/
def check_7d43e321c21c_26 : Rule :=
  ⟨"已建成的水力发电工程项目不符合生态流量管理要求的", "责令限期整改", "整改后仍不符合要求的", "由县级以上人民政府依法责令其停产", .independent⟩
theorem rule_7d43e321c21c_26 (e : Evidence) :
    ((review check_7d43e321c21c_26 e).1 = .refer check_7d43e321c21c_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7d43e321c21c_26.first = .yes) ∧
    ((review check_7d43e321c21c_26 e).2 = .refer check_7d43e321c21c_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7d43e321c21c_26.second = .yes ∧ additional check_7d43e321c21c_26 e = .yes) :=
  review_iff check_7d43e321c21c_26 e
set_option maxRecDepth 4096 in
example : tests check_7d43e321c21c_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

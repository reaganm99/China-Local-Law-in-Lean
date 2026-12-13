import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第四十五条（节选）　公共收益的使用，物业服务合同有约定的，按照约定；没有约定或者约定不明确的，由业主大会或者业主大会授权业主委员会决定。
两处明示条件及对应事项核对
-/
def check_d5f2004d02a6_45 : Rule :=
  ⟨"公共收益的使用，物业服务合同有约定的", "按照约定", "没有约定或者约定不明确的", "由业主大会或者业主大会授权业主委员会决定", .independent⟩
theorem rule_d5f2004d02a6_45 (e : Evidence) :
    ((review check_d5f2004d02a6_45 e).1 = .refer check_d5f2004d02a6_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d5f2004d02a6_45.first = .yes) ∧
    ((review check_d5f2004d02a6_45 e).2 = .refer check_d5f2004d02a6_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d5f2004d02a6_45.second = .yes ∧ additional check_d5f2004d02a6_45 e = .yes) :=
  review_iff check_d5f2004d02a6_45 e
set_option maxRecDepth 4096 in
example : tests check_d5f2004d02a6_45 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第十条（节选）　重点管理区内，个人养犬的，每户限养一只；单位养犬的，每个单位限养一只。
两处明示条件及对应事项核对
-/
def check_97f30cab418c_10 : Rule :=
  ⟨"重点管理区内，个人养犬的", "每户限养一只", "单位养犬的", "每个单位限养一只", .independent⟩
theorem rule_97f30cab418c_10 (e : Evidence) :
    ((review check_97f30cab418c_10 e).1 = .refer check_97f30cab418c_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_97f30cab418c_10.first = .yes) ∧
    ((review check_97f30cab418c_10 e).2 = .refer check_97f30cab418c_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_97f30cab418c_10.second = .yes ∧ additional check_97f30cab418c_10 e = .yes) :=
  review_iff check_97f30cab418c_10 e
set_option maxRecDepth 4096 in
example : tests check_97f30cab418c_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

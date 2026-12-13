import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第十条（节选）　城市养犬登记部门审核养犬人申请材料，符合登记条件的，准予登记，发放《养犬登记证》和犬牌；不符合养犬登记条件的，不予登记，并告知申请人理由。
两处明示条件及对应事项核对
-/
def check_448475a3e855_10 : Rule :=
  ⟨"城市养犬登记部门审核养犬人申请材料，符合登记条件的", "准予登记，发放《养犬登记证》和犬牌", "不符合养犬登记条件的", "不予登记，并告知申请人理由", .independent⟩
theorem rule_448475a3e855_10 (e : Evidence) :
    ((review check_448475a3e855_10 e).1 = .refer check_448475a3e855_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_448475a3e855_10.first = .yes) ∧
    ((review check_448475a3e855_10 e).2 = .refer check_448475a3e855_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_448475a3e855_10.second = .yes ∧ additional check_448475a3e855_10 e = .yes) :=
  review_iff check_448475a3e855_10 e
set_option maxRecDepth 4096 in
example : tests check_448475a3e855_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二十五条（节选）　河道整治需要占用土地的，由当地人民政府协调解决，依法办理用地手续；因河道整治新增的可利用土地，符合规定的，可优先安排河道整治的移民安置。
两处明示条件及对应事项核对
-/
def check_9f296c1890c0_25 : Rule :=
  ⟨"河道整治需要占用土地的", "由当地人民政府协调解决，依法办理用地手续", "因河道整治新增的可利用土地，符合规定的", "可优先安排河道整治的移民安置", .independent⟩
theorem rule_9f296c1890c0_25 (e : Evidence) :
    ((review check_9f296c1890c0_25 e).1 = .refer check_9f296c1890c0_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9f296c1890c0_25.first = .yes) ∧
    ((review check_9f296c1890c0_25 e).2 = .refer check_9f296c1890c0_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9f296c1890c0_25.second = .yes ∧ additional check_9f296c1890c0_25 e = .yes) :=
  review_iff check_9f296c1890c0_25 e
set_option maxRecDepth 4096 in
example : tests check_9f296c1890c0_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

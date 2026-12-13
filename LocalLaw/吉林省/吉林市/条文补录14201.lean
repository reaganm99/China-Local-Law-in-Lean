import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第四十九条（节选）　经批准转让、出租、抵押划拨土地使用权，补交出让金的，可按标定地价的一定比例收取；补交租金的，租金标准可按政府定期公布的划拨用地年租金标准执行。
两处明示条件及对应事项核对
-/
def check_a7efacf4f037_49 : Rule :=
  ⟨"经批准转让、出租、抵押划拨土地使用权，补交出让金的", "可按标定地价的一定比例收取", "补交租金的", "租金标准可按政府定期公布的划拨用地年租金标准执行", .independent⟩
theorem rule_a7efacf4f037_49 (e : Evidence) :
    ((review check_a7efacf4f037_49 e).1 = .refer check_a7efacf4f037_49.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a7efacf4f037_49.first = .yes) ∧
    ((review check_a7efacf4f037_49 e).2 = .refer check_a7efacf4f037_49.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a7efacf4f037_49.second = .yes ∧ additional check_a7efacf4f037_49 e = .yes) :=
  review_iff check_a7efacf4f037_49 e
set_option maxRecDepth 4096 in
example : tests check_a7efacf4f037_49 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
